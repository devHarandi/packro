from rest_framework import serializers
from apps.orders.models import Order, OrderPackage, OrderImage
from apps.carriers.models import CarrierType
from apps.packages.models import Package
from apps.accounts.models import Address, CustomUser, Role
from apps.accounts.serializers import UserSerializer
from decimal import Decimal
import logging

logger = logging.getLogger(__name__)

class OrderPackageSerializer(serializers.ModelSerializer):
    package_id = serializers.PrimaryKeyRelatedField(
        queryset=Package.objects.all(),
        source='package',
        error_messages={'does_not_exist': 'بسته با این آیدی وجود ندارد.'}
    )
    package_name = serializers.CharField(source='package.name', read_only=True)

    class Meta:
        model = OrderPackage
        fields = ['package_id', 'package_name', 'quantity', 'packaging_quantity']

    def validate(self, data):
        quantity = data.get('quantity')
        packaging_quantity = data.get('packaging_quantity', 0)
        if packaging_quantity > quantity:
            raise serializers.ValidationError({
                'packaging_quantity': 'تعداد بسته‌بندی نمی‌تواند بیشتر از تعداد بسته باشد.'
            })
        if quantity < 1:
            raise serializers.ValidationError({
                'quantity': 'تعداد بسته باید حداقل ۱ باشد.'
            })
        return data

class OrderImageSerializer(serializers.ModelSerializer):
    image = serializers.ImageField()

    class Meta:
        model = OrderImage
        fields = ['image']
        read_only_fields = ['uploaded_by', 'created_at']

class OrderStatusSerializer(serializers.Serializer):
    status = serializers.ChoiceField(
        choices=[
            ('pending', 'در انتظار'),
            ('collected', 'تأیید جمع‌آوری'),
            ('transferred_to_pakro', 'تحویل به پکرو'),
            ('delivered', 'تحویل به شرکت')
        ],
        required=True
    )

    def validate_status(self, value):
        order = self.context.get('order')
        if not order:
            raise serializers.ValidationError("سفارش مشخص نشده است.")

        current_status = order.status
        allowed_transitions = {
            'pending': ['collected'],
            'collected': ['transferred_to_pakro'],
            'transferred_to_pakro': ['delivered'],
            'delivered': []
        }

        if value not in allowed_transitions.get(current_status, []):
            raise serializers.ValidationError(f"نمی‌توان وضعیت را از '{current_status}' به '{value}' تغییر داد.")
        return value

