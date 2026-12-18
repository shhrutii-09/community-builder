
from django.shortcuts import render, redirect, get_object_or_404
from django.views.decorators.http import require_POST
from django.http import HttpResponseBadRequest, HttpResponseForbidden

from user.models import (
    user, community, post, meetup, ContactMessage
)
from .models import CustomAdminAccount, AdminRole, AdminPermission
from .permissions import admin_required
from .forms import (
    AdminRoleForm,
    CustomAdminCreationForm,
    CustomAdminEditForm,
)
from django.contrib.auth import login, logout
from django.contrib.auth.forms import AuthenticationForm
from django.utils.http import url_has_allowed_host_and_scheme
from django.urls import reverse
from . import support_views


def admin_url(request, name, *args):
    """Build a URL inside the currently active admin portal."""

    namespace = request.resolver_match.namespace

    return reverse(
        f'{namespace}:{name}',
        args=args
    )

@admin_required()
def custom_admin_create(request):
    from django.http import HttpResponseForbidden
    from django.contrib import messages

    # Only Super Admin can create Custom Admin accounts.
    if not request.custom_admin_account.is_super_admin:
        return HttpResponseForbidden(
            "Only Super Admin can create Custom Admin accounts."
        )

    if request.method == 'POST':
        form = CustomAdminCreationForm(request.POST)

        if form.is_valid():
            form.save(created_by=request.user)

            messages.success(
                request,
                "Delegated Admin created successfully."
            )

            return redirect(admin_url(request, 'custom_admins'))

    else:
        form = CustomAdminCreationForm()

    return render(
        request,
        'custom_admin/custom_admin_form.html',
        {
            'form': form,
            'page_heading': 'Create Delegated Admin',
        }
    )


def custom_admin_login(request):
    namespace = request.resolver_match.namespace

    # Identify which portal is requesting login.
    if namespace == 'super_admin':
        expected_super_admin = True
        panel_prefix = '/admin/'
        error_message = "Only the UniVo Super Admin can log in here."

    elif namespace == 'delegated_admin':
        expected_super_admin = False
        panel_prefix = '/custom-admin/'
        error_message = "Super Admin accounts must use the Super Admin portal."

    else:
        return HttpResponseBadRequest("Invalid admin portal.")

    next_url = request.GET.get('next') or request.POST.get('next')

    if request.method == 'POST':
        form = AuthenticationForm(request, data=request.POST)

        if form.is_valid():
            account = form.get_user()

            admin_account = CustomAdminAccount.objects.filter(
                account=account,
                is_active=True
            ).first()

            if not admin_account:
                form.add_error(
                    None,
                    "This account is not an active UniVo Admin."
                )

            elif admin_account.is_super_admin != expected_super_admin:
                form.add_error(None, error_message)

            else:
                login(request, account)

                if (
                    next_url
                    and next_url.startswith(panel_prefix)
                    and url_has_allowed_host_and_scheme(
                        next_url,
                        allowed_hosts={request.get_host()},
                        require_https=request.is_secure()
                    )
                ):
                    return redirect(next_url)

                return redirect(admin_url(request, 'dashboard'))

    else:
        form = AuthenticationForm(request)

    return render(
        request,
        'custom_admin/login.html',
        {
            'form': form,
            'next': next_url,
        }
    )

@require_POST
def custom_admin_logout(request):
    logout(request)
    return redirect('/')


@admin_required('support.view')
def contact_message_detail(request, message_id):
    return support_views.support_message_detail(
        request,
        message_id,
        'custom_admin/contact_message_detail.html',
        'contact_messages',
        'contact_message_detail',
    )


@admin_required()
def dashboard(request):
    is_super_admin = request.custom_admin_account.is_super_admin

    context = {
        'is_super_admin': is_super_admin,
    }

    # Only Super Admin sees the complete platform overview.
    if is_super_admin:
        context.update({
            'total_users': user.objects.count(),
            'total_communities': community.objects.count(),
            'total_posts': post.objects.count(),
            'total_meetups': meetup.objects.count(),
            'recent_users': user.objects.order_by('-registrationdt')[:5],
            'recent_posts': post.objects.order_by('-createddt')[:5],
            'recent_communities': community.objects.order_by('-createddt')[:5],
        })

    return render(
        request,
        'custom_admin/dashboard.html',
        context
    )


