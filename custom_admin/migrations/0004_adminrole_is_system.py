
from django.db import migrations, models


SYSTEM_ROLE_NAMES = [
    "User Manager",
    "Community Manager",
    "Content Moderator",
    "Meetup Manager",
    "Payment Manager",
    "Support Manager",
]


def mark_system_roles(apps, schema_editor):
    AdminRole = apps.get_model("custom_admin", "AdminRole")

    AdminRole.objects.filter(
        name__in=SYSTEM_ROLE_NAMES
    ).update(is_system=True)


class Migration(migrations.Migration):

    dependencies = [
        ('custom_admin', '0003_seed_admin_roles'),
    ]

    operations = [
        migrations.AddField(
            model_name='adminrole',
            name='is_system',
            field=models.BooleanField(default=False),
        ),
        migrations.RunPython(
            mark_system_roles,
            migrations.RunPython.noop,
        ),
    ]
