from rest_framework import status
from drf_spectacular.utils import extend_schema
from rest_framework.permissions import BasePermission
from rest_framework.exceptions import NotFound, PermissionDenied
from rest_framework.response import Response

from utils.kavenegar_service import KavenegarService
from .serializers import OrderSerializer, OrderStatusSerializer, OrderImageSerializer
from .services.order_service import OrderService
from django.core.exceptions import ObjectDoesNotExist
from apps.accounts.permissions import IsAuthenticatedUser, IsPackageCollector, IsSystemAdmin
from django.core.exceptions import ValidationError
from utils.views import StandardAPIView
import logging
logger = logging.getLogger(__name__)
import re


class IsCollectorOrAdmin(BasePermission):
    """Permission for users with either Collector or Admin role."""
    def has_permission(self, request, view):
        if not (
            IsPackageCollector().has_permission(request, view) or
            IsSystemAdmin().has_permission(request, view)
        ):
            raise PermissionDenied("شما اجازه انجام این دستور را ندارید.")
        return True

class IsOrderOwnerOrCollectorOrAdmin(BasePermission):
    """Permission for order owner, Collector, or Admin."""
    def has_permission(self, request, view):
        if not request.user.is_authenticated:
            raise PermissionDenied("شما اجازه انجام این دستور را ندارید.")
        return True

    def has_object_permission(self, request, view, obj):
        if not (
            obj.user == request.user or  # صاحب سفارش
            IsPackageCollector().has_permission(request, view) or  # Collector
            IsSystemAdmin().has_permission(request, view)  # Admin
        ):
            raise PermissionDenied("شما اجازه انجام این دستور را ندارید.")
        return True

class IsCollectorWithStatusPermission(BasePermission):
    """Permission for Collector to update order status."""
    def has_permission(self, request, view):
        if not IsPackageCollector().has_permission(request, view):
            raise PermissionDenied("شما اجازه انجام این دستور را ندارید.")
        return True

    def has_object_permission(self, request, view, obj):
        # Collector می‌تونه هر سفارشی رو به 'collected' تغییر بده
        new_status = request.data.get('status')
        if new_status == 'collected':
            return True
        # اگه سفارش به Collector تخصیص داده شده، می‌تونه وضعیت رو به جز 'pending' تغییر بده
        if obj.carrier == request.user:
            if new_status == 'pending':
                raise PermissionDenied("شما اجازه تغییر وضعیت به 'pending' را ندارید.")
            return True
        # در غیر این صورت، فقط اگه وضعیت 'collected' یا بالاتر باشه، اجازه تغییر داره
        if obj.status not in ['collected', 'transferred_to_pakro', 'delivered']:
            raise PermissionDenied("شما اجازه تغییر وضعیت این سفارش را ندارید.")
        return True

class IsAdminOrCarrierCollector(BasePermission):
    """Permission for Admin or Collector who is the carrier of the order."""
    def has_permission(self, request, view):
        if not (
            IsSystemAdmin().has_permission(request, view) or
            IsPackageCollector().has_permission(request, view)
        ):
            raise PermissionDenied("شما اجازه انجام این دستور را ندارید.")
        return True

    def has_object_permission(self, request, view, obj):
        # Adminها برای هر سفارشی دسترسی دارن
        if IsSystemAdmin().has_permission(request, view):
            return True
        # Collectorها فقط برای سفارش‌هایی که carrier خودشون هستن
        if not (IsPackageCollector().has_permission(request, view) and obj.carrier == request.user):
            raise PermissionDenied("شما اجازه انجام این دستور را ندارید.")
        return True

class OrderCreateView(StandardAPIView):
    permission_classes = [IsAuthenticatedUser]

    @extend_schema(
        summary="ایجاد سفارش جدید",
        request=OrderSerializer,
        responses={
            201: {"description": "سفارش با موفقیت ایجاد شد."},
            400: {"description": "خطا در درخواست، پیام خطا در پاسخ."},
            403: {"description": "عدم دسترسی به این عملیات."}
        }
    )
    def post(self, request):
        try:
            serializer = OrderSerializer(data=request.data, context={'request': request})
            if serializer.is_valid():
                service = OrderService()
                order = service.create_order(user=request.user, data=serializer.validated_data)
                serializer = OrderSerializer(order)
                kavenegar_service = KavenegarService()
                kavenegar_service.send_sms(
                    receptor=order.user.mobile,
                    template="create-order",
                    token=f"{order.id}",
                    sms_type="sms"
                )
                return self.standard_response(
                    serializer.data,
                    status.HTTP_201_CREATED
                )
            return self.standard_response(
                {"data":serializer.errors, "status": status.HTTP_400_BAD_REQUEST},
                status.HTTP_400_BAD_REQUEST
            )
        except PermissionDenied as e:
            return self.standard_response(
                {"message": str(e), "status": status.HTTP_403_FORBIDDEN},
                status.HTTP_403_FORBIDDEN
            )

