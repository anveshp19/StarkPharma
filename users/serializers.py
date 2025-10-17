# users/serializers.py

from rest_framework import serializers
from .models import Users, UserSettings

class UserSettingsSerializer(serializers.ModelSerializer):
    """
    Serializer for the UserSettings (Profile) model. Used for nested display.
    """
    class Meta:
        model = UserSettings
        # We only list fields necessary for the user's public profile
        fields = [
            'first_name', 'last_name', 'phone_number', 'city', 'state', 'country',
            'organization_name', 'description', 'profile_pic_file_name', 'ln_url',
        ]

class UserSerializer(serializers.ModelSerializer):
    # Nest the UserSettings profile data directly into the User response
    # 'user_settings' is the default reverse name for the OneToOneField
    profile = UserSettingsSerializer(source='usersettings', read_only=True) 
    
    class Meta:
        model = Users
        # CRITICAL: Do NOT include 'encrypted_password' or sensitive tokens
        fields = [
            'id', 'email', 'role', 'user_status', 'first_name', 'last_name', 
            'phone', 'profile', 'created_at'
        ]
        # These fields cannot be changed by the frontend via POST/PUT/PATCH
        read_only_fields = ['id', 'email', 'created_at', 'role']