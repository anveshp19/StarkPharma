"""
URL configuration for myproject project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/5.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path,include

urlpatterns = [
    # Django Admin Interface
    path('admin/', admin.site.urls),
    
    # API Version 1 Routes
    path('api/v1/', include('users.urls')),          # User management (e.g., /api/v1/users/login/)
    path('api/v1/', include('jobs.urls')),           # Job and Client management (e.g., /api/v1/jobs/)
    path('api/v1/', include('candidates.urls')),     # <-- MISSING APP ADDED (Candidate profiles)
    path('api/v1/', include('relationships.urls')),  # M2M links (e.g., /api/v1/technologies/)
    path('api/v1/', include('utilities.urls')),      # <-- MISSING APP ADDED (Audits, Help, Reports)
]