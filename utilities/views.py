# utilities/views.py

from rest_framework import viewsets
from rest_framework.permissions import IsAdminUser, IsAuthenticated
from .models import JobAudits, CandidateAudits, Helps, Reports, Locations
from .serializers import JobAuditSerializer, CandidateAuditSerializer, HelpSerializer
from django.shortcuts import get_object_or_404

class JobAuditViewSet(viewsets.ReadOnlyModelViewSet):
    """Provides read-only access to Job status change logs."""
    queryset = JobAudits.objects.all().select_related('job', 'user')
    serializer_class = JobAuditSerializer
    # Only Admin users should see system logs
    permission_classes = [IsAdminUser] 
    
    # Custom filter to view audits for a specific job ID
    def get_queryset(self):
        job_id = self.request.query_params.get('job_id')
        if job_id:
            return self.queryset.filter(job_id=job_id)
        return self.queryset

class CandidateAuditViewSet(viewsets.ReadOnlyModelViewSet):
    """Provides read-only access to Candidate status change logs."""
    queryset = CandidateAudits.objects.all().select_related('candidate', 'user')
    serializer_class = CandidateAuditSerializer
    permission_classes = [IsAdminUser] 
    
    # Custom filter to view audits for a specific candidate ID
    def get_queryset(self):
        candidate_id = self.request.query_params.get('candidate_id')
        if candidate_id:
            return self.queryset.filter(candidate_id=candidate_id)
        return self.queryset

class HelpViewSet(viewsets.ModelViewSet):
    """Allows users to submit help requests (POST) and admins to view them (GET)."""
    queryset = Helps.objects.all()
    serializer_class = HelpSerializer
    # Allow authenticated users to create (submit) but only admins to read the list
    permission_classes = [IsAuthenticated] 
    
    def get_permissions(self):
        if self.action in ['list', 'retrieve', 'destroy']:
            return [IsAdminUser()]
        return [IsAuthenticated()]