@admin_required('users.view')
def users_manage(request):
    users = user.objects.all().order_by('-registrationdt')

    return render(
        request,
        'custom_admin/users.html',
        {'users': users}
    )
    
@admin_required('users.view')
def user_detail(request, user_id):
    selected_user = get_object_or_404(
        user,
        pk=user_id
    )

    return render(
        request,
        'custom_admin/user_detail.html',
        {
            'selected_user': selected_user,
        }
    )
    

@admin_required()
def custom_admin_edit(request, admin_id):
    from django.http import HttpResponseForbidden
    from django.contrib import messages

    # Only Super Admin can edit Delegated Admin accounts.
    if not request.custom_admin_account.is_super_admin:
        return HttpResponseForbidden(
            "Only Super Admin can edit Custom Admin accounts."
        )

    target_admin = get_object_or_404(
        CustomAdminAccount.objects.select_related('account'),
        pk=admin_id
    )

    # Never allow editing a Super Admin through this page.
    if target_admin.is_super_admin:
        return HttpResponseForbidden(
            "Super Admin accounts cannot be edited here."
        )

    if request.method == 'POST':
        form = CustomAdminEditForm(
            request.POST,
            admin_account=target_admin
        )

        if form.is_valid():
            form.save()

            messages.success(
                request,
                f"Permissions updated for {target_admin.account.username}."
            )

            return redirect(admin_url(request, 'custom_admins'))

    else:
        form = CustomAdminEditForm(
            admin_account=target_admin
        )

    return render(
        request,
        'custom_admin/custom_admin_edit.html',
        {
            'form': form,
            'target_admin': target_admin,
            'page_heading': 'Edit Delegated Admin',
        }
    )
    
    

@admin_required()
def custom_admins_manage(request):
    # Only Super Admin can manage Custom Admin accounts.
    if not request.custom_admin_account.is_super_admin:
        from django.http import HttpResponseForbidden
        return HttpResponseForbidden(
            "Only Super Admin can manage Custom Admin accounts."
        )

    custom_admins = (
        CustomAdminAccount.objects
        .select_related('account', 'created_by')
        .prefetch_related('roles')
        .order_by('account__username')
    )

    return render(
        request,
        'custom_admin/custom_admins.html',
        {'custom_admins': custom_admins}
    )

@admin_required()
def roles_permissions_manage(request):
    # Only Super Admin can manage roles and permissions.
    if not request.custom_admin_account.is_super_admin:
        from django.http import HttpResponseForbidden
        return HttpResponseForbidden(
            "Only Super Admin can manage roles and permissions."
        )

    roles = (
        AdminRole.objects
        .prefetch_related('permissions')
        .order_by('name')
    )

    permissions = AdminPermission.objects.all().order_by(
        'module', 'name'
    )

    return render(
        request,
        'custom_admin/roles_permissions.html',
        {
            'roles': roles,
            'permissions': permissions,
        }
    )

@admin_required()
def role_create(request):
    if not request.custom_admin_account.is_super_admin:
        from django.http import HttpResponseForbidden
        return HttpResponseForbidden(
            "Only Super Admin can create roles."
        )

    if request.method == 'POST':
        form = AdminRoleForm(request.POST)

        if form.is_valid():
            form.save()
            return redirect(admin_url(request, 'roles_permissions'))

    else:
        form = AdminRoleForm()

    selected_permission_ids = (
    request.POST.getlist('permissions')
    if request.method == 'POST'
    else []
)
    
    return render(
    request,
    'custom_admin/role_form.html',
    {
        'form': form,
        'page_heading': 'Create Admin Role',
        'selected_permission_ids': selected_permission_ids,
    }
)


