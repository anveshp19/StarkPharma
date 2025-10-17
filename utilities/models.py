# utilities/models.py

from django.db import models
from django.conf import settings 

# Define cross-app references
AUTH_USER_MODEL = getattr(settings, 'AUTH_USER_MODEL', 'users.Users')
JOB_MODEL = 'jobs.Jobs'
CANDIDATE_MODEL = 'candidates.Candidates'

# --- System Metadata (Rarely touched, kept simple) ---

class ArInternalMetadata(models.Model):
    id = models.AutoField(primary_key=True)
    key = models.CharField(unique=True, max_length=255)
    value = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'ar_internal_metadata'

class SchemaMigrations(models.Model):
    id = models.AutoField(primary_key=True)
    version = models.CharField(unique=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'schema_migrations'

class Reports(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'reports'

class Locations(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'locations'


# --- Audit & Log Models ---

class JobAudits(models.Model):
    id = models.AutoField(primary_key=True)
    job = models.ForeignKey(JOB_MODEL, on_delete=models.CASCADE, null=True, blank=True)
    job_created_at = models.DateTimeField(blank=True, null=True)
    job_updated_at = models.DateTimeField(blank=True, null=True)
    user = models.ForeignKey(AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    job_status = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'job_audits'
        ordering = ['-created_at']

class CandidateAudits(models.Model):
    id = models.AutoField(primary_key=True)
    candidate = models.ForeignKey(CANDIDATE_MODEL, on_delete=models.CASCADE, null=True, blank=True)
    candidate_created_at = models.DateTimeField(blank=True, null=True)
    candidate_updated_at = models.DateTimeField(blank=True, null=True)
    user = models.ForeignKey(AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    candidate_status = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'candidate_audits'
        ordering = ['-created_at']

class Helps(models.Model):
    id = models.AutoField(primary_key=True)
    first_name = models.CharField(blank=True, null=True, max_length=255)
    last_name = models.CharField(blank=True, null=True, max_length=255)
    phone = models.CharField(blank=True, null=True, max_length=255)
    user = models.ForeignKey(AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True, related_name='help_tickets')
    email = models.CharField(blank=True, null=True, max_length=255)
    topic = models.CharField(blank=True, null=True, max_length=255)
    issue_message = models.TextField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'helps'

# Includes Interviews, TrackInterviewers, FormatResumes, etc.
# These will need their FKs updated similarly to the Audits models.