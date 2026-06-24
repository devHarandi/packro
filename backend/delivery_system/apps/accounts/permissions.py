from rest_framework.permissions import BasePermission
from apps.accounts.models import Address

class IsAuthenticatedUser(BasePermission):
    """Permission for authenticated users (regular users without specific roles)."""
    def has_permission(self, request, view):
        return request.user.is_authenticated

class IsPackageCollector(BasePermission):
    """Permission for users with the 'Collector' role."""
    def has_permission(self, request, view):
        return request.user.is_authenticated and request.user.profile.roles.filter(name='Collector').exists()

class IsSystemAdmin(BasePermission):
    """Permission for users with the 'Admin' role."""
    def has_permission(self, request, view):
        return request.user.is_authenticated and request.user.profile.roles.filter(name='Admin').exists()

class IsAddressOwner(BasePermission):
    """Permission to allow only the owner of an address to access or modify it."""
    def has_permission(self, request, view):
        # Allow authenticated users to create addresses
        if request.method == 'POST':
            return request.user.is_authenticated
        # For other methods (GET, PATCH, DELETE), check object-level permission
        return True

    def has_object_permission(self, request, view, obj):
        # Ensure the user owns the address
        return obj.user == request.user