class OrderSerializer(serializers.ModelSerializer):
    packages = OrderPackageSerializer(many=True, required=False)
    images = OrderImageSerializer(many=True, read_only=True)
    carrier_type_id = serializers.PrimaryKeyRelatedField(
        queryset=CarrierType.objects.filter(is_active=True),
        source='carrier_type',
        error_messages={'does_not_exist': 'نوع باربری با این آیدی وجود ندارد یا غیرفعال است.'},
        write_only=True,
        required=False
    )
    address_id = serializers.PrimaryKeyRelatedField(
        queryset=Address.objects.all(),
        source='address',
        error_messages={'does_not_exist': 'آدرس با این آیدی وجود ندارد.'},
        write_only=True,
        required=False
    )
    carrier_id = serializers.PrimaryKeyRelatedField(
        queryset=CustomUser.objects.filter(profile__roles__name='Collector'),
        source='carrier',
        error_messages={'does_not_exist': 'کاربر با این آیدی وجود ندارد یا نقش Collector ندارد.'},
        required=False,
        allow_null=True,
        write_only=True
    )
    status = serializers.ChoiceField(
        choices=[
            ('pending', 'در انتظار'),
            ('collected', 'تأیید جمع‌آوری'),
            ('transferred_to_pakro', 'تحویل به پکرو'),
            ('delivered', 'تحویل به شرکت')
        ],
        required=False
    )
    carrier_type_title = serializers.CharField(source='carrier_type.title', read_only=True)
    address_details = serializers.CharField(source='address.address', read_only=True)
    user_mobile = serializers.CharField(source='user.mobile', read_only=True)
    user_first_name = serializers.CharField(source='user.profile.first_name', read_only=True, default='')
    user_last_name = serializers.CharField(source='user.profile.last_name', read_only=True, default='')
    carrier = UserSerializer(read_only=True)
    total_amount = serializers.DecimalField(max_digits=15, decimal_places=2, read_only=True)
    carrier_type_text = serializers.CharField(max_length=255, required=False, allow_blank=True, write_only=True)
    carrier_type_text_display = serializers.CharField(source='carrier_type_text', read_only=True)

    class Meta:
        model = Order
        fields = [
            'id', 'user', 'user_mobile', 'user_first_name', 'user_last_name', 'carrier_type_id',
            'carrier_type_title', 'address_id', 'address_details', 'is_same_day_delivery',
            'status', 'payment_status', 'description', 'packages', 'carrier', 'carrier_id',
            'images', 'total_amount', 'created_at', 'updated_at','carrier_type_text','carrier_type_text_display'
        ]
        read_only_fields = ['id', 'user', 'payment_status', 'created_at', 'updated_at','carrier_type_text_displayz']

    def validate(self, data):
        try:
            user = self.instance.user if self.instance else self.context['request'].user
            address = data.get('address')
            if address and address.user != user:
                raise serializers.ValidationError('این آدرس متعلق به کاربر سفارش نیست.')

            status = data.get('status')
            if status and not self.context['request'].user.profile.roles.filter(name='Admin').exists():
                status_serializer = OrderStatusSerializer(data={'status': status}, context={'order': self.instance})
                if not status_serializer.is_valid():
                    raise serializers.ValidationError(status_serializer.errors['status'])

            carrier = data.get('carrier')
            if carrier and not carrier.profile.roles.filter(name='Collector').exists():
                raise serializers.ValidationError('کاربر انتخاب‌شده باید نقش Collector داشته باشد.')

            total_amount = None
            if 'packages' in data and data['packages']:
                total_amount = Decimal('0.00')
                for package_data in data.get('packages', []):
                    package = package_data.get('package')
                    quantity = package_data.get('quantity')
                    packaging_quantity = package_data.get('packaging_quantity', 0)

                    # اعتبارسنجی price و packaging_price
                    if package.price is None or package.packaging_price is None:
                        raise serializers.ValidationError({
                            'packages': f'بسته با شناسه {package.id} دارای قیمت یا قیمت بسته‌بندی نامعتبر است.'
                        })

                    total_amount += (package.price * quantity) + (package.packaging_price * packaging_quantity)

                if total_amount <= 0:
                    raise serializers.ValidationError('مبلغ کل سفارش باید مثبت باشد.')

            if total_amount is not None:
                data['total_amount'] = total_amount

            return data
        except Exception as e:
            logger.error(f"Error validating OrderSerializer: {str(e)}")
            raise serializers.ValidationError(str(e))

    def create(self, validated_data):
        try:
            packages_data = validated_data.pop('packages')
            total_amount = validated_data.pop('total_amount')
            validated_data.pop('status', None)  # status در ایجاد سفارش استفاده نمی‌شه
            validated_data.pop('carrier', None)  # carrier در ایجاد سفارش استفاده نمی‌شه
            order = Order.objects.create(total_amount=total_amount, **validated_data)
            for package_data in packages_data:
                OrderPackage.objects.create(order=order, **package_data)
            logger.info(f"Order created with id {order.id}")
            return order
        except Exception as e:
            logger.error(f"Error creating order: {str(e)}")
            raise serializers.ValidationError(str(e))

    def update(self, instance, validated_data):
        try:
            packages_data = validated_data.pop('packages', None)
            total_amount = validated_data.pop('total_amount', instance.total_amount)
            status = validated_data.pop('status', instance.status)
            carrier = validated_data.pop('carrier', instance.carrier)

            # به‌روزرسانی فیلدهای اصلی
            instance.carrier_type = validated_data.get('carrier_type', instance.carrier_type)
            instance.address = validated_data.get('address', instance.address)
            instance.is_same_day_delivery = validated_data.get('is_same_day_delivery', instance.is_same_day_delivery)
            instance.description = validated_data.get('description', instance.description)
            instance.total_amount = total_amount
            instance.status = status
            instance.carrier = carrier
            instance.save()

            # به‌روزرسانی بسته‌ها فقط در صورتی که packages ارسال شده باشد
            if packages_data:
                OrderPackage.objects.filter(order=instance).delete()
                for package_data in packages_data:
                    OrderPackage.objects.create(order=instance, **package_data)

            logger.info(f"Order {instance.id} updated")
            return instance
        except Exception as e:
            logger.error(f"Error updating order {instance.id}: {str(e)}")
            raise serializers.ValidationError(str(e))