# jobs/urls.py

from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import JobViewSet, ClientViewSet

router = DefaultRouter()

# Register the ViewSets
router.register(r'jobs', JobViewSet, basename='job')
router.register(r'clients', ClientViewSet, basename='client')

urlpatterns = [
    # URLs accessible under /api/v1/jobs/ and /api/v1/clients/
    path('', include(router.urls)),
]