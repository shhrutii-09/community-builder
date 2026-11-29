
from django.conf import settings
from django.db import models


class AdminPermission(models.Model):
    """
    An individual action that a Custom Admin can perform.
    Example: users.view, users.suspend
    """

    name = models.CharField(max_length=100)
    codename = models.CharField(max_length=100, unique=True)
    module = models.CharField(max_length=50)
    description = models.TextField(blank=True)

    class Meta:
        ordering = ['module', 'name']
        default_permissions = ()

    def __str__(self):
        return f"{self.module} - {self.name}"


class AdminRole(models.Model):
    name = models.CharField(max_length=100, unique=True)
    description = models.TextField(blank=True)
    permissions = models.ManyToManyField(
        AdminPermission, related_name='roles', blank=True
    )
    is_system = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ['name']
        default_permissions = ()

    def __str__(self):
        return self.name


class CustomAdminAccount(models.Model):
    """
    Connects a Django login account to UniVo's admin permission system.
    """

    account = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name='custom_admin_account'
    )

    is_super_admin = models.BooleanField(default=False)

    is_active = models.BooleanField(default=True)

    created_by = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='created_custom_admins'
    )



    roles = models.ManyToManyField(
        AdminRole,
        related_name='custom_admins',
        blank=True
    )

    individual_permissions = models.ManyToManyField(
        AdminPermission,
        related_name='individually_granted_to',
        blank=True
    )

    denied_permissions = models.ManyToManyField(
        AdminPermission,
        related_name='individually_denied_for',
        blank=True
    )

    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        default_permissions = ()

    def __str__(self):
        return self.account.username



class ContactMessageReply(models.Model):

    CHANNEL_CHOICES = [
        ('dashboard', 'UniVo Dashboard'),
        ('gmail', 'Gmail'),
    ]

    contact_message = models.ForeignKey(
        'user.ContactMessage',
        on_delete=models.CASCADE,
        related_name='replies'
    )

    admin = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='support_replies'
    )

    channel = models.CharField(
        max_length=20,
        choices=CHANNEL_CHOICES
    )

    body = models.TextField(blank=True)

    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ['created_at']
        default_permissions = ()

    def __str__(self):
        return (
            f"{self.get_channel_display()} reply "
            f"for contact message #{self.contact_message_id}"
        )
