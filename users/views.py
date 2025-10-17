# users/views.py

from rest_framework import viewsets, status
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework.permissions import IsAuthenticated, IsAdminUser
from .models import Users
from .serializers import UserSerializer 
# You'd create a separate serializer for registration if needed, 
# but we'll use the main one here for simplicity.


class UserViewSet(viewsets.ModelViewSet):
    """
    ViewSet for managing user accounts (intended for admin/manager use).
    Allows listing, retrieving, updating, and deleting users.
    """
    # Use select_related to efficiently fetch the settings/profile data
    queryset = Users.objects.all().select_related('usersettings') 
    serializer_class = UserSerializer
    
    # Restrict access: Only authenticated admin users can manage the list of users
    permission_classes = [IsAuthenticated, IsAdminUser] 
    
    # Optional: Customize query to only return active users unless requested otherwise
    def get_queryset(self):
        # Example of applying business logic (e.g., hiding superusers from standard list)
        return self.queryset.exclude(role='Superadmin')


class RegistrationView(APIView):
    """
    Custom view to handle user registration. 
    NOTE: You must implement password hashing here.
    """
    permission_classes = [IsAuthenticated, IsAdminUser] # Only admins can create users

    def post(self, request):
        serializer = UserSerializer(data=request.data)
        if serializer.is_valid():
            # In a production app, you would hash the password here 
            # instead of saving the raw data. Since you have encrypted_password
            # from RoR, this is complex and requires custom logic.
            user = serializer.save()
            return Response(UserSerializer(user).data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)