class UserOrdersView(StandardAPIView):
    permission_classes = [IsAuthenticatedUser]

    @extend_schema(
        summary="دریافت سفارش‌های کاربر",
        responses={
            200: {"description": "لیست سفارش‌ها با موفقیت دریافت شد."},
            403: {"description": "عدم دسترسی به این عملیات."}
        }
    )
    def get(self, request):
        try:
            service = OrderService()
            orders = service.get_user_orders(request.user)
            serializer = OrderSerializer(orders, many=True)
            return self.standard_response(
                serializer.data,
                status.HTTP_200_OK
            )
        except PermissionDenied as e:
            return self.standard_response(
                {"message": str(e), "status": status.HTTP_403_FORBIDDEN},
                status.HTTP_403_FORBIDDEN
            )

class AllOrdersView(StandardAPIView):
    permission_classes = [IsCollectorOrAdmin]

    @extend_schema(
        summary="دریافت تمام سفارش‌ها",
        responses={
            200: {"description": "لیست تمام سفارش‌ها با موفقیت دریافت شد."},
            400: {"description": "خطا در درخواست، پیام خطا در پاسخ."},
            403: {"description": "عدم دسترسی به این عملیات."}
        }
    )
    def get(self, request):
        try:
            status_param = request.query_params.get('status')
            service = OrderService()
            orders = service.get_all_orders(status=status_param)
            serializer = OrderSerializer(orders, many=True)
            return self.standard_response(
                serializer.data,
                status.HTTP_200_OK
            )
        except ValidationError as e:
            return self.standard_response(
                {"message": str(e), "status": status.HTTP_400_BAD_REQUEST},
                status.HTTP_400_BAD_REQUEST
            )
        except PermissionDenied as e:
            return self.standard_response(
                {"message": str(e), "status": status.HTTP_403_FORBIDDEN},
                status.HTTP_403_FORBIDDEN
            )

class OrderDetailView(StandardAPIView):
    permission_classes = [IsOrderOwnerOrCollectorOrAdmin]

    @extend_schema(
        summary="دریافت جزئیات سفارش",
        responses={
            200: {"description": "جزئیات سفارش با موفقیت دریافت شد."},
            403: {"description": "عدم دسترسی به این عملیات."},
            404: {"description": "سفارش یافت نشد."}
        }
    )
    def get(self, request, order_id):
        try:
            service = OrderService()
            order = service.get_order_detail(order_id)
            self.check_object_permissions(request, order)
            serializer = OrderSerializer(order)
            return self.standard_response(
                serializer.data,
                status.HTTP_200_OK
            )
        except ObjectDoesNotExist:
            return self.standard_response(
                {"message": "سفارش با این آیدی یافت نشد.", "status": status.HTTP_404_NOT_FOUND},
                status.HTTP_404_NOT_FOUND
            )
        except PermissionDenied as e:
            return self.standard_response(
                {"message": str(e), "status": status.HTTP_403_FORBIDDEN},
                status.HTTP_403_FORBIDDEN
            )

class OrderStatusUpdateView(StandardAPIView):
    permission_classes = [IsCollectorWithStatusPermission]

    @extend_schema(
        summary="به‌روزرسانی وضعیت سفارش",
        request=OrderStatusSerializer,
        responses={
            200: {"description": "وضعیت سفارش با موفقیت به‌روزرسانی شد."},
            400: {"description": "خطا در درخواست، پیام خطا در پاسخ."},
            403: {"description": "عدم دسترسی به این عملیات."},
            404: {"description": "سفارش یافت نشد."}
        }
    )
    def patch(self, request, order_id):
        try:
            order = OrderService().get_order_detail(order_id)
            self.check_object_permissions(request, order)
            serializer = OrderStatusSerializer(data=request.data, context={'order': order})
            if serializer.is_valid():
                service = OrderService()
                updated_order = service.update_order_status(order_id, request.user, serializer.validated_data['status'])
                serializer = OrderSerializer(updated_order)
                return self.standard_response(
                    serializer.data,
                    status.HTTP_200_OK
                )
            # استخراج پیام خطا از serializer.errors
            error_message = next(iter(serializer.errors.values()))[0] if serializer.errors else "خطا در اعتبارسنجی"
            return self.standard_response(
                {"data": error_message},
                status.HTTP_400_BAD_REQUEST
            )
        except ObjectDoesNotExist:
            return self.standard_response(
                {"message": "سفارش با این آیدی یافت نشد.", "status": status.HTTP_404_NOT_FOUND},
                status.HTTP_404_NOT_FOUND
            )
        except PermissionDenied as e:
            return self.standard_response(
                {"message": str(e), "status": status.HTTP_400_BAD_REQUEST},
                status.HTTP_400_BAD_REQUEST
            )


