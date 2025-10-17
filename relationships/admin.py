from django.contrib import admin
from .models import Technologies, CandidateTechnologies, CandidateJobs

@admin.register(Technologies)
class TechnologiesAdmin(admin.ModelAdmin):
    list_display = ('name', 'created_at')
    search_fields = ('name',)

@admin.register(CandidateTechnologies)
class CandidateTechnologiesAdmin(admin.ModelAdmin):
    list_display = ('candidate', 'technology', 'primary', 'experience')
    list_filter = ('primary', 'technology')
    # Displays the candidate's email/name instead of the raw ID
    autocomplete_fields = ['candidate', 'technology'] 

@admin.register(CandidateJobs)
class CandidateJobsAdmin(admin.ModelAdmin):
    list_display = ('candidate', 'job', 'created_at')
    list_filter = ('job',)
    autocomplete_fields = ['candidate', 'job']