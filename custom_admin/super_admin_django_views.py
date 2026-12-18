from functools import wraps

from django.http import HttpResponseForbidden
from django.shortcuts import render

from .models import CustomAdminAccount
from django.contrib import messages
from django.shortcuts import redirect
from .forms import CustomAdminCreationForm
from django.shortcuts import get_object_or_404
from .forms import CustomAdminEditForm
from django.views.decorators.http import require_POST
from .models import AdminRole, AdminPermission
from .forms import AdminRoleForm
from django.contrib import admin
from django.db import transaction
from . import support_views
from datetime import datetime, timedelta
from django.db.models import Count
from django.db.models.functions import TruncMonth
from django.utils import timezone

from user.models import user, community, post, meetup

# @super_admin_required
# @require_POST
# @transaction.atomic
# def custom_admin_toggle_status(request, admin_id):
#     target_admin = get_object_or_404(
#         CustomAdminAccount.objects
#         .select_for_update()
#         .select_related("account"),
#         pk=admin_id,
#         is_super_admin=False,
#         account__is_superuser=False,
#     )

#     # If either status is inactive, reactivate both.
#     new_status = not (
#         target_admin.is_active and target_admin.account.is_active
#     )

#     target_admin.is_active = new_status
#     target_admin.save(update_fields=["is_active"])

#     target_admin.account.is_active = new_status
#     target_admin.account.save(update_fields=["is_active"])

#     if new_status:
#         messages.success(
#             request,
#             f"{target_admin.account.username} has been reactivated."
#         )
#     else:
#         messages.success(
#             request,
#             f"{target_admin.account.username} has been suspended."
#         )

#     return redirect("super_admin_django:custom_admins")

def admin_context(request, extra_context=None):
    context = admin.site.each_context(request)

    if extra_context:
        context.update(extra_context)

    return context

def super_admin_required(view_func):
    @wraps(view_func)
    def wrapper(request, *args, **kwargs):
        if not request.user.is_authenticated:
            return HttpResponseForbidden("Authentication required.")

        try:
            admin_account = request.user.custom_admin_account
        except CustomAdminAccount.DoesNotExist:
            return HttpResponseForbidden("Super Admin access required.")

        if (
            not admin_account.is_active
            or not admin_account.account.is_active
            or not admin_account.is_super_admin
        ):
            return HttpResponseForbidden("Super Admin access required.")

        return view_func(request, *args, **kwargs)

    return wrapper


@super_admin_required
def custom_admins_list(request):
    custom_admins = (
        CustomAdminAccount.objects
        .select_related("account", "created_by")
        .prefetch_related("roles")
        .order_by("account__username")
    )

    return render(
        request,
        "admin/custom_admins/list.html",
        admin_context(request, {
            "title": "Custom Admins",
            "custom_admins": custom_admins,
        }),
    )
    
    
@super_admin_required
def custom_admin_create(request):
    form = CustomAdminCreationForm(request.POST or None)

    if request.method == "POST" and form.is_valid():
        form.save(created_by=request.user)

        messages.success(
            request,
            "Delegated Admin created successfully."
        )

        return redirect("super_admin_django:custom_admins")

    return render(
        request,
        "admin/custom_admins/form.html",
        admin_context(request, {
            "title": "Create Custom Admin",
            "form": form,
            "page_heading": "Create Delegated Admin",
        }),
    )
    
    
@super_admin_required
def custom_admin_edit(request, admin_id):
    target_admin = get_object_or_404(
        CustomAdminAccount.objects
        .select_related("account")
        .prefetch_related(
            "roles",
            "individual_permissions",
            "denied_permissions",
        ),
        pk=admin_id,
        is_super_admin=False,
    )

    form = CustomAdminEditForm(
        request.POST or None,
        admin_account=target_admin,
    )

    if request.method == "POST" and form.is_valid():
        form.save()

        messages.success(
            request,
            "Delegated Admin permissions updated successfully."
        )

        return redirect("super_admin_django:custom_admins")

    return render(
        request,
        "admin/custom_admins/edit.html",
        admin_context(request, {
            "title": "Edit Custom Admin",
            "page_heading": "Edit Delegated Admin",
            "target_admin": target_admin,
            "form": form,
        }),
    )
    
@super_admin_required
@require_POST
@transaction.atomic
def custom_admin_toggle_status(request, admin_id):
    target_admin = get_object_or_404(
        CustomAdminAccount.objects
        .select_for_update()
        .select_related("account"),
        pk=admin_id,
        is_super_admin=False,
        account__is_superuser=False,
    )

    # If either status is inactive, reactivate both.
    new_status = not (
        target_admin.is_active and target_admin.account.is_active
    )

    target_admin.is_active = new_status
    target_admin.save(update_fields=["is_active"])

    target_admin.account.is_active = new_status
    target_admin.account.save(update_fields=["is_active"])

    if new_status:
        messages.success(
            request,
            f"{target_admin.account.username} has been reactivated."
        )
    else:
        messages.success(
            request,
            f"{target_admin.account.username} has been suspended."
        )

    return redirect("super_admin_django:custom_admins")    

@super_admin_required
def roles_permissions_list(request):
    roles = AdminRole.objects.prefetch_related(
        "permissions"
    ).order_by("name")

    return render(
        request,
        "admin/roles_permissions/list.html",
        admin_context(request, {
            "title": "Roles & Permissions",
            "roles": roles,
        }),
    )


@super_admin_required
def role_create(request):
    form = AdminRoleForm(request.POST or None)

    if request.method == "POST" and form.is_valid():
        form.save()
        messages.success(request, "Role created successfully.")
        return redirect("super_admin_django:roles_permissions")

    selected_permission_ids = (
        request.POST.getlist("permissions")
        if request.method == "POST"
        else []
    )

    return render(
        request,
        "admin/roles_permissions/form.html",
        admin_context(request, {
            "title": "Create Admin Role",
            "page_heading": "Create Admin Role",
            "form": form,
            "selected_permission_ids": selected_permission_ids,
        }),
    )


