from django.db import transaction
from rest_framework.exceptions import ValidationError
from django.core.exceptions import ObjectDoesNotExist
from apps.orders.models import Order, OrderPackage , OrderImage
from apps.accounts.models import Address
from apps.carriers.models import CarrierType
from apps.packages.models import Package
from apps.accounts.services.wallet_service import WalletService
from typing import List
import logging

from utils.kavenegar_service import KavenegarService

logger = logging.getLogger(__name__)

class OrderService:
    """Service for managing orders."""

    @transaction.atomic
    def create_order(self, user, data: dict) -> Order:
        try:
            carrier_type_text = data.get('carrier_type_text', '')
            carrier_type = data.get('carrier_type')
            address = data.get('address')
            is_same_day_delivery = data.get('is_same_day_delivery', False)
            description = data.get('description', '')
            packages_data = data.get('packages', [])
            total_amount = data.get('total_amount')  # از سریالایزر

            # Validate inputs
            if not carrier_type:
                raise ValidationError("نوع باربری الزامی است.")
            if not address:
                raise ValidationError("آدرس الزامی است.")
            if not packages_data:
                raise ValidationError("حداقل یک بسته الزامی است.")

            # اگر تیپاکس انتخاب شده باشد، هزینه را صفر کنیم
            if carrier_type == 4 or carrier_type_text == "تیپاکس":
                total_amount = 0

            order = Order.objects.create(
                user=user,
                carrier_type=carrier_type,
                address=address,
                is_same_day_delivery=is_same_day_delivery,
                description=description,
                total_amount=total_amount,
                status='pending',
                payment_status='unpaid' if total_amount > 0 else 'paid',  # اگر تیپاکس باشد، پرداخت لازم نیست
                carrier_type_text=carrier_type_text
            )

            for package_data in packages_data:
                package = package_data.get('package')
                quantity = package_data.get('quantity')
                packaging_quantity = package_data.get('packaging_quantity', 0)
                if not package:
                    raise ValidationError(f"بسته نامعتبر است.")
                if packaging_quantity > quantity:
                    raise ValidationError(
                        f"تعداد بسته‌بندی ({packaging_quantity}) نمی‌تواند بیشتر از تعداد بسته ({quantity}) باشد.")
                OrderPackage.objects.create(
                    order=order,
                    package=package,
                    quantity=quantity,
                    packaging_quantity=packaging_quantity
                )

            # فقط در صورتی که هزینه وجود داشته باشد، پرداخت پردازش شود
            if total_amount > 0:
                wallet_service = WalletService()
                wallet_service.process_order_payment(order, user)
            else:
                # برای تیپاکس، وضعیت سفارش را به حالت تأییدشده تغییر می‌دهیم
                order.status = 'confirmed'
                order.save()

            return order
        except Exception as e:
            raise ValidationError(f"خطا در ثبت سفارش: {str(e)}")

    def get_user_orders(self, user) -> List[Order]:
        """Retrieve all orders for the given user, ordered by newest first."""
        return Order.objects.filter(user=user).select_related('carrier_type', 'address', 'carrier').prefetch_related(
            'packages__package').order_by('-created_at')

    def get_all_orders(self, status=None) -> List[Order]:
        """Retrieve all orders with optional status filter, ordered by newest first."""
        queryset = Order.objects.all().select_related('carrier_type', 'address', 'user', 'carrier').prefetch_related(
            'packages__package', 'images').order_by('-created_at')
        if status:
            valid_statuses = [choice[0] for choice in Order._meta.get_field('status').choices]
            if status not in valid_statuses:
                raise ValidationError(f"وضعیت نامعتبر است. وضعیت‌های معتبر: {valid_statuses}")
            queryset = queryset.filter(status=status)
        return queryset

    def get_order_detail(self, order_id: int) -> Order:
        """Retrieve details of a specific order."""
        try:
            return Order.objects.select_related('carrier_type', 'address', 'user', 'carrier').prefetch_related('packages__package').get(id=order_id)
        except Order.DoesNotExist:
            raise ObjectDoesNotExist("سفارش با این آیدی یافت نشد.")

    @transaction.atomic
    def update_order_status(self, order_id: int, user, status: str) -> Order:
        """Update the status of an order and assign carrier if status is 'collected'."""
        try:
            order = Order.objects.get(id=order_id)
            # اگه وضعیت به 'collected' تغییر کنه، کاربر رو به‌عنوان carrier تخصیص بده
            if status == 'collected':
                if not user.profile.roles.filter(name='Collector').exists():
                    raise ValidationError("فقط کاربران با نقش Collector می‌توانند سفارش را به حالت تأیید جمع‌آوری تغییر دهند.")
                order.carrier = user
            order.status = status
            order.save()

            if status == 'collected':
                kavenegar_service = KavenegarService()
                kavenegar_service.send_sms(
                    receptor=order.user.mobile,
                    template="accept-order-by-collector",
                    token=f"{order.id}",
                    sms_type="sms"
                )
            elif status == 'delivered':
                kavenegar_service = KavenegarService()
                kavenegar_service.send_sms(
                    receptor=order.user.mobile,
                    template="order-get-completed",
                    token=f"{order.id}",
                    sms_type="sms"
                )

            return order
        except Order.DoesNotExist:
            raise ObjectDoesNotExist("سفارش با این آیدی یافت نشد.")

    @transaction.atomic
    def add_images_to_order(self, order_id: int, user, images: List) -> Order:
        """Add multiple images to an order."""
        try:
            order = Order.objects.get(id=order_id)
            for image in images:
                OrderImage.objects.create(
                    order=order,
                    image=image,
                    uploaded_by=user
                )
            return order
        except Order.DoesNotExist:
            raise ObjectDoesNotExist("سفارش با این آیدی یافت نشد.")

    @transaction.atomic
    def update_order(self, order_id: int, user, data: dict) -> Order:
        """Update an existing order with new data."""
        try:
            order = Order.objects.get(id=order_id)
            # فقط کاربران با نقش Admin می‌تونن سفارش رو ویرایش کنن
            if not user.profile.roles.filter(name='Admin').exists():
                raise ValidationError("فقط کاربران با نقش Admin می‌توانند سفارش را ویرایش کنند.")

            # ذخیره total_amount قبلی برای محاسبه تفاوت
            old_total_amount = order.total_amount

            # به‌روزرسانی فیلدها
            order.carrier_type = data.get('carrier_type', order.carrier_type)
            order.address = data.get('address', order.address)
            order.is_same_day_delivery = data.get('is_same_day_delivery', order.is_same_day_delivery)
            order.description = data.get('description', order.description)
            order.total_amount = data.get('total_amount', order.total_amount)
            order.status = data.get('status', order.status)
            order.carrier = data.get('carrier', order.carrier)
            order.carrier_type_text = data.get('carrier_type_text', order.carrier_type_text)
            order.save()

            # به‌روزرسانی بسته‌ها فقط در صورتی که packages ارسال شده باشد
            packages_data = data.get('packages', None)
            if packages_data:
                OrderPackage.objects.filter(order=order).delete()
                for package_data in packages_data:
                    package = package_data.get('package')
                    quantity = package_data.get('quantity')
                    packaging_quantity = package_data.get('packaging_quantity', 0)
                    if not package:
                        raise ValidationError("بسته نامعتبر است.")
                    if packaging_quantity > quantity:
                        raise ValidationError(
                            f"تعداد بسته‌بندی ({packaging_quantity}) نمی‌تواند بیشتر از تعداد بسته ({quantity}) باشد.")
                    OrderPackage.objects.create(
                        order=order,
                        package=package,
                        quantity=quantity,
                        packaging_quantity=packaging_quantity
                    )

            # به‌روزرسانی پرداخت فقط در صورتی که total_amount یا packages تغییر کرده باشد
            if 'total_amount' in data or packages_data is not None:
                wallet_service = WalletService()
                wallet_service.update_order_payment(order, order.user, old_total_amount)
            logger.info(f"Order {order_id} updated for user {order.user.mobile}")
            return order
        except Order.DoesNotExist:
            logger.error(f"Order {order_id} not found")
            raise ObjectDoesNotExist("سفارش با این آیدی یافت نشد.")
        except Exception as e:
            logger.error(f"Error updating order {order_id}: {str(e)}")
            raise ValidationError(f"خطا در ویرایش سفارش: {str(e)}")