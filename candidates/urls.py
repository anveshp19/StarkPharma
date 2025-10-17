# candidates/urls.py

from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import CandidateViewSet

# Initialize the DRF router
router = DefaultRouter()

# Register the ViewSet to generate the full set of URLs (list, detail, etc.)
router.register(r'candidates', CandidateViewSet, basename='candidate')

urlpatterns = [
    # All URLs will be generated here (e.g., /candidates/, /candidates/1/)
    path('', include(router.urls)),
]