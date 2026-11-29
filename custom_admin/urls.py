
from django.urls import path
from . import views

app_name = 'custom_admin'

urlpatterns = [
    path('', views.dashboard, name='dashboard'),
    path('login/', views.custom_admin_login, name='login'),
    path('logout/', views.custom_admin_logout, name='logout'),
    # Regular UniVo website users
    path('users/', views.users_manage, name='users'),
    path(
        'users/<int:user_id>/suspension/',
        views.change_user_suspension,
        name='change_user_suspension'
    ),

    path(
    'users/<int:user_id>/',
    views.user_detail,
    name='user_detail'
    ),
    # Platform Custom Admins
    path(
        'custom-admins/',
        views.custom_admins_manage,
        name='custom_admins'
    ),

    path(
        'custom-admins/create/',
        views.custom_admin_create,
        name='custom_admin_create'
    ),
    
    path(
    'custom-admins/<int:admin_id>/edit/',
    views.custom_admin_edit,
    name='custom_admin_edit'
    ),

    path(
    'roles-permissions/',
    views.roles_permissions_manage,
    name='roles_permissions'
    ),

    path('communities/', views.communities_manage, name='communities'),
    path('posts/', views.posts_manage, name='posts'),
    path(
    'posts/<int:post_id>/',
    views.post_detail,
    name='post_detail'
    ),
    path(
        'posts/<int:post_id>/delete/',
        views.post_delete,
        name='post_delete'
    ),
    path('meetups/', views.meetups_manage, name='meetups'),
    path(
        'contact-messages/',
        views.contact_messages_manage,
        name='contact_messages'
    ),
    path(
    'contact-messages/<int:message_id>/',
    views.contact_message_detail,
    name='contact_message_detail'
),
    
    # Support workflow actions
    path(
        'contact-messages/<int:message_id>/reply/',
        views.support_dashboard_reply,
        name='support_dashboard_reply'
    ),
    path(
        'contact-messages/<int:message_id>/gmail-replied/',
        views.support_gmail_replied,
        name='support_gmail_replied'
    ),
    path(
        'contact-messages/<int:message_id>/status/',
        views.support_status_change,
        name='support_status_change'
    ),

    path('roles/create/', views.role_create, name='role_create'),
    path('roles/<int:role_id>/edit/', views.role_edit, name='role_edit'),
    path('roles/<int:role_id>/delete/', views.role_delete, name='role_delete'),
]
