
from django.shortcuts import render, redirect, get_object_or_404
from django.views.decorators.http import require_POST
from django.http import HttpResponseBadRequest

from user.models import (
    user, community, post, meetup, ContactMessage
)
from .models import CustomAdminAccount, AdminRole, AdminPermission
from .permissions import admin_required


@admin_required()
def dashboard(request):
    # Initially, only Super Admin can access the dashboard.
    if not request.custom_admin_account.is_super_admin:
        return render(
            request,
            'custom_admin/dashboard.html',
            {
                'total_users': 0,
                'total_communities': 0,
                'total_posts': 0,
                'total_meetups': 0,
                'recent_users': [],
                'recent_posts': [],
                'recent_communities': [],
            },
        )

    total_users = user.objects.count()
    total_communities = community.objects.count()
    total_posts = post.objects.count()
    total_meetups = meetup.objects.count()

    recent_users = user.objects.order_by('-registrationdt')[:5]
    recent_posts = post.objects.order_by('-createddt')[:5]
    recent_communities = community.objects.order_by('-createddt')[:5]

    context = {
        'total_users': total_users,
        'total_communities': total_communities,
        'total_posts': total_posts,
        'total_meetups': total_meetups,
        'recent_users': recent_users,
        'recent_posts': recent_posts,
        'recent_communities': recent_communities,
    }

    return render(request, 'custom_admin/dashboard.html', context)


@admin_required('users.view')
def users_manage(request):
    users = user.objects.all().order_by('-registrationdt')

    return render(
        request,
        'custom_admin/users.html',
        {'users': users}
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

    return redirect('custom_admin:users')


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
    messages = ContactMessage.objects.all().order_by('-created_at')

    return render(
        request,
        'custom_admin/contact_messages.html',
        {'messages': messages}
    )
