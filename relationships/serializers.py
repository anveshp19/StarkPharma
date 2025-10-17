# relationships/serializers.py

from rest_framework import serializers
from .models import Technologies, CandidateTechnologies, JobsTechnologies, CandidateJobs, JobsJobBoards


# --- Lookup Serializers ---

class TechnologySerializer(serializers.ModelSerializer):
    class Meta:
        model = Technologies
        fields = ['id', 'name']


# --- Junction Serializers (For Nested Reading) ---

class CandidateTechnologySerializer(serializers.ModelSerializer):
    # Used when viewing a Candidate's skills (nested inside CandidateSerializer)
    technology_name = serializers.CharField(source='technology.name', read_only=True)
    
    class Meta:
        model = CandidateTechnologies
        fields = ['technology_name', 'technology', 'primary', 'experience']
        read_only_fields = ['technology_name']


class JobsTechnologySerializer(serializers.ModelSerializer):
    # Used when viewing a Job's required skills (nested inside JobSerializer)
    technology_name = serializers.CharField(source='technology.name', read_only=True)

    class Meta:
        model = JobsTechnologies
        fields = ['technology_name', 'technology', 'primary']
        read_only_fields = ['technology_name']


# --- Action Serializers (For Creating/Deleting Links) ---

class CandidateJobLinkSerializer(serializers.ModelSerializer):
    # Used to quickly link a candidate to a job via IDs
    class Meta:
        model = CandidateJobs
        # Allows frontend to pass in candidate_id and job_id
        fields = ['candidate', 'job']