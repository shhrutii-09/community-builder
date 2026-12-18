
from django.contrib import admin
from django.urls import path

from . import super_admin_django_views as views

app_name = 'super_admin_django'
urlpatterns = [
    # Custom Admin management
        # Super Admin Platform Insights
    path(
        'platform-insights/',
        admin.site.admin_view(views.platform_insights),
        name='platform_insights',
    ),
    path(
        'custom-admins/',
        admin.site.admin_view(views.custom_admins_list),
        name='custom_admins',
    ),
    path(
        'custom-admins/create/',
        admin.site.admin_view(views.custom_admin_create),
        name='custom_admin_create',
    ),
    path(
        'custom-admins/<int:admin_id>/edit/',
        admin.site.admin_view(views.custom_admin_edit),
        name='custom_admin_edit',
    ),
    path(
    'custom-admins/<int:admin_id>/toggle-status/',
    admin.site.admin_view(views.custom_admin_toggle_status),
    name='custom_admin_toggle_status',
    ),

    # Roles & Permissions management
    path(
        'roles-permissions/',
        admin.site.admin_view(views.roles_permissions_list),
        name='roles_permissions',
    ),
    path(
        'roles-permissions/create/',
        admin.site.admin_view(views.role_create),
        name='role_create',
    ),
    path(
        'roles-permissions/<int:role_id>/edit/',
        admin.site.admin_view(views.role_edit),
        name='role_edit',
    ),
    path(
        'roles-permissions/<int:role_id>/delete/',
        admin.site.admin_view(views.role_delete),
        name='role_delete',
    ),
    
    

    # Super Admin Support
    path(
        'support/',
        admin.site.admin_view(views.support_messages_list),
        name='support_messages',
    ),
    path(
        'support/<int:message_id>/',
        admin.site.admin_view(views.support_message_detail),
        name='support_message_detail',
    ),
    path(
        'support/<int:message_id>/reply/',
        admin.site.admin_view(views.support_dashboard_reply),
        name='support_dashboard_reply',
    ),
    path(
        'support/<int:message_id>/gmail-replied/',
        admin.site.admin_view(views.support_gmail_replied),
        name='support_gmail_replied',
    ),
    path(
        'support/<int:message_id>/status/',
        admin.site.admin_view(views.support_status_change),
        name='support_status_change',
    ),

]
