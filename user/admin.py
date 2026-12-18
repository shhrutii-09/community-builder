from django.contrib import admin
from django import forms
from datetime import date
from django.contrib.auth.hashers import make_password
from .models import *
from .security import password_error
from django.db.models import Q
from django.utils import timezone

# Register your models here.
admin.site.register(city)
admin.site.register(state)
@admin.register(category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ('categoryname',)
    search_fields = ('categoryname',)
    ordering = ('categoryname',)
    actions = None
    list_per_page = 20
GENDER_CHOICES = [('male', 'Male'), ('female', 'Female')]

# class UserForm(forms.ModelForm):
#     gender = forms.ChoiceField(choices=GENDER_CHOICES, widget=forms.RadioSelect)
#     state_select = forms.ModelChoiceField(
#         queryset=state.objects.all(),
#         required=False,
#         label='State',
#         widget=forms.Select(attrs={'id': 'id_state_select'}),
#     )

#     class Meta:
#         model = user
#         fields = '__all__'
#         widgets = {
#             'dob': forms.DateInput(attrs={
#                 'type': 'date',
#                 'max': date.today().isoformat(),
#             }),
#         }

#     def __init__(self, *args, **kwargs):
#         super().__init__(*args, **kwargs)
#         # Pre-select the state if editing an existing user
#         if self.instance and self.instance.pk and self.instance.cityid:
#             self.fields['state_select'].initial = self.instance.cityid.stateid

#     class Media:
#         js = ('admin/js/admin_state_city.js',)


class UserForm(forms.ModelForm):
    gender = forms.ChoiceField(choices=GENDER_CHOICES, widget=forms.RadioSelect)

    state_select = forms.ModelChoiceField(
        queryset=state.objects.all(),
        required=False,
        label='State',
        widget=forms.Select(attrs={'id': 'id_state_select'}),
    )
    new_password = forms.CharField(
        required=False,
        label='Set password',
        widget=forms.PasswordInput(
            render_value=False,
            attrs={'autocomplete': 'new-password'}
        ),
    )
    def clean_new_password(self):
        pw = self.cleaned_data.get('new_password')
        if pw:
            err = password_error(pw)
            if err:
                raise forms.ValidationError(err)
        return pw

    class Meta:
        model = user
        # password: never shown (use "Set new password" below).
        # last_*: maintained automatically by the app. They were rendered as hidden
        # inputs that failed validation, so any user who had ever logged in could
        # not be saved from this page.
        exclude = (
            'password',
            'profile',
            'bio',
            'is_suspended',
            'last_checked_chats',
            'last_checked_activity',
            'last_checked_invites',
            'last_seen',
        )
        widgets = {
            'dob': forms.DateInput(attrs={
                'type': 'date',
                'max': date.today().isoformat(),
            }),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        if self.instance and self.instance.pk:
            self.fields.pop('new_password', None)

            if self.instance.cityid:
                self.fields['state_select'].initial = self.instance.cityid.stateid

    # def clean_new_password(self):
    #     pw = self.cleaned_data.get('new_password')
    #     if pw:
    #         err = password_error(pw)
    #         if err:
    #             raise forms.ValidationError(err)
    #     return pw

    class Media:
        js = ('admin/js/admin_state_city.js',)



@admin.register(user)
class UserAdmin(admin.ModelAdmin):
    change_form_template = 'admin/user/user/change_form.html'
    form = UserForm

    list_display = ('userid', 'username', 'email', 'gender', 'registrationdt')
    search_fields = ('username', 'email')

    fieldsets = (
    ('Personal Information', {
        'fields': ('username', 'email', 'phone', 'dob', 'gender')
    }),
    ('Location Information', {
        'fields': ('state_select', 'cityid')
    }),
    ('Account Information', {
        'fields': ('google_id', 'new_password')
    }),
    )

    def get_fieldsets(self, request, obj=None):
        if obj is not None:
            return self.fieldsets[:-1] + (
                ('Account Information', {
                    'fields': ('google_id',)
                }),
            )
        return self.fieldsets

    actions = None

    def has_delete_permission(self, request, obj=None):
        return False

    def save_model(self, request, obj, form, change):
        new_pw = form.cleaned_data.get('new_password')

        if new_pw:
            obj.password = make_password(new_pw)
        elif not change:
            obj.password = make_password(None)

        super().save_model(request, obj, form, change)

    class Media:
        js = ('admin/js/admin_state_city.js',)


@admin.register(community)
class CommunityAdmin(admin.ModelAdmin):
    list_display = ('communityid', 'communitytitle', 'categoryid', 'userid', 'createddt')
    search_fields = ('communitytitle', 'userid__username')
    list_filter = ()
    actions = None


# class MembershipStatusFilter(admin.SimpleListFilter):
#     title = 'membership status'
#     parameter_name = 'status'

#     def lookups(self, request, model_admin):
#         return (
#             ('1', 'Active'),
#             ('0', 'Pending'),
#         )

#     def queryset(self, request, queryset):
#         if self.value() == '1':
#             return queryset.filter(status=1)
#         if self.value() == '0':
#             return queryset.filter(status=0)
#         return queryset
    

class CommunityChoiceField(forms.ModelChoiceField):
    def label_from_instance(self, obj):
        return obj.communitytitle


class UserChoiceField(forms.ModelChoiceField):
    def label_from_instance(self, obj):
        return obj.username


class CommunityMemberAdminForm(forms.ModelForm):

    communityid = CommunityChoiceField(
        queryset=community.objects.order_by('communitytitle'),
        label='Community',
        empty_label='Select a community',
        help_text='Choose the community this membership belongs to.'
    )

    userid = UserChoiceField(
        queryset=user.objects.order_by('username'),
        label='Member',
        empty_label='Select a user',
        help_text='Choose the user who will receive this membership.'
    )

    status = forms.TypedChoiceField(
        choices=[
            (1, 'Active — Membership approved'),
            (0, 'Pending — Awaiting approval'),
        ],
        coerce=int,
        label='Membership Status',
        help_text='Active members have approved membership. Pending members are awaiting approval.'
    )

    # post_request_status = forms.TypedChoiceField(
    #     choices=[
    #         (0, 'Not requested'),
    #         (1, 'Pending approval'),
    #         (2, 'Approved'),
    #     ],
    #     coerce=int,
    #     label='Post Request Status',
    #     help_text='Tracks the member’s separate request for posting access.'
    # )

    class Meta:
        model = communitymember
        fields = (
            'communityid',
            'userid',
            'role',
            'status',
            'can_post',
            'post_request_status',
        )

        labels = {
            'role': 'Community Role',
            'can_post': 'Posting Permission',
        }

        help_texts = {
            'role': 'Admin is a community administrator; Member is a regular member.',
            'can_post': 'Allow this member to create posts in the community.',
        }

    
@admin.register(communitymember)
class CommunityMemberAdmin(admin.ModelAdmin):
    form = CommunityMemberAdminForm
    fieldsets = (
    ('Membership Details', {
        'fields': ('communityid', 'userid', 'role', 'status')
    }),
    ('Posting Access', {
        'fields': ('can_post',)
    }),
)
    change_form_template = 'admin/user/communitymember/change_form.html'
    list_display = (
        'communitymemberid',
        'member_name',
        'community_name',
        'role_label',
        'membership_status',
        'can_post',
        'addeddt',
    )

    search_fields = (
        'userid__username',
        'userid__email',
        'communityid__communitytitle',
    )

    list_filter = ()
    actions = None

    ordering = ('-addeddt',)
    list_per_page = 25
    change_list_template = 'admin/user/communitymember/change_list.html'

    @admin.display(description='Member', ordering='userid__username')
    def member_name(self, obj):
        return obj.userid.username

    @admin.display(description='Community', ordering='communityid__communitytitle')
    def community_name(self, obj):
        return obj.communityid.communitytitle

    @admin.display(description='Role', ordering='role')
    def role_label(self, obj):
        return obj.get_role_display()

    @admin.display(description='Membership Status', ordering='status')
    def membership_status(self, obj):
        status_labels = {
            1: 'Active',
            0: 'Pending',
        }
        return status_labels.get(obj.status, f'Unknown ({obj.status})')

    def changelist_view(self, request, extra_context=None):
        extra_context = extra_context or {}

        extra_context.update({
            'total_members': self.model.objects.count(),
            'active_members': self.model.objects.filter(status=1).count(),
            'pending_members': self.model.objects.filter(status=0).count(),
        })

        return super().changelist_view(
            request,
            extra_context=extra_context,
        )

@admin.register(communityAdmins)
class CommunityAdminsAdmin(admin.ModelAdmin):
    list_display = ('communityAdminsid', 'communityid', 'adminid', 'addedbyuserid', 'addeddt')
    search_fields = ('adminid__username',)



@admin.register(post)
class PostAdmin(admin.ModelAdmin):
    change_list_template = 'admin/user/post/change_list.html'
    change_form_template = 'admin/user/post/change_form.html'

    list_display = (
        'post_title',
        'post_author',
        'post_community',
        'approval_status',
        'createddt',
    )

    search_fields = (
        'posttitle',
        'description',
        'userid__username',
        'communityid__communitytitle',
    )

    ordering = ('-createddt',)
    list_select_related = ('userid', 'communityid')
    actions = None
    list_per_page = 20

    @admin.display(description='Post', ordering='posttitle')
    def post_title(self, obj):
        return obj.posttitle

    @admin.display(description='Author', ordering='userid__username')
    def post_author(self, obj):
        return obj.userid.username

    @admin.display(description='Community', ordering='communityid__communitytitle')
    def post_community(self, obj):
        return obj.communityid.communitytitle if obj.communityid else 'No community'

    @admin.display(description='Approval', ordering='isapproved')
    def approval_status(self, obj):
        return 'Approved' if obj.isapproved else 'Pending'

    def get_readonly_fields(self, request, obj=None):
        if obj and request.GET.get('view') == '1':
            return [field.name for field in self.model._meta.fields]
        return super().get_readonly_fields(request, obj)

    def change_view(self, request, object_id, form_url='', extra_context=None):
        if request.GET.get('view') == '1':
            extra_context = extra_context or {}
            extra_context['show_save'] = False
            extra_context['show_save_and_continue'] = False
            extra_context['show_save_and_add_another'] = False
        return super().change_view(
            request, object_id, form_url, extra_context=extra_context
        )



@admin.register(comment)
class CommentAdmin(admin.ModelAdmin):
    change_form_template = 'admin/user/comment/change_form.html'

    list_display = (
        'comment_preview',
        'commenter',
        'related_post',
        'createddt',
    )

    search_fields = (
        'comment',
        'userid__username',
        'postid__posttitle',
    )

    ordering = ('-createddt',)
    list_select_related = ('userid', 'postid')
    actions = None
    list_per_page = 20

    readonly_fields = (
        'comment',
        'userid',
        'postid',
        'createddt',
    )

    fields = (
        'comment',
        'userid',
        'postid',
        'createddt',
    )

    def has_add_permission(self, request):
        return False

    @admin.display(description='Comment')
    def comment_preview(self, obj):
        return obj.comment[:80] + ('...' if len(obj.comment) > 80 else '')

    @admin.display(description='Author')
    def commenter(self, obj):
        return obj.userid.username

    @admin.display(description='Post')
    def related_post(self, obj):
        return obj.postid.posttitle


# @admin.register(like)
# class LikeAdmin(admin.ModelAdmin):
#     list_display = ('likeid', 'postid', 'userid')

@admin.register(blog)
class BlogAdmin(admin.ModelAdmin):
    list_display = ('blogid', 'title', 'author', 'createddt')
    search_fields = ('title', 'description')
    list_filter = ('categoryid',)


@admin.register(meetup)
class MeetupAdmin(admin.ModelAdmin):
    change_list_template = 'admin/user/meetup/change_list.html'
    change_form_template = 'admin/user/meetup/change_form.html'

    list_display = (
        'meetup_title',
        'meetup_type_label',
        'meetup_community',
        'meeting_date',
        'meetup_creator',
        'createddt',
    )

    search_fields = (
        'title',
        'description',
        'communityid__communitytitle',
        'created_by__username',
    )

    ordering = ('meeting_date',)
    list_select_related = ('communityid', 'created_by')
    list_filter = ()
    actions = None
    list_per_page = 20

    @admin.display(description='Meetup', ordering='title')
    def meetup_title(self, obj):
        return obj.title

    @admin.display(description='Type', ordering='meetup_type')
    def meetup_type_label(self, obj):
        return obj.get_meetup_type_display()

    @admin.display(description='Community', ordering='communityid__communitytitle')
    def meetup_community(self, obj):
        return obj.communityid.communitytitle

    @admin.display(description='Creator', ordering='created_by__username')
    def meetup_creator(self, obj):
        return obj.created_by.username

    
    def changelist_view(self, request, extra_context=None):
        now = timezone.now()

        upcoming = meetup.objects.filter(
            Q(meeting_end_date__gte=now) |
            Q(meeting_end_date__isnull=True, meeting_date__gte=now)
        ).count()

        past = meetup.objects.filter(
            Q(meeting_end_date__lt=now) |
            Q(meeting_end_date__isnull=True, meeting_date__lt=now)
        ).count()

        extra_context = extra_context or {}
        extra_context.update({
            'total_meetups': meetup.objects.count(),
            'upcoming_meetups': upcoming,
            'past_meetups': past,
        })

        return super().changelist_view(request, extra_context=extra_context)
 
    
    def get_readonly_fields(self, request, obj=None):
        if obj and request.GET.get('view') == '1':
            return [field.name for field in self.model._meta.fields]
        return super().get_readonly_fields(request, obj)

    def change_view(self, request, object_id, form_url='', extra_context=None):
        if request.GET.get('view') == '1':
            extra_context = extra_context or {}
            extra_context['show_save'] = False
            extra_context['show_save_and_continue'] = False
            extra_context['show_save_and_add_another'] = False

        return super().change_view(
            request, object_id, form_url, extra_context=extra_context
        )


