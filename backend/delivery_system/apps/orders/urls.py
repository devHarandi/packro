from django.urls import path
from .views import (OrderCreateView,UserOrdersView,AllOrdersView,
                    OrderDetailView,OrderStatusUpdateView,OrderImageUploadView,
                    OrderUpdateView)

urlpatterns = [
    path('create', OrderCreateView.as_view(), name='order-create'),
    path('update/<int:order_id>', OrderUpdateView.as_view(), name='order-update'),
    path('my-orders', UserOrdersView.as_view(), name='user-orders'),
    path('all-orders', AllOrdersView.as_view(), name='all-orders'),
    path('<int:order_id>', OrderDetailView.as_view(), name='order-detail'),
    path('<int:order_id>/status', OrderStatusUpdateView.as_view(), name='order-status-update'),
    path('<int:order_id>/images', OrderImageUploadView.as_view(), name='order-image-upload'),
]