@super_admin_required
def role_edit(request, role_id):
    role = get_object_or_404(AdminRole, pk=role_id)

    if role.is_system:
        messages.error(request, "System roles cannot be edited.")
        return redirect("super_admin_django:roles_permissions")

    form = AdminRoleForm(
        request.POST or None,
        instance=role,
    )

    if request.method == "POST" and form.is_valid():
        form.save()
        messages.success(request, "Role updated successfully.")
        return redirect("super_admin_django:roles_permissions")

    selected_permission_ids = (
        request.POST.getlist("permissions")
        if request.method == "POST"
        else [
            str(pk)
            for pk in role.permissions.values_list("pk", flat=True)
        ]
    )

    return render(
    request,
    "admin/roles_permissions/form.html",
    admin_context(request, {
        "title": "Edit Admin Role",
        "page_heading": "Edit Admin Role",
        "form": form,
        "role": role,
        "selected_permission_ids": selected_permission_ids,
    }),
)


@super_admin_required
@require_POST
def role_delete(request, role_id):
    role = get_object_or_404(AdminRole, pk=role_id)

    if role.is_system:
        messages.error(request, "System roles cannot be deleted.")

    elif role.custom_admins.exists():
        messages.error(
            request,
            "This role is assigned to one or more Custom Admins "
            "and cannot be deleted.",
        )

    else:
        role.delete()
        messages.success(request, "Role deleted successfully.")

    return redirect("super_admin_django:roles_permissions")



@super_admin_required
def support_messages_list(request):
    return support_views.support_messages_list(
        request,
        'admin/support/messages.html',
        extra_context=admin_context(request),
    )


@super_admin_required
def support_message_detail(request, message_id):
    return support_views.support_message_detail(
        request,
        message_id,
        'admin/support/detail.html',
        'support_messages',
        'support_message_detail',
        extra_context=admin_context(request),
    )


@super_admin_required
def support_dashboard_reply(request, message_id):
    return support_views.support_send_dashboard_reply(
        request,
        message_id,
        'support_messages',
        'support_message_detail',
    )


@super_admin_required
def support_gmail_replied(request, message_id):
    return support_views.support_record_gmail_reply(
        request,
        message_id,
        'support_message_detail',
    )


@super_admin_required
def support_status_change(request, message_id):
    return support_views.support_change_status(
        request,
        message_id,
        'support_message_detail',
    )
    
    

@super_admin_required
def platform_insights(request):
    current_year = timezone.localdate().year

    # Find the earliest year containing records.
    earliest_years = []

    for model, date_field in [
        (user, "registrationdt"),
        (community, "createddt"),
        (post, "createddt"),
        (meetup, "createddt"),
    ]:
        first_record = (
            model.objects
            .order_by(date_field)
            .values_list(date_field, flat=True)
            .first()
        )

        if first_record:
            earliest_years.append(
                timezone.localtime(first_record).year
            )

    earliest_year = min(earliest_years, default=current_year)

    available_years = list(
        range(current_year, earliest_year - 1, -1)
    )

    # Read the selected year from the URL.
    try:
        selected_year = int(request.GET.get("year", current_year))
    except (TypeError, ValueError):
        selected_year = current_year

    if selected_year not in available_years:
        selected_year = current_year

    start_datetime = timezone.make_aware(
        datetime(selected_year, 1, 1),
        timezone.get_current_timezone(),
    )

    end_datetime = timezone.make_aware(
        datetime(selected_year + 1, 1, 1),
        timezone.get_current_timezone(),
    )

    def monthly_counts(model, date_field):
        records = (
            model.objects
            .filter(
                **{
                    f"{date_field}__gte": start_datetime,
                    f"{date_field}__lt": end_datetime,
                }
            )
            .values_list(date_field, flat=True)
        )

        counts = {}

        for record_date in records:
            if record_date is None:
                continue

            local_date = timezone.localtime(record_date).date()
            month = local_date.month

            counts[month] = counts.get(month, 0) + 1

        return [
            {
                "label": datetime(selected_year, month, 1).strftime("%b"),
                "count": counts.get(month, 0),
            }
            for month in range(1, 13)
        ]

    context = {
        "title": "Platform Insights",
        "total_users": user.objects.count(),
        "total_communities": community.objects.count(),
        "total_posts": post.objects.count(),
        "total_meetups": meetup.objects.count(),

        "selected_year": selected_year,
        "available_years": available_years,

        "user_trend": monthly_counts(user, "registrationdt"),
        "community_trend": monthly_counts(community, "createddt"),
        "post_trend": monthly_counts(post, "createddt"),
        "meetup_trend": monthly_counts(meetup, "createddt"),

        "recent_users": user.objects.order_by("-registrationdt")[:5],
        "recent_communities": community.objects.select_related(
            "userid"
        ).order_by("-createddt")[:5],
        "recent_posts": post.objects.select_related(
            "userid"
        ).order_by("-createddt")[:5],
        "recent_meetups": meetup.objects.select_related(
            "created_by"
        ).order_by("-createddt")[:5],
    }

    context["charts"] = [
        {
            "title": "User Registrations",
            "data": context["user_trend"],
        },
        {
            "title": "Community Growth",
            "data": context["community_trend"],
        },
        {
            "title": "Post Activity",
            "data": context["post_trend"],
        },
        {
            "title": "Meetup Activity",
            "data": context["meetup_trend"],
        },
    ]

    return render(
        request,
        "admin/platform_insights/dashboard.html",
        admin_context(request, context),
    )
