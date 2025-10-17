from django.db import models


# --- Essential Core Models (Keep these as they are the targets) ---

class Clients(models.Model):
    # Added explicit ID field as Django requires one for all models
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

class LegalStatuses(models.Model):
    id = models.AutoField(primary_key=True)
    status_type = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'legal_statuses'

class JobBoards(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'job_boards'

class Technologies(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(unique=True, max_length=255)
    created_at = models.DateTimeField(blank=True, null=True)
    updated_at = models.DateTimeField(blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'technologies'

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

class Users(models.Model):
    id = models.AutoField(primary_key=True)
    email = models.CharField(unique=True, max_length=255)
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
    created_by = models.IntegerField(blank=True, null=True)
    user_type = models.CharField(blank=True, null=True, max_length=255)
    avatar_file_name = models.CharField(blank=True, null=True, max_length=255)
    avatar_content_type = models.CharField(blank=True, null=True, max_length=255)
    avatar_file_size = models.IntegerField(blank=True, null=True)
    avatar_updated_at = models.DateTimeField(blank=True, null=True)
    avatar = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'users'

# --- Models with Foreign Key Changes ---

class Attachments(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed attachable_id to ForeignKey (Assuming most link to Candidates)
    attachable = models.ForeignKey('Candidates', on_delete=models.SET_NULL, null=True, blank=True)
    attachable_type = models.CharField(blank=True, null=True, max_length=255)
    add_attach_paperclip = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    document_file_name = models.CharField(blank=True, null=True, max_length=255)
    document_content_type = models.CharField(blank=True, null=True, max_length=255)
    document_file_size = models.IntegerField(blank=True, null=True)
    document_updated_at = models.DateTimeField(blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'attachments'


class CandidateAudits(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed candidate_id to ForeignKey
    candidate = models.ForeignKey('Candidates', on_delete=models.CASCADE, null=True, blank=True)
    candidate_created_at = models.DateTimeField(blank=True, null=True)
    candidate_updated_at = models.DateTimeField(blank=True, null=True)
    # Changed user_id to ForeignKey
    user = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    candidate_status = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'candidate_audits'


class CandidateInterviewComments(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed user_id to ForeignKey
    user = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True)
    # Changed candidate_id to ForeignKey
    candidate = models.ForeignKey('Candidates', on_delete=models.CASCADE, null=True, blank=True)
    interview_feedback = models.TextField(blank=True, null=True)
    tech_recom = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'candidate_interview_comments'


class CandidateJobs(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed candidate_id to ForeignKey
    candidate = models.ForeignKey('Candidates', on_delete=models.CASCADE, null=True, blank=True)
    # Changed job_id to ForeignKey
    job = models.ForeignKey('Jobs', on_delete=models.CASCADE, null=True, blank=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'candidate_jobs'


class CandidateTechnologies(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed candidate_id to ForeignKey
    candidate = models.ForeignKey('Candidates', on_delete=models.CASCADE, null=True, blank=True)
    # Changed technology_id to ForeignKey
    technology = models.ForeignKey('Technologies', on_delete=models.CASCADE, null=True, blank=True)
    primary = models.BooleanField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    experience = models.DecimalField(max_digits=10, decimal_places=5, blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'candidate_technologies'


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
    
    # Changed legal_status_id to ForeignKey
    legal_status = models.ForeignKey('LegalStatuses', on_delete=models.SET_NULL, null=True, blank=True)
    
    tech_recom = models.CharField(blank=True, null=True, max_length=255)
    
    # Changed job_board_id to ForeignKey
    job_board = models.ForeignKey('JobBoards', on_delete=models.SET_NULL, null=True, blank=True)
    
    formated_document_file_name = models.CharField(blank=True, null=True, max_length=255)
    formated_document_content_type = models.CharField(blank=True, null=True, max_length=255)
    formated_document_file_size = models.IntegerField(blank=True, null=True)
    formated_document_updated_at = models.DateTimeField(blank=True, null=True)
    
    # Changed current_user_id to ForeignKey
    current_user = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='candidates_current_user')
    
    fb_url = models.CharField(blank=True, null=True, max_length=255)
    ln_url = models.CharField(blank=True, null=True, max_length=255)
    
    # Changed referral_id to ForeignKey
    referrer = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='candidates_referred')
    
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


class CandidatesRecruiterComments(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed user_id to ForeignKey
    user = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True)
    # Changed candidate_id to ForeignKey
    candidate = models.ForeignKey('Candidates', on_delete=models.CASCADE, null=True, blank=True)
    recruiter_comments = models.TextField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'candidates_recruiter_comments'


class FormatResumes(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed candidate_id to ForeignKey
    candidate = models.ForeignKey('Candidates', on_delete=models.CASCADE, null=True, blank=True)
    client_name = models.CharField(blank=True, null=True, max_length=255)
    # Changed requestor_user_id to ForeignKey
    requestor = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='resumes_requested')
    formatter_email = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    request_status = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'format_resumes'


class HelpAssets(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed help_id to ForeignKey
    help_ticket = models.ForeignKey('Helps', on_delete=models.CASCADE, null=True, blank=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'help_assets'


class Helps(models.Model):
    id = models.AutoField(primary_key=True)
    first_name = models.CharField(blank=True, null=True, max_length=255)
    last_name = models.CharField(blank=True, null=True, max_length=255)
    phone = models.CharField(blank=True, null=True, max_length=255)
    # Changed user_id to ForeignKey
    user = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='help_tickets')
    email = models.CharField(blank=True, null=True, max_length=255)
    topic = models.CharField(blank=True, null=True, max_length=255)
    issue_message = models.TextField(blank=True, null=True)
    help_attachments_file_name = models.CharField(blank=True, null=True, max_length=255)
    help_attachments_content_type = models.CharField(blank=True, null=True, max_length=255)
    help_attachments_file_size = models.IntegerField(blank=True, null=True)
    help_attachments_updated_at = models.DateTimeField(blank=True, null=True)
    help_attachment_file_name = models.CharField(blank=True, null=True, max_length=255)
    help_attachment_content_type = models.CharField(blank=True, null=True, max_length=255)
    help_attachment_file_size = models.IntegerField(blank=True, null=True)
    help_attachment_updated_at = models.DateTimeField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'helps'


class Interviews(models.Model):
    id = models.AutoField(primary_key=True)
    interview_date = models.DateField(blank=True, null=True)
    interview_time = models.TimeField(blank=True, null=True)
    # Changed job_id to ForeignKey
    job = models.ForeignKey('Jobs', on_delete=models.CASCADE, null=True, blank=True)
    # Changed candidate_id to ForeignKey
    candidate = models.ForeignKey('Candidates', on_delete=models.CASCADE, null=True, blank=True)
    # Changed user_id to ForeignKey (Interviewer)
    interviewer = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='interviews_conducted')
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    phone_no = models.CharField(blank=True, null=True, max_length=255)
    code = models.CharField(blank=True, null=True, max_length=255)
    # Changed current_user_id to ForeignKey (Scheduler)
    scheduled_by = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='interviews_scheduled')
    conference_user_id = models.IntegerField(blank=True, null=True) # Unclear relation, kept as IntegerField
    time_zone = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'interviews'


class JobAudits(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed job_id to ForeignKey
    job = models.ForeignKey('Jobs', on_delete=models.CASCADE, null=True, blank=True)
    job_created_at = models.DateTimeField(blank=True, null=True)
    job_updated_at = models.DateTimeField(blank=True, null=True)
    # Changed user_id to ForeignKey
    user = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    job_status = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'job_audits'


class Jobs(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed client_id to ForeignKey
    client = models.ForeignKey('Clients', on_delete=models.SET_NULL, null=True, blank=True)
    client_manager = models.CharField(blank=True, null=True, max_length=255)
    # Changed job_title_id to ForeignKey
    job_title = models.ForeignKey('JobTitles', on_delete=models.SET_NULL, null=True, blank=True)
    primary_technology = models.CharField(blank=True, null=True, max_length=255)
    no_of_years_experience = models.IntegerField(blank=True, null=True)
    no_of_months_experience = models.IntegerField(blank=True, null=True)
    no_of_openings = models.IntegerField()
    job_description = models.TextField(blank=True, null=True)
    # Changed account_manager_user_id to ForeignKey
    account_manager = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='jobs_managed')
    priority = models.CharField(blank=True, null=True, max_length=255)
    status = models.CharField(blank=True, null=True, max_length=255)
    # Changed job_board_id to ForeignKey
    job_board = models.ForeignKey('JobBoards', on_delete=models.SET_NULL, null=True, blank=True)
    job_token = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    # Changed user_id to ForeignKey (Creator)
    created_by = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='jobs_created')
    job_type = models.CharField(blank=True, null=True, max_length=255)
    # Changed duration_id to ForeignKey
    duration = models.ForeignKey('Durations', on_delete=models.SET_NULL, null=True, blank=True)
    location = models.CharField(blank=True, null=True, max_length=255)
    hourly_rate = models.DecimalField(max_digits=8, decimal_places=2, blank=True, null=True)
    annual_salary = models.DecimalField(max_digits=8, decimal_places=2, blank=True, null=True)
    # Changed recruiter_id to ForeignKey
    recruiter = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='jobs_recruiter')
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
    # Changed legal_status_id to ForeignKey
    legal_status = models.ForeignKey('LegalStatuses', on_delete=models.SET_NULL, null=True, blank=True, related_name='jobs_legal_status')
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


class JobsJobBoards(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed job_id to ForeignKey
    job = models.ForeignKey('Jobs', on_delete=models.CASCADE, null=True, blank=True)
    # Changed job_board_id to ForeignKey
    job_board = models.ForeignKey('JobBoards', on_delete=models.CASCADE, null=True, blank=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'jobs_job_boards'


class JobsTechnologies(models.Model):
    id = models.AutoField(primary_key=True)
    # Changed job_id to ForeignKey
    job = models.ForeignKey('Jobs', on_delete=models.CASCADE, null=True, blank=True)
    # Changed technology_id to ForeignKey
    technology = models.ForeignKey('Technologies', on_delete=models.CASCADE, null=True, blank=True)
    primary = models.BooleanField(blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'jobs_technologies'


class TrackInterviewers(models.Model):
    id = models.AutoField(primary_key=True)
    interview_date = models.DateField(blank=True, null=True)
    # Changed job_id to ForeignKey
    job = models.ForeignKey('Jobs', on_delete=models.CASCADE, null=True, blank=True)
    # Changed candidate_id to ForeignKey
    candidate = models.ForeignKey('Candidates', on_delete=models.CASCADE, null=True, blank=True)
    # Changed user_id to ForeignKey (Interviewer)
    interviewer = models.ForeignKey('Users', on_delete=models.SET_NULL, null=True, blank=True, related_name='tracked_interviews')
    phone_no = models.CharField(blank=True, null=True, max_length=255)
    code = models.CharField(blank=True, null=True, max_length=255)
    current_user_id = models.IntegerField(blank=True, null=True) # Unchanged due to lack of clarity on relation
    conference_user_id = models.IntegerField(blank=True, null=True) # Unchanged due to lack of clarity on relation
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    canceled = models.CharField(blank=True, null=True, max_length=255)
    interview_time = models.TimeField(blank=True, null=True)

    class Meta:
        managed = True
        db_table = 'track_interviewers'


class UserImports(models.Model):
    id = models.AutoField(primary_key=True)
    data_file_file_name = models.CharField(blank=True, null=True, max_length=255)
    data_file_content_type = models.CharField(blank=True, null=True, max_length=255)
    data_file_file_size = models.IntegerField(blank=True, null=True)
    data_file_updated_at = models.DateTimeField(blank=True, null=True)
    # Changed user_id to ForeignKey
    user = models.ForeignKey('Users', on_delete=models.CASCADE, null=True, blank=True)
    status = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'user_imports'


class UserSettings(models.Model):
    # Changed user_id to OneToOneField and Primary Key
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


# --- Models that were commented out/not modified ---

class ArInternalMetadata(models.Model):
    id = models.AutoField(primary_key=True)
    key = models.CharField(unique=True, max_length=255)
    value = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'ar_internal_metadata'

class Careers(models.Model):
    id = models.AutoField(primary_key=True)
    title = models.CharField(blank=True, null=True, max_length=255)
    description = models.CharField(blank=True, null=True, max_length=255)
    apply_btn = models.CharField(blank=True, null=True, max_length=255)
    apply_hover = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    image_file_name = models.CharField(blank=True, null=True, max_length=255)
    image_content_type = models.CharField(blank=True, null=True, max_length=255)
    image_file_size = models.IntegerField(blank=True, null=True)
    image_updated_at = models.DateTimeField(blank=True, null=True)
    style_file_file_name = models.CharField(blank=True, null=True, max_length=255)
    style_file_content_type = models.CharField(blank=True, null=True, max_length=255)
    style_file_file_size = models.IntegerField(blank=True, null=True)
    style_file_updated_at = models.DateTimeField(blank=True, null=True)
    subtitle = models.CharField(blank=True, null=True, max_length=255)
    apply_color = models.CharField(blank=True, null=True, max_length=255)
    font = models.CharField(blank=True, null=True, max_length=255)
    emails = models.CharField(blank=True, null=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'careers'

class Locations(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'locations'
        
class Reports(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(blank=True, null=True, max_length=255)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        managed = True
        db_table = 'reports'
        
class SchemaMigrations(models.Model):
    id = models.AutoField(primary_key=True)
    version = models.CharField(unique=True, max_length=255)

    class Meta:
        managed = True
        db_table = 'schema_migrations'