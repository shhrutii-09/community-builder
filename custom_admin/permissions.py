
from functools import wraps

from django.http import HttpResponseForbidden
from django.shortcuts import redirect
from django.urls import reverse

from .models import CustomAdminAccount, AdminPermission


def get_admin_permissions(admin_account):
    """Return all effective permissions for a Custom Admin."""

    if admin_account.is_super_admin:
        return set(
            AdminPermission.objects.values_list(
                'codename', flat=True
            )
        )

    role_permissions = set(
        admin_account.roles.values_list(
            'permissions__codename', flat=True
        )
    )

    individual_permissions = set(
        admin_account.individual_permissions.values_list(
            'codename', flat=True
        )
    )

    denied_permissions = set(
        admin_account.denied_permissions.values_list(
            'codename', flat=True
        )
    )

    return (
        role_permissions | individual_permissions
    ) - denied_permissions


def has_admin_permission(admin_account, codename):
    """Check whether a Custom Admin has a specific permission."""

    if not admin_account or not admin_account.is_active:
        return False

    if not admin_account.account.is_active:
        return False

    if admin_account.is_super_admin:
        return True

    if admin_account.denied_permissions.filter(
        codename=codename
    ).exists():
        return False

    if admin_account.individual_permissions.filter(
        codename=codename
    ).exists():
        return True

    return admin_account.roles.filter(
        permissions__codename=codename
    ).exists()


def admin_required(permission=None):
    """Allow access only to active admins in their correct portal."""

    def decorator(view_func):

        @wraps(view_func)
        def wrapped_view(request, *args, **kwargs):

            namespace = (
                request.resolver_match.namespace
                if request.resolver_match
                else 'custom_admin'
            )

            if not request.user.is_authenticated:
                login_url = reverse(f'{namespace}:login')
                return redirect(
                    f'{login_url}?next={request.get_full_path()}'
                )

            admin_account = CustomAdminAccount.objects.filter(
                account=request.user
            ).first()

            if not admin_account:
                return HttpResponseForbidden(
                    "You are not registered as a UniVo Custom Admin."
                )

            if not admin_account.is_active or not request.user.is_active:
                return HttpResponseForbidden(
                    "Your Custom Admin account is inactive."
                )

            # Keep Super Admin and Delegated Admin portals separate.
            if (
                namespace == 'super_admin'
                and not admin_account.is_super_admin
            ):
                return HttpResponseForbidden(
                    "Delegated Admins cannot access the Super Admin portal."
                )

            if (
                namespace == 'delegated_admin'
                and admin_account.is_super_admin
            ):
                return HttpResponseForbidden(
                    "Super Admin accounts must use the Super Admin portal."
                )

            permissions = get_admin_permissions(admin_account)

            if (
                permission
                and not admin_account.is_super_admin
                and permission not in permissions
            ):
                return HttpResponseForbidden(
                    "You do not have permission to access this section."
                )

            request.custom_admin_account = admin_account
            request.admin_permissions = permissions
            request.is_custom_super_admin = admin_account.is_super_admin

            return view_func(request, *args, **kwargs)

        return wrapped_view

    return decorator
