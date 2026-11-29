
from urllib.parse import urlencode

from django.contrib import messages as django_messages
from django.http import HttpResponseForbidden
from django.shortcuts import get_object_or_404, redirect, render
from django.urls import reverse
from django.utils import timezone
from django.views.decorators.http import require_POST

from user.models import ContactMessage

from .permissions import has_admin_permission
from .support_services import (
    send_support_reply,
    record_gmail_reply,
)


def _has_permission(request, permission):
    """Check the logged-in admin's effective support permission."""

    try:
        admin_account = request.user.custom_admin_account
    except AttributeError:
        return False
    except Exception:
        return False

    return has_admin_permission(admin_account, permission)


def _portal_url(request, name, *args):
    """Build URLs inside the currently active admin portal."""

    namespace = request.resolver_match.namespace

    return reverse(
        f'{namespace}:{name}',
        args=args
    )


def _message_detail_redirect(request, message_id, detail_url_name):
    return redirect(
        _portal_url(request, detail_url_name, message_id)
    )



def support_messages_list(request, template_name, extra_context=None):
    """Shared support-message listing."""

    if not _has_permission(request, 'support.view'):
        return HttpResponseForbidden(
            "You do not have permission to view support messages."
        )

    messages_queryset = ContactMessage.objects.all().order_by(
        '-created_at'
    )

    context = {
        'messages': messages_queryset,
        'support_new_count': messages_queryset.filter(
            status='new'
        ).count(),
        'support_in_progress_count': messages_queryset.filter(
            status='in_progress'
        ).count(),
        'support_resolved_count': messages_queryset.filter(
            status='resolved'
        ).count(),
    }

    if extra_context:
        context.update(extra_context)

    return render(request, template_name, context)


def support_message_detail(
    request,
    message_id,
    template_name,
    list_url_name,
    detail_url_name,
    extra_context=None,
):
    """Shared support-message detail and reply-history view."""

    if not _has_permission(request, 'support.view'):
        return HttpResponseForbidden(
            "You do not have permission to view support messages."
        )

    contact_message = get_object_or_404(
        ContactMessage,
        pk=message_id
    )

    # Reading a message must not automatically resolve it.
    if not contact_message.is_read:
        contact_message.is_read = True
        contact_message.save(update_fields=['is_read'])

    gmail_params = urlencode({
        'view': 'cm',
        'fs': '1',
        'to': contact_message.email,
        'su': f"Re: {contact_message.subject}",
    })

    gmail_compose_url = (
        f'https://mail.google.com/mail/?{gmail_params}'
    )

    context = {
        'message': contact_message,
        'replies': contact_message.replies.select_related(
            'admin'
        ).all(),
        'status_choices': ContactMessage.STATUS_CHOICES,
        'can_reply': _has_permission(request, 'support.reply'),
        'can_resolve': _has_permission(request, 'support.resolve'),
        'gmail_compose_url': gmail_compose_url,
        'list_url': _portal_url(request, list_url_name),
        'detail_url': _portal_url(
            request,
            detail_url_name,
            message_id
        ),
    }
    if extra_context:
        context.update(extra_context)

    return render(request, template_name, context)


@require_POST
def support_send_dashboard_reply(
    request,
    message_id,
    list_url_name,
    detail_url_name,
):
    """Send an email reply and record its history."""

    if not _has_permission(request, 'support.reply'):
        return HttpResponseForbidden(
            "You do not have permission to reply to support messages."
        )

    contact_message = get_object_or_404(
        ContactMessage,
        pk=message_id
    )

    body = request.POST.get('reply_body', '').strip()

    if not body:
        django_messages.error(
            request,
            "Please enter a reply before sending."
        )
        return _message_detail_redirect(
            request, message_id, detail_url_name
        )

    try:
        send_support_reply(
            contact_message,
            request.user,
            body
        )

        django_messages.success(
            request,
            "Your support reply was sent successfully."
        )

    except Exception:
        django_messages.error(
            request,
            "The email could not be sent. Please check the email configuration and try again."
        )

    return _message_detail_redirect(
        request, message_id, detail_url_name
    )


@require_POST
def support_record_gmail_reply(
    request,
    message_id,
    detail_url_name,
):
    """Record an admin-confirmed reply sent through Gmail."""

    if not _has_permission(request, 'support.reply'):
        return HttpResponseForbidden(
            "You do not have permission to reply to support messages."
        )

    contact_message = get_object_or_404(
        ContactMessage,
        pk=message_id
    )

    record_gmail_reply(
        contact_message,
        request.user
    )

    django_messages.success(
        request,
        "Gmail reply recorded in support history."
    )

    return _message_detail_redirect(
        request, message_id, detail_url_name
    )


@require_POST
def support_change_status(
    request,
    message_id,
    detail_url_name,
):
    """Change a support message's status."""

    if not _has_permission(request, 'support.resolve'):
        return HttpResponseForbidden(
            "You do not have permission to change support status."
        )

    contact_message = get_object_or_404(
        ContactMessage,
        pk=message_id
    )

    new_status = request.POST.get('status', '').strip()

    valid_statuses = {
        value for value, label in ContactMessage.STATUS_CHOICES
    }

    if new_status not in valid_statuses:
        django_messages.error(
            request,
            "Invalid support status."
        )
        return _message_detail_redirect(
            request, message_id, detail_url_name
        )

    contact_message.status = new_status
    contact_message.save(update_fields=['status'])

    django_messages.success(
        request,
        f"Support status updated to {contact_message.get_status_display()}."
    )

    return _message_detail_redirect(
        request, message_id, detail_url_name
    )
