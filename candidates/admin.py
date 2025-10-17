from django.contrib import admin
from .models import Candidates, LegalStatuses

@admin.register(Candidates)
class CandidateAdmin(admin.ModelAdmin):
    list_display = ('email', 'first_name', 'last_name', 'candidate_statu', 'visa_status', 'primary_skill', 'recruiter')
    search_fields = ('email', 'first_name', 'last_name', 'primary_skill')
    list_filter = ('candidate_statu', 'visa_status', 'legal_status')
    
    # Define a method to display the recruiter's name
    def recruiter(self, obj):
        # Assumes current_user ForeignKey is set up correctly in models.py
        return obj.current_user.email if obj.current_user else None
    
    # Inlines can be added here once relationship models are defined (e.g., CandidateTechnologies)

@admin.register(LegalStatuses)
class LegalStatusesAdmin(admin.ModelAdmin):
    list_display = ('status_type', 'created_at')
    search_fields = ('status_type',)