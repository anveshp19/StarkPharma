# candidates/views.py

from rest_framework import viewsets
from rest_framework.permissions import IsAuthenticated
from .models import Candidates
from .serializers import CandidateSerializer

class CandidateViewSet(viewsets.ModelViewSet):
    """
    ViewSet for managing candidate records. 
    Provides CRUD operations with authorization based on user roles.
    """
    serializer_class = CandidateSerializer
    permission_classes = [IsAuthenticated]
    
    def get_queryset(self):
        """
        Enforces security and optimizes data fetching.
        """
        # Optimize fetch by using select_related for all Foreign Key lookups
        queryset = Candidates.objects.all().select_related(
            'legal_status', 
            'job_board', 
            'current_user', 
            'referrer'
        )
        
        user = self.request.user
        
        # --- Authorization Logic (based on presumed Users.role field) ---
        if user.role == 'Recruiter':
            # Recruiters only see candidates they are assigned to
            return queryset.filter(current_user=user.id)
            
        elif user.role in ['Manager', 'Admin']:
            # Managers/Admins see all candidates
            return queryset.order_by('-updated_at')
            
        # Default security fallback
        return queryset.none()
    
    # Custom Create (POST) logic
    def perform_create(self, serializer):
        # When a new candidate is created, automatically assign the recruiter 
        # (current_user) to the logged-in user making the request.
        serializer.save(current_user_id=self.request.user.id)