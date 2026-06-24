from django.db import models
from django.conf import settings
from apps.carriers.models import CarrierType
from apps.packages.models import Package
from apps.accounts.models import Address
from apps.accounts.models import CustomUser

class Order(models.Model):
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name='orders')
    carrier_type = models.ForeignKey(CarrierType, on_delete=models.SET_NULL, null=True)
    address = models.ForeignKey(Address, on_delete=models.SET_NULL, null=True)
    carrier = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, related_name='collected_orders')
    is_same_day_delivery = models.BooleanField(default=False)
    total_amount = models.DecimalField(max_digits=15, decimal_places=2, default=0.00)  # مبلغ کل سفارش
    status = models.CharField(
        max_length=50,
        choices=[
            ('pending', 'ثبت مرسوله'),
            ('collected', 'تأیید جمع‌آوری'),
            ('transferred_to_pakro', 'تحویل به پکرو'),
            ('delivered', 'تحویل به شرکت'),
            ('cancelled', 'لغو شده')
        ],
        default='pending'
    )
    payment_status = models.CharField(
        max_length=50,
        choices=[
            ('unpaid', 'تسویه نشده'),
            ('paid', 'پرداخت شده'),
            ('settled', 'تسویه با سایت')
        ],
        default='unpaid'
    )
    description = models.TextField(null=True, blank=True)
    carrier_type_text = models.CharField(max_length=255, blank=True, null=True, verbose_name="نام شرکت پستی")
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f"Order {self.id} by {self.user.mobile}"

    class Meta:
        verbose_name = "سفارش"
        verbose_name_plural = "سفارش‌ها"

class OrderPackage(models.Model):
    order = models.ForeignKey(Order, on_delete=models.CASCADE, related_name='packages')
    package = models.ForeignKey(Package, on_delete=models.SET_NULL, null=True)
    quantity = models.PositiveIntegerField()
    packaging_quantity = models.PositiveIntegerField(default=0)

    def __str__(self):
        return f"{self.quantity} x {self.package.name} for Order {self.order.id}"

    class Meta:
        verbose_name = "جزئیات بسته سفارش"
        verbose_name_plural = "جزئیات بسته‌های سفارش"

class OrderImage(models.Model):
    order = models.ForeignKey(Order, on_delete=models.CASCADE, related_name='images')
    image = models.ImageField(upload_to='order_images/')
    uploaded_by = models.ForeignKey(CustomUser, on_delete=models.SET_NULL, null=True)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"Image for Order {self.order.id} uploaded by {self.uploaded_by.mobile if self.uploaded_by else 'Unknown'}"

    class Meta:
        verbose_name = "تصویر سفارش"
        verbose_name_plural = "تصاویر سفارش"