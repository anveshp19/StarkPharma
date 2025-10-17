# users/models.py

from django.db import models

# Note: The ID field is already explicitly defined as the primary key.

class Users(models.Model):
    id = models.AutoField(primary_key=True)
    email = models.CharField(unique=True, max_length=255)
    # CRITICAL: This is the RoR password hash (Devise). It should NOT be used for direct Django auth.
    encrypted_password = models.CharField(max_length=255) 
    
    reset_password_token = models.CharField(unique=True, blank=True, null=True, max_length=255)
    reset_password_sent_at = models.DateTimeField(blank=True, null=True)
    remember_created_at = models.DateTimeField(blank=True, null=True)
    sign_in_count = models.IntegerField()
    current_sign_in_at = models.DateTimeField(blank=True, null=True)
    last_sign_in_at = models.DateTimeField(blank=True, null=True)
    current_sign_in_ip = models.GenericIPAddressField(blank=True, null=True)
    last_sign_in_ip = models.GenericIPAddressField(blank=True, null=True)
    created_at = models.DateTimeField(blank=True, null=True)
    updated_at = models.DateTimeField(blank=True, null=True)
    role = models.CharField(blank=True, null=True, max_length=255)
    confirmation_token = models.CharField(unique=True, blank=True, null=True, max_length=255)
    confirmed_at = models.DateTimeField(blank=True, null=True)
    confirmation_sent_at = models.DateTimeField(blank=True, null=True)
    unconfirmed_email = models.DateTimeField(blank=True, null=True)
    failed_attempts = models.IntegerField()
    unlock_token = models.CharField(unique=True, blank=True, null=True, max_length=255)
    locked_at = models.DateTimeField(blank=True, null=True)
    first_name = models.CharField(blank=True, null=True, max_length=255)
    last_name = models.CharField(blank=True, null=True, max_length=255)
    phone = models.CharField(blank=True, null=True, max_length=255)
    dial_in = models.CharField(blank=True, null=True, max_length=255)
    access_code = models.CharField(blank=True, null=True, max_length=255)
    user_status = models.CharField(blank=True, null=True, max_length=255)
    created_by = models.IntegerField(blank=True, null=True) # Assuming this links to another User ID
    user_type = models.CharField(blank=True, null=True, max_length=255)
    avatar_file_name = models.CharField(blank=True, null=True, max_length=255)
    avatar_content_type = models.CharField(blank=True, null=True, max_length=255)
    avatar_file_size = models.IntegerField(blank=True, null=True)
    avatar_updated_at = models.DateTimeField(blank=True, null=True)
    avatar = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'users'

class UserSettings(models.Model):
    # OneToOneField means a User has exactly one UserSettings entry, and vice-versa.
    # We set it as the primary key here, linking directly to the Users model in this app.
    user = models.OneToOneField('Users', on_delete=models.CASCADE, primary_key=True) 
    first_name = models.CharField(blank=True, null=True, max_length=255)
    last_name = models.CharField(blank=True, null=True, max_length=255)
    middle_name = models.CharField(blank=True, null=True, max_length=255)
    email = models.CharField(blank=True, null=True, max_length=255)
    phone_number = models.CharField(blank=True, null=True, max_length=255)
    address_1 = models.CharField(blank=True, null=True, max_length=255)
    address_2 = models.CharField(blank=True, null=True, max_length=255)
    city = models.CharField(blank=True, null=True, max_length=255)
    state = models.CharField(blank=True, null=True, max_length=255)
    country = models.CharField(blank=True, null=True, max_length=255)
    zip_code = models.CharField(blank=True, null=True, max_length=255)
    description = models.TextField(blank=True, null=True)
    organization_size = models.CharField(blank=True, null=True, max_length=255)
    organization_type = models.CharField(blank=True, null=True, max_length=255)
    candidate_type = models.CharField(blank=True, null=True, max_length=255)
    cover_pic_file_name = models.CharField(blank=True, null=True, max_length=255)
    cover_pic_content_type = models.CharField(blank=True, null=True, max_length=255)
    cover_pic_file_size = models.IntegerField(blank=True, null=True)
    cover_pic_updated_at = models.DateTimeField(blank=True, null=True)
    profile_pic_file_name = models.CharField(blank=True, null=True, max_length=255)
    profile_pic_content_type = models.CharField(blank=True, null=True, max_length=255)
    profile_pic_file_size = models.IntegerField(blank=True, null=True)
    profile_pic_updated_at = models.DateTimeField(blank=True, null=True)
    user_type = models.CharField(blank=True, null=True, max_length=255)
    ln_url = models.CharField(blank=True, null=True, max_length=255)
    fb_url = models.CharField(blank=True, null=True, max_length=255)
    google_url = models.CharField(blank=True, null=True, max_length=255)
    github_url = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    organization_name = models.CharField(blank=True, null=True, max_length=255)
    company_size = models.CharField(blank=True, null=True, max_length=255)
    company_type = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'user_settings'