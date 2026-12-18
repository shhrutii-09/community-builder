# from django.apps import AppConfig

# class CustomAdminConfig(AppConfig):
#     default_auto_field = 'django.db.models.BigAutoField'
#     name = 'custom_admin'
from django.apps import AppConfig


class CustomAdminConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'custom_admin'

    def ready(self):
        from django.contrib import admin
        from django.contrib.auth.models import Group

        try:
            admin.site.unregister(Group)
        except admin.sites.NotRegistered:
            pass