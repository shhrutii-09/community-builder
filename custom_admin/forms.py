
from django import forms
from django.contrib.auth import get_user_model
from django.contrib.auth.password_validation import validate_password
from django.core.exceptions import ValidationError
from django.db import transaction

from .models import AdminRole, AdminPermission, CustomAdminAccount

class AdminRoleForm(forms.ModelForm):

    permissions = forms.ModelMultipleChoiceField(
        queryset=AdminPermission.objects.none(),
        widget=forms.CheckboxSelectMultiple,
        required=False,
        label="Assign Permissions"
    )

    class Meta:
        model = AdminRole
        fields = ['name', 'description', 'permissions']

        widgets = {
            'name': forms.TextInput(attrs={
                'class': 'form-control',
                'placeholder': 'Enter role name'
            }),
            'description': forms.Textarea(attrs={
                'class': 'form-control',
                'rows': 3,
                'placeholder': 'Describe what this role does'
            }),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        self.fields['permissions'].queryset = (
            AdminPermission.objects.order_by('module', 'name')
        )

    def clean_name(self):
        name = self.cleaned_data['name'].strip()

        existing_roles = AdminRole.objects.filter(
            name__iexact=name
        )

        if self.instance.pk:
            existing_roles = existing_roles.exclude(
                pk=self.instance.pk
            )

        if existing_roles.exists():
            raise forms.ValidationError(
                "A role with this name already exists."
            )

        return name
    

User = get_user_model()


class CustomAdminCreationForm(forms.Form):
    username = forms.CharField(
        max_length=150,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Enter username'
        })
    )

    email = forms.EmailField(
        required=True,
        widget=forms.EmailInput(attrs={
            'class': 'form-control',
            'placeholder': 'Enter email address'
        })
    )

    password = forms.CharField(
        widget=forms.PasswordInput(attrs={
            'class': 'form-control',
            'placeholder': 'Enter password'
        })
    )

    confirm_password = forms.CharField(
        widget=forms.PasswordInput(attrs={
            'class': 'form-control',
            'placeholder': 'Confirm password'
        })
    )

    roles = forms.ModelMultipleChoiceField(
        queryset=AdminRole.objects.none(),
        widget=forms.CheckboxSelectMultiple,
        required=False,
        label="Assign Roles"
    )

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['roles'].queryset = AdminRole.objects.order_by('name')

    def clean_username(self):
        username = self.cleaned_data['username'].strip()

        if User.objects.filter(username__iexact=username).exists():
            raise forms.ValidationError(
                "A user with this username already exists."
            )

        return username

    def clean(self):
        cleaned_data = super().clean()

        password = cleaned_data.get('password')
        confirm_password = cleaned_data.get('confirm_password')

        if password and confirm_password and password != confirm_password:
            self.add_error(
                'confirm_password',
                "Passwords do not match."
            )

        if password:
            validation_user = User(
                username=cleaned_data.get('username', ''),
                email=cleaned_data.get('email', '')
            )

            try:
                validate_password(password, user=validation_user)
            except ValidationError as error:
                self.add_error('password', error)

        return cleaned_data

    @transaction.atomic
    def save(self, created_by):
        account = User(
            username=self.cleaned_data['username'],
            email=self.cleaned_data['email'],
            is_active=True,
            is_staff=False,
            is_superuser=False,
        )

        account.set_password(self.cleaned_data['password'])
        account.save()

        admin_account = CustomAdminAccount.objects.create(
            account=account,
            is_super_admin=False,
            is_active=True,
            created_by=created_by,
        )

        admin_account.roles.set(self.cleaned_data['roles'])

        return admin_account



class CustomAdminEditForm(forms.Form):

    roles = forms.ModelMultipleChoiceField(
        queryset=AdminRole.objects.none(),
        widget=forms.CheckboxSelectMultiple,
        required=False,
        label="Assigned Roles"
    )

    individual_permissions = forms.ModelMultipleChoiceField(
        queryset=AdminPermission.objects.none(),
        widget=forms.CheckboxSelectMultiple,
        required=False,
        label="Additional Permissions"
    )

    denied_permissions = forms.ModelMultipleChoiceField(
        queryset=AdminPermission.objects.none(),
        widget=forms.CheckboxSelectMultiple,
        required=False,
        label="Denied Permissions"
    )

    def __init__(self, *args, **kwargs):
        self.admin_account = kwargs.pop('admin_account')
        super().__init__(*args, **kwargs)

        permissions = AdminPermission.objects.order_by(
            'module', 'name'
        )

        self.fields['roles'].queryset = AdminRole.objects.order_by('name')
        self.fields['individual_permissions'].queryset = permissions
        self.fields['denied_permissions'].queryset = permissions

        if not self.is_bound:
            self.initial['roles'] = self.admin_account.roles.all()
            self.initial['individual_permissions'] = (
                self.admin_account.individual_permissions.all()
            )
            self.initial['denied_permissions'] = (
                self.admin_account.denied_permissions.all()
            )

    @transaction.atomic
    def save(self):
        self.admin_account.roles.set(self.cleaned_data['roles'])
        self.admin_account.individual_permissions.set(
            self.cleaned_data['individual_permissions']
        )
        self.admin_account.denied_permissions.set(
            self.cleaned_data['denied_permissions']
        )

        return self.admin_account
