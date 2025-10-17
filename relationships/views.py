# relationships/views.py

from rest_framework import viewsets, permissions
from .models import CandidateJobs, CandidateTechnologies, Technologies
from .serializers import CandidateJobLinkSerializer, CandidateTechnologySerializer, TechnologySerializer
from rest_framework.permissions import IsAuthenticated

# --- Lookup ViewSets ---

class TechnologyViewSet(viewsets.ReadOnlyModelViewSet):
    """Provides read-only access to the list of available technologies."""
    queryset = Technologies.objects.all().order_by('name')
    serializer_class = TechnologySerializer
    permission_classes = [IsAuthenticated]


# --- Management ViewSets (For Creating/Deleting Links) ---

class CandidateJobLinkViewSet(viewsets.ModelViewSet):
    """Manages linking (applying) a candidate to a job."""
    queryset = CandidateJobs.objects.all()
    serializer_class = CandidateJobLinkSerializer
    permission_classes = [IsAuthenticated]
    http_method_names = ['get', 'post', 'delete'] # Limit to viewing, creating, and deleting links

# NOTE: You would create similar ViewSets for CandidateTechnologies and JobsTechnologies
# if the frontend needs dedicated endpoints to manage those links outside of the main Job/Candidate views.