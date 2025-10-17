# utilities/serializers.py

from rest_framework import serializers
from .models import JobAudits, CandidateAudits, Helps, Reports, Locations

class UserFieldSerializer(serializers.Serializer):
    # Quick utility serializer for displaying basic user info inside a log
    email = serializers.CharField(source='email')
    full_name = serializers.SerializerMethodField()

    def get_full_name(self, obj):
        return f"{obj.first_name} {obj.last_name}"


class JobAuditSerializer(serializers.ModelSerializer):
    # Display the user who made the change
    user_info = UserFieldSerializer(source='user', read_only=True)
    
    class Meta:
        model = JobAudits
        fields = [
            'id', 'job', 'job_status', 'user_info', 'created_at'
        ]
        read_only_fields = '__all__'


class CandidateAuditSerializer(serializers.ModelSerializer):
    user_info = UserFieldSerializer(source='user', read_only=True)
    
    class Meta:
        model = CandidateAudits
        fields = [
            'id', 'candidate', 'candidate_status', 'user_info', 'created_at'
        ]
        read_only_fields = '__all__'


class HelpSerializer(serializers.ModelSerializer):
    class Meta:
        model = Helps
        fields = '__all__'
        read_only_fields = ['created_at', 'updated_at']