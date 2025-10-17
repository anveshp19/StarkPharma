# candidates/serializers.py

from rest_framework import serializers
from .models import Candidates, LegalStatuses
from relationships.models import CandidateTechnologies # Assuming M2M table is here


# Serializer for the junction table CandidateTechnologies
class CandidateTechnologySerializer(serializers.ModelSerializer):
    # Assuming the Technology model is simple and you just want the name
    technology_name = serializers.CharField(source='technology.name', read_only=True)

    class Meta:
        model = CandidateTechnologies
        fields = ['technology_name', 'primary', 'experience']


class CandidateSerializer(serializers.ModelSerializer):
    # Display the legal status name instead of the ID
    legal_status_type = serializers.CharField(source='legal_status.status_type', read_only=True)
    
    # Display M2M relationships (CandidateTechnologies) as a list of nested objects
    # 'candidatetechnologies_set' is the default reverse manager name.
    skills = CandidateTechnologySerializer(source='candidatetechnologies_set', many=True, read_only=True)

    class Meta:
        model = Candidates
        fields = [
            'id', 'first_name', 'last_name', 'email', 'phone', 
            'candidate_statu', 'visa_status', 'city', 'country', 
            'hourly_rate', 'annual_salary', 'recruiter_comments',
            'legal_status_type', 
            'current_user', # Recruiter ID
            'referrer', # Referrer User ID
            'skills', # Nested technology data
            'created_at', 'updated_at'
        ]
        read_only_fields = ['created_at', 'updated_at', 'legal_status_type', 'skills']