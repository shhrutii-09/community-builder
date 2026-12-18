from django.urls import path
from . import views

app_name = 'custom_admin'

urlpatterns = [
    path('roles-permissions/', views.roles_permissions_manage, name='roles_permissions'),
    path('roles-permissions/', views.roles_permissions_manage, name='dashboard'),

    # Management pages shared with the Super Admin portal
    path('users/', views.users_manage, name='users'),
    path('communities/', views.communities_manage, name='communities'),
    path('posts/', views.posts_manage, name='posts'),
    path('meetups/', views.meetups_manage, name='meetups'),
    path('contact-messages/', views.contact_messages_manage, name='contact_messages'),

    path('custom-admins/', views.custom_admins_manage, name='custom_admins'),
path('custom-admins/create/', views.custom_admin_create, name='custom_admin_create'),
path('custom-admins/<int:admin_id>/edit/', views.custom_admin_edit, name='custom_admin_edit'),
]