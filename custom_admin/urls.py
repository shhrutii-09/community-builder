
from django.urls import path
from . import views

app_name = 'custom_admin'

urlpatterns = [
    path('', views.dashboard, name='dashboard'),

    # Regular UniVo website users
    path('users/', views.users_manage, name='users'),
    path(
        'users/<int:user_id>/suspension/',
        views.change_user_suspension,
        name='change_user_suspension'
    ),

    # Platform Custom Admins
    path(
        'custom-admins/',
        views.custom_admins_manage,
        name='custom_admins'
    ),

    path(
    'roles-permissions/',
    views.roles_permissions_manage,
    name='roles_permissions'
    ),

    path('communities/', views.communities_manage, name='communities'),
    path('posts/', views.posts_manage, name='posts'),
    path('meetups/', views.meetups_manage, name='meetups'),
    path(
        'contact-messages/',
        views.contact_messages_manage,
        name='contact_messages'
    ),
]
