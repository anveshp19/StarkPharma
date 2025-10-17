# jobs/models.py

from django.db import models
from django.conf import settings 

# Define cross-app references
AUTH_USER_MODEL = getattr(settings, 'AUTH_USER_MODEL', 'users.Users')
LEGAL_STATUSES_MODEL = 'candidates.LegalStatuses'


class Clients(models.Model):
    id = models.AutoField(primary_key=True)
    client_name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    acronym = models.CharField(max_length=3, blank=True, null=True)
    client_last_name = models.CharField(blank=True, null=True, max_length=255)
    client_email = models.CharField(blank=True, null=True, max_length=255)
    company_name = models.CharField(blank=True, null=True, max_length=255)
    city = models.CharField(blank=True, null=True, max_length=255)
    state = models.CharField(blank=True, null=True, max_length=255)
    phone_cell = models.CharField(blank=True, null=True, max_length=255)
    phone_work = models.CharField(blank=True, null=True, max_length=255)
    notes = models.CharField(blank=True, null=True, max_length=255)
    country = models.CharField(blank=True, null=True, max_length=255)
    logo_file_name = models.CharField(blank=True, null=True, max_length=255)
    logo_content_type = models.CharField(blank=True, null=True, max_length=255)
    logo_file_size = models.IntegerField(blank=True, null=True)
    logo_updated_at = models.DateTimeField(blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'clients'


class JobTitles(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'job_titles'


class Durations(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    from_period = models.CharField(blank=True, null=True, max_length=255)
    to_period = models.CharField(blank=True, null=True, max_length=255)
    period_type = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'durations'


class JobBoards(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'job_boards'


class Jobs(models.Model):
    id = models.AutoField(primary_key=True)
    # Foreign Key changes using cross-app references where necessary
    client = models.ForeignKey('Clients', on_delete=models.SET_NULL, null=True, blank=True)
    client_manager = models.CharField(blank=True, null=True, max_length=255)
    job_title = models.ForeignKey('JobTitles', on_delete=models.SET_NULL, null=True, blank=True)
    primary_technology = models.CharField(blank=True, null=True, max_length=255)
    no_of_years_experience = models.IntegerField(blank=True, null=True)
    no_of_months_experience = models.IntegerField(blank=True, null=True)
    no_of_openings = models.IntegerField()
    job_description = models.TextField(blank=True, null=True)
    
    account_manager = models.ForeignKey(AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True, related_name='jobs_managed')
    priority = models.CharField(blank=True, null=True, max_length=255)
    status = models.CharField(blank=True, null=True, max_length=255)
    job_board = models.ForeignKey('JobBoards', on_delete=models.SET_NULL, null=True, blank=True)
    job_token = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    created_by = models.ForeignKey(AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True, related_name='jobs_created')
    job_type = models.CharField(blank=True, null=True, max_length=255)
    duration = models.ForeignKey('Durations', on_delete=models.SET_NULL, null=True, blank=True)
    location = models.CharField(blank=True, null=True, max_length=255)
    hourly_rate = models.DecimalField(max_digits=8, decimal_places=2, blank=True, null=True)
    annual_salary = models.DecimalField(max_digits=8, decimal_places=2, blank=True, null=True)
    recruiter = models.ForeignKey(AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True, related_name='jobs_recruiter')
    publish_flag = models.BooleanField(blank=True, null=True)
    number_of_vaccancy = models.IntegerField(blank=True, null=True)
    country = models.CharField(blank=True, null=True, max_length=255)
    state = models.CharField(blank=True, null=True, max_length=255)
    city = models.CharField(blank=True, null=True, max_length=255)
    first_name = models.CharField(blank=True, null=True, max_length=255)
    last_name = models.CharField(blank=True, null=True, max_length=255)
    email = models.CharField(blank=True, null=True, max_length=255)
    phone = models.CharField(blank=True, null=True, max_length=255)
    title = models.CharField(blank=True, null=True, max_length=255)
    address_line = models.CharField(blank=True, null=True, max_length=255)
    referral = models.CharField(blank=True, null=True, max_length=255)
    other_referral = models.CharField(blank=True, null=True, max_length=255)
    emp_referral = models.CharField(blank=True, null=True, max_length=255)
    legal_status = models.ForeignKey(LEGAL_STATUSES_MODEL, on_delete=models.SET_NULL, null=True, blank=True, related_name='jobs_legal_status')
    tax_status = models.CharField(blank=True, null=True, max_length=255)
    h1_company = models.CharField(blank=True, null=True, max_length=255)
    h1_contact = models.CharField(blank=True, null=True, max_length=255)
    h1_phone = models.CharField(blank=True, null=True, max_length=255)
    h1_email = models.CharField(blank=True, null=True, max_length=255)
    experience_in_years = models.IntegerField(blank=True, null=True)
    experience_in_months = models.IntegerField(blank=True, null=True)
    document = models.CharField(blank=True, null=True, max_length=255)
    fb_url = models.CharField(blank=True, null=True, max_length=255)
    linkedin_url = models.CharField(blank=True, null=True, max_length=255)
    candidate_status = models.CharField(blank=True, null=True, max_length=255)
    tech_recom = models.CharField(blank=True, null=True, max_length=255)
    willing_to_relocate = models.BooleanField(blank=True, null=True)
    available_for_in_person_interview = models.BooleanField(blank=True, null=True)
    recruiter_comments = models.TextField(blank=True, null=True)
    technical_interview_feedback = models.TextField(blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'jobs'