
from django.db import migrations


ROLES = {
    "User Manager": {
        "description": "Manages UniVo website user accounts.",
        "permissions": [
            "users.view",
            "users.edit",
            "users.suspend",
            "users.reactivate",
        ],
    },
    "Community Manager": {
        "description": "Manages communities on the platform.",
        "permissions": [
            "communities.view",
            "communities.edit",
            "communities.suspend",
        ],
    },
    "Content Moderator": {
        "description": "Reviews and moderates website posts.",
        "permissions": [
            "posts.view",
            "posts.moderate",
            "posts.delete",
        ],
    },
    "Meetup Manager": {
        "description": "Manages platform meetups.",
        "permissions": [
            "meetups.view",
            "meetups.manage",
            "meetups.cancel",
        ],
    },
    "Payment Manager": {
        "description": "Handles payment-related administration.",
        "permissions": [
            "payments.view",
            "payments.verify",
            "payments.refund",
        ],
    },
    "Support Manager": {
        "description": "Handles user support messages.",
        "permissions": [
            "support.view",
            "support.reply",
            "support.resolve",
        ],
    },
}


def create_roles(apps, schema_editor):
    AdminRole = apps.get_model("custom_admin", "AdminRole")
    AdminPermission = apps.get_model("custom_admin", "AdminPermission")

    for role_name, role_data in ROLES.items():
        role, _ = AdminRole.objects.update_or_create(
            name=role_name,
            defaults={
                "description": role_data["description"],
            },
        )

        permissions = AdminPermission.objects.filter(
            codename__in=role_data["permissions"]
        )

        role.permissions.set(permissions)


def remove_roles(apps, schema_editor):
    AdminRole = apps.get_model("custom_admin", "AdminRole")
    AdminRole.objects.filter(name__in=ROLES.keys()).delete()


class Migration(migrations.Migration):

    dependencies = [
        ("custom_admin", "0002_seed_admin_permissions"),
    ]

    operations = [
        migrations.RunPython(create_roles, remove_roles),
    ]
