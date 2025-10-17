# candidates/models.py

from django.db import models
from django.conf import settings 

# Ensure you use the correct AUTH_USER_MODEL reference
AUTH_USER_MODEL = getattr(settings, 'AUTH_USER_MODEL', 'users.Users') 


class LegalStatuses(models.Model):
    # This model is essential for the Candidates model, so it lives here.
    id = models.AutoField(primary_key=True)
    status_type = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'legal_statuses'


class Candidates(models.Model):
    id = models.AutoField(primary_key=True)
    first_name = models.CharField(blank=True, null=True, max_length=255)
    last_name = models.CharField(blank=True, null=True, max_length=255)
    email = models.CharField(blank=True, null=True, max_length=255)
    phone = models.CharField(blank=True, null=True, max_length=255)
    primary_skill = models.CharField(blank=True, null=True, max_length=255)
    additional_skill = models.CharField(blank=True, null=True, max_length=255)
    candidate_statu = models.CharField(blank=True, null=True, max_length=255)
    visa_status = models.CharField(blank=True, null=True, max_length=255)
    city = models.CharField(blank=True, null=True, max_length=255)
    state = models.CharField(blank=True, null=True, max_length=255)
    country = models.CharField(blank=True, null=True, max_length=255)
    hourly_rate = models.CharField(blank=True, null=True, max_length=255)
    annual_salary = models.CharField(blank=True, null=True, max_length=255)
    recruiter_comments = models.TextField(blank=True, null=True)
    willing_to_relocate = models.BooleanField(blank=True, null=True)
    available_for_in_person_interview = models.BooleanField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    document_file_name = models.CharField(blank=True, null=True, max_length=255)
    document_content_type = models.CharField(blank=True, null=True, max_length=255)
    document_file_size = models.IntegerField(blank=True, null=True)
    document_updated_at = models.DateTimeField(blank=True, null=True)
    technical_interview_feedback = models.TextField(blank=True, null=True)
    experience_in_years = models.IntegerField(blank=True, null=True)
    experience_in_months = models.IntegerField(blank=True, null=True)
    tax_status = models.CharField(blank=True, null=True, max_length=255)
    candidate_token = models.CharField(blank=True, null=True, max_length=255)
    
    # ForeignKey to LegalStatuses (in this app)
    legal_status = models.ForeignKey('LegalStatuses', on_delete=models.SET_NULL, null=True, blank=True)
    
    tech_recom = models.CharField(blank=True, null=True, max_length=255)
    
    # ForeignKey to JobBoards (in the 'jobs' app)
    job_board = models.ForeignKey('jobs.JobBoards', on_delete=models.SET_NULL, null=True, blank=True)
    
    formated_document_file_name = models.CharField(blank=True, null=True, max_length=255)
    formated_document_content_type = models.CharField(blank=True, null=True, max_length=255)
    formated_document_file_size = models.IntegerField(blank=True, null=True)
    formated_document_updated_at = models.DateTimeField(blank=True, null=True)
    
    # ForeignKey to Users (in the 'users' app)
    current_user = models.ForeignKey(AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True, related_name='candidates_current_user')
    
    fb_url = models.CharField(blank=True, null=True, max_length=255)
    ln_url = models.CharField(blank=True, null=True, max_length=255)
    
    # ForeignKey to Users (referrer in the 'users' app)
    referrer = models.ForeignKey(AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True, related_name='candidates_referred')
    
    referral = models.CharField(blank=True, null=True, max_length=255)
    emp_referral = models.CharField(blank=True, null=True, max_length=255)
    other_referral = models.CharField(blank=True, null=True, max_length=255)
    h1_company = models.CharField(blank=True, null=True, max_length=255)
    h1_contact = models.CharField(blank=True, null=True, max_length=255)
    h1_phone = models.CharField(blank=True, null=True, max_length=255)
    h1_email = models.CharField(blank=True, null=True, max_length=255)
    address_line = models.CharField(blank=True, null=True, max_length=255)
    title = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'candidates'