def clean_filename(filename):
    """
    تمیز کردن نام فایل: تبدیل اعداد فارسی به لاتین و حذف کاراکترهای غیرمجاز.
    """
    # تبدیل اعداد فارسی به لاتین
    persian_digits = '۰۱۲۳۴۵۶۷۸۹'
    latin_digits = '0123456789'
    for persian, latin in zip(persian_digits, latin_digits):
        filename = filename.replace(persian, latin)

    # حذف کاراکترهای غیرمجاز (حفظ حروف، اعداد، نقطه و خط تیره)
    filename = re.sub(r'[^\w\s.-]', '', filename)

    # حفظ extension (اگر وجود دارد)
    name_parts = filename.rsplit('.', 1)
    if len(name_parts) == 2:
        base_name, extension = name_parts
        filename = f"{base_name}.{extension}"

    return filename


class OrderImageUploadView(StandardAPIView):
    permission_classes = [IsAdminOrCarrierCollector]

    @extend_schema(
        summary="آپلود تصویر برای سفارش",
        request=OrderImageSerializer,
        responses={
            201: {"description": "تصویر با موفقیت آپلود شد."},
            400: {"description": "خطا در درخواست، پیام خطا در پاسخ."},
            403: {"description": "عدم دسترسی به این عملیات."},
            404: {"description": "سفارش یافت نشد."}
        }
    )
    def post(self, request, order_id):
        try:
            order = OrderService().get_order_detail(order_id)
            self.check_object_permissions(request, order)
            if 'image' not in request.FILES:
                return self.standard_response(
                    {"message": "فایل تصویر با کلید 'image' الزامی است.", "status": status.HTTP_400_BAD_REQUEST},
                    status.HTTP_400_BAD_REQUEST
                )
            data = {'image': request.FILES['image']}
            serializer = OrderImageSerializer(data=data)
            if serializer.is_valid():
                # تمیز کردن نام فایل قبل از ذخیره
                image = serializer.validated_data['image']
                original_name = image.name
                cleaned_name = clean_filename(original_name)
                if cleaned_name != original_name:
                    image.name = cleaned_name  # تغییر نام فایل
                    # اختیاری: لاگ بزنید برای دیباگ
                    print(f"نام فایل تغییر یافت: {original_name} -> {cleaned_name}")

                service = OrderService()
                order = service.add_images_to_order(order_id, request.user, [image])  # ارسال فایل با نام تمیز
                serializer = OrderSerializer(order)
                return self.standard_response(
                    serializer.data,
                    status.HTTP_201_CREATED
                )
            return self.standard_response(
                {"message": serializer.errors, "status": status.HTTP_400_BAD_REQUEST},
                status.HTTP_400_BAD_REQUEST
            )
        except ObjectDoesNotExist:
            return self.standard_response(
                {"message": "سفارش با این آیدی یافت نشد.", "status": status.HTTP_404_NOT_FOUND},
                status.HTTP_404_NOT_FOUND
            )
        except PermissionDenied as e:
            return self.standard_response(
                {"message": str(e), "status": status.HTTP_403_FORBIDDEN},
                status.HTTP_403_FORBIDDEN
            )


class OrderUpdateView(StandardAPIView):
    permission_classes = [IsSystemAdmin]

    @extend_schema(
        summary="ویرایش سفارش",
        request=OrderSerializer,
        responses={
            200: {"description": "سفارش با موفقیت ویرایش شد."},
            400: {"description": "خطا در درخواست، پیام خطا در پاسخ."},
            403: {"description": "عدم دسترسی به این عملیات."},
            404: {"description": "سفارش یافت نشد."}
        }
    )
    def patch(self, request, order_id):
        try:
            serializer = OrderSerializer(
                instance=OrderService().get_order_detail(order_id),
                data=request.data,
                context={'request': request},
                partial=True
            )
            if serializer.is_valid():
                service = OrderService()
                order = service.update_order(order_id, request.user, serializer.validated_data)
                serializer = OrderSerializer(order)
                return Response(
                    serializer.data,
                    status=status.HTTP_200_OK
                )
            # استخراج پیام خطا به‌صورت متنی ساده
            error_message = None
            for field, errors in serializer.errors.items():
                if isinstance(errors, list):
                    error_message = str(errors[0])
                else:
                    error_message = str(errors)
                break
            error_message = error_message or "خطا در اعتبارسنجی"
            logger.error(f"Validation error in OrderUpdateView for order {order_id}: {error_message}")
            return Response(
                {"message": error_message, "status": status.HTTP_400_BAD_REQUEST},
                status=status.HTTP_400_BAD_REQUEST
            )
        except ObjectDoesNotExist:
            logger.error(f"Order {order_id} not found in OrderUpdateView")
            return Response(
                {"message": "سفارش با این آیدی یافت نشد.", "status": status.HTTP_404_NOT_FOUND},
                status=status.HTTP_404_NOT_FOUND
            )
        except PermissionDenied as e:
            logger.error(f"Permission denied in OrderUpdateView for order {order_id}: {str(e)}")
            return Response(
                {"message": str(e), "status": status.HTTP_400_BAD_REQUEST},
                status=status.HTTP_400_BAD_REQUEST
            )
        except Exception as e:
            logger.error(f"Error in OrderUpdateView for order {order_id}: {str(e)}")
            return Response(
                {"message": str(e), "status": status.HTTP_400_BAD_REQUEST},
                status=status.HTTP_400_BAD_REQUEST
            )