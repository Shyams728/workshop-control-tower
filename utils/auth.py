"""
Authentication Manager for Workshop Control Tower
Handles user authentication and role-based access control
"""

import streamlit as st
from typing import Optional, Dict
import sys
from pathlib import Path

# Add to path
sys.path.insert(0, str(Path(__file__).parent.parent))
from config.settings import ROLE_PERMISSIONS


class AuthManager:
    """Manages authentication and authorization for Workshop Control Tower"""
    
    def __init__(self):
        """Initialize auth manager"""
        from utils.database import DatabaseManager
        self.db = DatabaseManager()
    
    def authenticate(self, username: str, password: str) -> Optional[Dict]:
        """
        Authenticate user against database
        
        Args:
            username: Employee code
            password: Password (currently not validated for demo)
        
        Returns:
            User dict if authenticated, None otherwise
        """
        if not username:
            return None
        
        # Special demo user
        if username.upper() == 'DEMO':
            return {
                'employee_id': 0,
                'employee_code': 'DEMO',
                'first_name': 'Demo',
                'last_name': 'User',
                'email': 'demo@workshop.com',
                'role_name': 'Demo User',
                'can_approve_estimates': True,
                'can_close_jobs': True,
                'can_modify_costs': True
            }
        
        # Try to find employee in database
        user = self.db.get_employee_by_code(username.upper())
        
        if user:
            # In production, validate password hash here
            # For now, we accept any password
            return user
        
        return None
    
    def get_user_permissions(self, role_name: str) -> Dict:
        """
        Get permissions for a role
        
        Args:
            role_name: Name of the role
        
        Returns:
            Dict of permissions
        """
        return ROLE_PERMISSIONS.get(role_name, ROLE_PERMISSIONS.get('Technician', {}))
    
    def can_access_dashboard(self, role_name: str, dashboard: str) -> bool:
        """
        Check if user can access a specific dashboard
        
        Args:
            role_name: User's role name
            dashboard: Dashboard identifier
        
        Returns:
            True if access is allowed
        """
        permissions = self.get_user_permissions(role_name)
        dashboards = permissions.get('dashboards', [])
        
        if 'all' in dashboards:
            return True
        
        return dashboard in dashboards
    
    def can_approve_estimates(self, role_name: str) -> bool:
        """Check if user can approve estimates"""
        permissions = self.get_user_permissions(role_name)
        return permissions.get('can_approve_estimates', False)
    
    def can_close_jobs(self, role_name: str) -> bool:
        """Check if user can close jobs"""
        permissions = self.get_user_permissions(role_name)
        return permissions.get('can_close_jobs', False)
    
    def can_modify_costs(self, role_name: str) -> bool:
        """Check if user can modify costs"""
        permissions = self.get_user_permissions(role_name)
        return permissions.get('can_modify_costs', False)
    
    def has_full_access(self, role_name: str) -> bool:
        """Check if user has full data access"""
        permissions = self.get_user_permissions(role_name)
        return permissions.get('can_view_all', False)
    
    @staticmethod
    def get_current_user() -> Optional[Dict]:
        """Get the currently logged in user from session state"""
        return st.session_state.get('user', None)
    
    @staticmethod
    def get_current_role() -> Optional[str]:
        """Get the current user's role from session state"""
        return st.session_state.get('user_role', None)
    
    @staticmethod
    def is_authenticated() -> bool:
        """Check if user is currently authenticated"""
        return st.session_state.get('authenticated', False)
    
    @staticmethod
    def logout():
        """Log out the current user"""
        st.session_state.authenticated = False
        st.session_state.user = None
        st.session_state.user_role = None
