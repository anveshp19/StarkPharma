# relationships/models.py

from django.db import models
from django.conf import settings 

# Define cross-app references for all linked models
CANDIDATE_MODEL = 'candidates.Candidates'
JOB_MODEL = 'jobs.Jobs'
# Since Technologies is small and used heavily here, we'll keep it here 
# for simpler imports within this app, even though it serves multiple apps.

class Technologies(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(unique=True, max_length=255)
    created_at = models.DateTimeField(blank=True, null=True)
    updated_at = models.DateTimeField(blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'technologies'

# --- JUNCTION TABLES (M2M) ---

class CandidateTechnologies(models.Model):
    # Links a Candidate to a Technology with specific metadata (experience, primary)
    id = models.AutoField(primary_key=True)
    candidate = models.ForeignKey(CANDIDATE_MODEL, on_delete=models.CASCADE)
    technology = models.ForeignKey('Technologies', on_delete=models.CASCADE)
    primary = models.BooleanField(blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    # The original table likely had these fields; ensuring they are kept:
    experience = models.DecimalField(max_digits=10, decimal_places=5, blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'candidate_technologies'
        # Ensures a candidate can only be linked to a technology once
        unique_together = (('candidate', 'technology'),)


class CandidateJobs(models.Model):
    # Links a Candidate to a Job (e.g., the candidate is currently applying for this job)
    id = models.AutoField(primary_key=True)
    candidate = models.ForeignKey(CANDIDATE_MODEL, on_delete=models.CASCADE)
    job = models.ForeignKey(JOB_MODEL, on_delete=models.CASCADE)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        managed = True
        db_table = 'candidate_jobs'
        unique_together = (('candidate', 'job'),)


class JobsTechnologies(models.Model):
    # Links a Job to a Technology (required skills for the job)
    id = models.AutoField(primary_key=True)
    job = models.ForeignKey(JOB_MODEL, on_delete=models.CASCADE)
    technology = models.ForeignKey('Technologies', on_delete=models.CASCADE)
    primary = models.BooleanField(blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'jobs_technologies'
        unique_together = (('job', 'technology'),)


class JobsJobBoards(models.Model):
    # Links a Job to a JobBoard (where the job is posted)
    id = models.AutoField(primary_key=True)
    job = models.ForeignKey(JOB_MODEL, on_delete=models.CASCADE)
    # NOTE: JobBoards is in the 'jobs' app, referencing directly by string is safest.
    job_board = models.ForeignKey('jobs.JobBoards', on_delete=models.CASCADE)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        managed = True
        db_table = 'jobs_job_boards'
        unique_together = (('job', 'job_board'),)