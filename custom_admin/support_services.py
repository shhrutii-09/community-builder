
from django.conf import settings
from django.core.mail import EmailMessage

from .models import ContactMessageReply


def send_support_reply(contact_message, admin_user, body):
    """
    Send a support reply through the configured Django email backend.

    A reply-history record is created only after Django reports
    that the email was successfully accepted by the email backend.
    """

    body = body.strip()

    if not body:
        raise ValueError("Reply message cannot be empty.")

    email = EmailMessage(
        subject=f"Re: {contact_message.subject}",
        body=body,
        from_email=settings.DEFAULT_FROM_EMAIL,
        to=[contact_message.email],
    )

    sent_count = email.send(fail_silently=False)

    if sent_count != 1:
        raise RuntimeError("The support reply email could not be sent.")

    return ContactMessageReply.objects.create(
        contact_message=contact_message,
        admin=admin_user,
        channel='dashboard',
        body=body,
    )


def record_gmail_reply(contact_message, admin_user):
    """
    Record a reply that the admin has independently sent through Gmail.

    This function must only be called after explicit admin confirmation.
    Opening Gmail alone must never create a reply-history record.
    """

    return ContactMessageReply.objects.create(
        contact_message=contact_message,
        admin=admin_user,
        channel='gmail',
        body='',
    )
