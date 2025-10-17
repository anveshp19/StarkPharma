# jobs/views.py

from rest_framework import viewsets
from rest_framework.permissions import IsAuthenticated, DjangoModelPermissions
from .models import Jobs, Clients
from .serializers import JobSerializer, ClientSerializer

class ClientViewSet(viewsets.ModelViewSet):
    """ViewSet for managing client information."""
    queryset = Clients.objects.all()
    serializer_class = ClientSerializer
    permission_classes = [IsAuthenticated, DjangoModelPermissions] # Require auth and Django permissions

class JobViewSet(viewsets.ModelViewSet):
    """ViewSet for managing job postings."""
    serializer_class = JobSerializer
    permission_classes = [IsAuthenticated, DjangoModelPermissions]
    
    def get_queryset(self):
        """Optimize fetch and enforce security based on user roles."""
        # Optimize by fetching related data in one go
        queryset = Jobs.objects.all().select_related(
            'client', 'job_title', 'recruiter', 'created_by'
        )
        
        user = self.request.user
        
        # --- Authorization Logic ---
        if user.role == 'Recruiter':
            # Recruiters only see jobs where they are the assigned recruiter
            return queryset.filter(recruiter=user.id).order_by('-created_at')
            
        # Managers/Admins see all jobs
        return queryset.order_by('-created_at')
    
    def perform_create(self, serializer):
        # Automatically set the 'created_by' (creator) field
        serializer.save(created_by=self.request.user)