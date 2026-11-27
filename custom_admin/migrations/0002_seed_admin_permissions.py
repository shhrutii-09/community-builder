
from django.db import migrations


PERMISSIONS = [
    # Website Users
    ("users.view", "View Website Users", "users"),
    ("users.edit", "Edit Website Users", "users"),
    ("users.suspend", "Suspend Website Users", "users"),
    ("users.reactivate", "Reactivate Website Users", "users"),

    # Communities
    ("communities.view", "View Communities", "communities"),
    ("communities.edit", "Edit Communities", "communities"),
    ("communities.suspend", "Suspend Communities", "communities"),

    # Posts
    ("posts.view", "View Posts", "posts"),
    ("posts.moderate", "Moderate Posts", "posts"),
    ("posts.delete", "Delete Posts", "posts"),

    # Meetups
    ("meetups.view", "View Meetups", "meetups"),
    ("meetups.manage", "Manage Meetups", "meetups"),
    ("meetups.cancel", "Cancel Meetups", "meetups"),

    # Payments
    ("payments.view", "View Payments", "payments"),
    ("payments.verify", "Verify Payments", "payments"),
    ("payments.refund", "Refund Payments", "payments"),

    # Support
    ("support.view", "View Support Messages", "support"),
    ("support.reply", "Reply to Support Messages", "support"),
    ("support.resolve", "Resolve Support Messages", "support"),
]


def create_permissions(apps, schema_editor):
    AdminPermission = apps.get_model("custom_admin", "AdminPermission")

    for codename, name, module in PERMISSIONS:
        AdminPermission.objects.update_or_create(
            codename=codename,
            defaults={
                "name": name,
                "module": module,
            },
        )


def remove_permissions(apps, schema_editor):
    AdminPermission = apps.get_model("custom_admin", "AdminPermission")
    AdminPermission.objects.filter(
        codename__in=[permission[0] for permission in PERMISSIONS]
    ).delete()


class Migration(migrations.Migration):

    dependencies = [
        ("custom_admin", "0001_initial"),
    ]

    operations = [
        migrations.RunPython(
            create_permissions,
            remove_permissions,
        ),
    ]
