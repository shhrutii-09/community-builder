from django.utils import timezone
from django.shortcuts import redirect
from .models import user


class ActiveUserMiddleware:
    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        if 'userid' in request.session:
            userid = request.session['userid']

            current_user = user.objects.filter(pk=userid).only(
                'is_suspended'
            ).first()

            if not current_user or current_user.is_suspended:
                request.session.flush()
                return redirect('signin')

            user.objects.filter(pk=userid).update(
                last_seen=timezone.now()
            )

        response = self.get_response(request)
        return response