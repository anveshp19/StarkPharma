# utilities/urls.py

from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import JobAuditViewSet, CandidateAuditViewSet, HelpViewSet

router = DefaultRouter()

# System Logs (read-only)
router.register(r'job-audits', JobAuditViewSet, basename='job-audit')
router.register(r'candidate-audits', CandidateAuditViewSet, basename='candidate-audit')

# Help Requests (Read/Create)
router.register(r'help', HelpViewSet, basename='help-requests')

urlpatterns = [
    path('', include(router.urls)),
]