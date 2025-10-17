# users/admin.py

from django.contrib import admin # FIX: Ensure 'admin' module is imported
from .models import Users, UserSettings

# --- Users Model Admin ---

@admin.register(Users)
class UsersAdmin(admin.ModelAdmin):
    # FIX: Only include fields that exist in your Users model
    list_display = ('email', 'first_name', 'last_name', 'role', 'user_status', 'created_at')
    search_fields = ('email', 'first_name', 'last_name')
    list_filter = ('role', 'user_status')
    
    # Use fieldsets to organize the RoR imported fields
    fieldsets = (
        (None, {'fields': ('email', 'first_name', 'last_name', 'role', 'user_status')}),
        
        # Authentication Info - Only include fields that exist in your Users model
        ('Authentication Info', {
            'fields': (
                'encrypted_password', 
                'sign_in_count', 
                'current_sign_in_at', 
                'last_sign_in_at',
            )
        }),
        
        # Status Flags - Use RoR-equivalent fields
        ('Account Status', {
            # Removed fields like 'is_active', 'is_staff', 'is_superuser'
            'fields': ('locked_at', 'failed_attempts', 'unlock_token', 'confirmation_token')
        }),
    )

# --- UserSettings Model Admin ---

@admin.register(UserSettings)
class UserSettingsAdmin(admin.ModelAdmin):
    list_display = ('user', 'phone_number', 'organization_name', 'city')
    search_fields = ('user__email', 'organization_name')