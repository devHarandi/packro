from django.core.management.base import BaseCommand
from apps.accounts.models import CustomUser, Profile, Role
from django.db import transaction

class Command(BaseCommand):
    help = "Seed initial data for roles and specific users with Admin and Collector roles."

    def handle(self, *args, **kwargs):
        # Step 1: Create roles
        roles = ['Customer', 'Collector', 'Admin']
        for role_name in roles:
            role, created = Role.objects.get_or_create(name=role_name)
            if created:
                self.stdout.write(self.style.SUCCESS(f"Role '{role_name}' created successfully."))
            else:
                self.stdout.write(self.style.WARNING(f"Role '{role_name}' already exists."))

        # Step 2: Create or update specific users
        users_data = [
            {'mobile': '09125949514'},
            {'mobile': '09128134229'},
        ]

        for user_data in users_data:
            mobile = user_data['mobile']
            try:
                user = CustomUser.objects.get(mobile=mobile)
                self.stdout.write(self.style.WARNING(f"User with mobile '{mobile}' already exists."))
            except CustomUser.DoesNotExist:
                user = CustomUser.objects.create(mobile=mobile)
                Profile.objects.create(user=user, mobile=mobile)
                self.stdout.write(self.style.SUCCESS(f"User with mobile '{mobile}' created successfully."))

            # Step 3: Assign Admin and Collector roles manually
            profile = Profile.objects.get(user=user)
            admin_role = Role.objects.get(name='Admin')
            collector_role = Role.objects.get(name='Collector')

            with transaction.atomic():
                # Assign Admin role if not already assigned
                if not profile.roles.filter(id=admin_role.id).exists():
                    profile.roles.through.objects.create(profile=profile, role=admin_role)
                    self.stdout.write(self.style.SUCCESS(f"Assigned 'Admin' role to user '{mobile}'."))
                else:
                    self.stdout.write(self.style.WARNING(f"User '{mobile}' already has 'Admin' role."))

                # Assign Collector role if not already assigned
                if not profile.roles.filter(id=collector_role.id).exists():
                    profile.roles.through.objects.create(profile=profile, role=collector_role)
                    self.stdout.write(self.style.SUCCESS(f"Assigned 'Collector' role to user '{mobile}'."))
                else:
                    self.stdout.write(self.style.WARNING(f"User '{mobile}' already has 'Collector' role."))