from django.contrib import admin
from .models import Jobs, Clients, JobTitles, JobBoards, Durations

@admin.register(Jobs)
class JobsAdmin(admin.ModelAdmin):
    list_display = ('job_title', 'client', 'status', 'recruiter', 'no_of_openings', 'priority', 'created_at')
    search_fields = ('job_title__name', 'client__company_name', 'job_description')
    list_filter = ('status', 'priority', 'job_type', 'job_board')
    ordering = ('-created_at',)

@admin.register(Clients)
class ClientsAdmin(admin.ModelAdmin):
    list_display = ('company_name', 'client_email', 'acronym', 'city', 'state')
    search_fields = ('company_name', 'client_name', 'client_email')

@admin.register(JobTitles)
class JobTitlesAdmin(admin.ModelAdmin):
    list_display = ('name',)

@admin.register(JobBoards)
class JobBoardsAdmin(admin.ModelAdmin):
    list_display = ('name',)

@admin.register(Durations)
class DurationsAdmin(admin.ModelAdmin):
    list_display = ('name', 'period_type', 'from_period', 'to_period')