@admin_required()
def role_edit(request, role_id):
    if not request.custom_admin_account.is_super_admin:
        from django.http import HttpResponseForbidden
        return HttpResponseForbidden(
            "Only Super Admin can edit roles."
        )

    role = get_object_or_404(AdminRole, pk=role_id)
    if role.is_system:
        from django.contrib import messages
        messages.error(request, "System roles cannot be edited.")
        return redirect(admin_url(request, 'roles_permissions'))

    if request.method == 'POST':
        form = AdminRoleForm(request.POST, instance=role)

        if form.is_valid():
            form.save()
            return redirect(admin_url(request, 'roles_permissions'))

    else:
        form = AdminRoleForm(instance=role)

    selected_permission_ids = (
    request.POST.getlist('permissions')
    if request.method == 'POST'
    else [
        str(pk)
        for pk in role.permissions.values_list('pk', flat=True)
    ]
)
    
    return render(
    request,
    'custom_admin/role_form.html',
    {
        'form': form,
        'page_heading': 'Edit Admin Role',
        'role': role,
        'selected_permission_ids': selected_permission_ids,
    }
)
    
    
@admin_required()
@require_POST
def role_delete(request, role_id):
    from django.http import HttpResponseForbidden
    from django.contrib import messages

    if not request.custom_admin_account.is_super_admin:
        return HttpResponseForbidden(
            "Only Super Admin can delete roles."
        )

    role = get_object_or_404(AdminRole, pk=role_id)

    if role.is_system:
        messages.error(request, "System roles cannot be deleted.")
        return redirect(admin_url(request, 'roles_permissions'))

    if role.custom_admins.exists():
        messages.error(
            request,
            "This role is assigned to one or more Custom Admins and cannot be deleted."
        )
        return redirect(admin_url(request, 'roles_permissions'))

    role.delete()
    messages.success(request, "Role deleted successfully.")

    return redirect(admin_url(request, 'roles_permissions'))



@admin_required()
@require_POST
def change_user_suspension(request, user_id):
    target_user = get_object_or_404(user, pk=user_id)

    action = request.POST.get('action')

    if action == 'suspend':
        permission = 'users.suspend'
        target_user.is_suspended = True

    elif action == 'reactivate':
        permission = 'users.reactivate'
        target_user.is_suspended = False

    else:
        return HttpResponseBadRequest("Invalid action.")

    from .permissions import has_admin_permission

    if not has_admin_permission(
        request.custom_admin_account,
        permission
    ):
        from django.http import HttpResponseForbidden
        return HttpResponseForbidden(
            "You do not have permission to perform this action."
        )

    target_user.save(update_fields=['is_suspended'])

    return redirect(admin_url(request, 'users'))


@admin_required('communities.view')
def communities_manage(request):
    communities = community.objects.all().order_by('-createddt')

    return render(
        request,
        'custom_admin/communities.html',
        {'communities': communities}
    )


@admin_required('posts.view')
def posts_manage(request):
    posts = post.objects.all().order_by('-createddt')

    return render(
        request,
        'custom_admin/posts.html',
        {'posts': posts}
    )

@admin_required('posts.view')
def post_detail(request, post_id):
    post_obj = get_object_or_404(post, pk=post_id)

    return render(
        request,
        'custom_admin/post_detail.html',
        {'post_obj': post_obj}
    )


@admin_required('posts.delete')
@require_POST
def post_delete(request, post_id):
    post_obj = get_object_or_404(post, pk=post_id)

    post_obj.delete()

    return redirect(admin_url(request, 'posts'))

@admin_required('meetups.view')
def meetups_manage(request):
    meetups = meetup.objects.all().order_by('-createddt')

    return render(
        request,
        'custom_admin/meetups.html',
        {'meetups': meetups}
    )


@admin_required('support.view')
def contact_messages_manage(request):
    return support_views.support_messages_list(
        request,
        'custom_admin/contact_messages.html',
    )



@admin_required()
def support_dashboard_reply(request, message_id):
    return support_views.support_send_dashboard_reply(
        request,
        message_id,
        'contact_messages',
        'contact_message_detail',
    )


@admin_required()
def support_gmail_replied(request, message_id):
    return support_views.support_record_gmail_reply(
        request,
        message_id,
        'contact_message_detail',
    )


@admin_required()
def support_status_change(request, message_id):
    return support_views.support_change_status(
        request,
        message_id,
        'contact_message_detail',
    )
