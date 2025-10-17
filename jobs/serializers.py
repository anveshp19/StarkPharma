# jobs/serializers.py

from rest_framework import serializers
from .models import Jobs, Clients, JobTitles, JobBoards, Durations
from users.serializers import UserSerializer # For nested user/recruiter data

# --- Lookup Serializers ---

class ClientSerializer(serializers.ModelSerializer):
    class Meta:
        model = Clients
        fields = ['id', 'company_name', 'client_email', 'acronym', 'city', 'state']

class JobTitleSerializer(serializers.ModelSerializer):
    class Meta:
        model = JobTitles
        fields = ['id', 'name']

class DurationSerializer(serializers.ModelSerializer):
    class Meta:
        model = Durations
        fields = ['id', 'name', 'from_period', 'to_period', 'period_type']

# --- Main Job Serializer ---

class JobSerializer(serializers.ModelSerializer):
    # Nested Serializer for Client details
    client = ClientSerializer(read_only=True) 
    
    # Nested Serializer for Recruiter (or simply show name if UserSerializer is not available)
    recruiter_name = serializers.CharField(source='recruiter.first_name', read_only=True)
    
    # Simple String fields from related objects
    job_title_name = serializers.CharField(source='job_title.name', read_only=True)
    duration_type = serializers.CharField(source='duration.name', read_only=True)

    class Meta:
        model = Jobs
        fields = [
            'id', 'job_title_name', 'client', 'recruiter_name', 'status', 
            'no_of_openings', 'job_description', 'location', 
            'hourly_rate', 'annual_salary', 'created_at', 'updated_at'
        ]
        read_only_fields = [
            'created_at', 'updated_at', 'client', 'job_title_name', 'duration_type', 
            'recruiter_name'
        ]