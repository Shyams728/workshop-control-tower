# Workshop Control Tower - Configuration Settings

import os
from pathlib import Path

# Database Configuration
DB_CONFIG = {
    'host': os.getenv('DB_HOST', 'localhost'),
    'port': int(os.getenv('DB_PORT', 3306)),
    'user': os.getenv('DB_USER', 'root'),
    'password': os.getenv('DB_PASSWORD', '1234'),
    'database': os.getenv('DB_NAME', 'workshop'),
    'charset': 'utf8mb4',
    'autocommit': True
}

# Application Theme Colors
COLORS = {
    'primary': '#0066CC',
    'secondary': '#004C99',
    'success': '#4CAF50',
    'warning': '#FFC107',
    'danger': '#F44336',
    'neutral': '#9E9E9E',
    'background': '#f8f9fa',
    'text': '#333333'
}

# Status Colors for visualization
STATUS_COLORS = {
    'on_track': '#4CAF50',
    'delayed': '#FFC107',
    'critical': '#F44336',
    'completed': '#2196F3'
}

# Priority Colors
PRIORITY_COLORS = {
    'Emergency': '#F44336',
    'High': '#FF9800',
    'Normal': '#4CAF50',
    'Low': '#9E9E9E'
}

# State Colors (14 states)
STATE_COLORS = {
    'NOTIFIED': '#E3F2FD',
    'TRIAGE': '#BBDEFB',
    'DIAGNOSIS': '#90CAF9',
    'SCOPING': '#64B5F6',
    'APPROVAL': '#42A5F5',
    'PROCUREMENT': '#FF9800',
    'BAY_ASSIGN': '#2196F3',
    'DISASSEMBLY': '#1E88E5',
    'REPAIR': '#1976D2',
    'ASSEMBLY': '#1565C0',
    'QA_TEST': '#0D47A1',
    'DISPATCH': '#4CAF50',
    'REWORK': '#F44336',
    'CLOSED': '#9E9E9E'
}

# Cache TTL (Time-To-Live) in seconds
CACHE_TTL = {
    'static': 3600,      # 1 hour for master data
    'realtime': 60,      # 1 minute for active jobs
    'dashboard': 300,    # 5 minutes for dashboards
    'charts': 180        # 3 minutes for chart data
}

# Role Permissions
ROLE_PERMISSIONS = {
    'Demo User': {
        'dashboards': ['all'],
        'can_approve_estimates': True,
        'can_close_jobs': True,
        'can_modify_costs': True,
        'can_view_all': True
    },
    'Workshop Manager': {
        'dashboards': ['executive', 'workshop_manager', 'bay_engineer', 'reliability', 'cost_analysis'],
        'can_approve_estimates': True,
        'can_close_jobs': True,
        'can_modify_costs': True,
        'can_view_all': True
    },
    'Bay Manager': {
        'dashboards': ['workshop_manager', 'bay_engineer', 'reliability'],
        'can_approve_estimates': True,
        'can_close_jobs': True,
        'can_modify_costs': False,
        'can_view_all': False
    },
    'Bay Engineer': {
        'dashboards': ['bay_engineer', 'reliability'],
        'can_approve_estimates': True,
        'can_close_jobs': False,
        'can_modify_costs': False,
        'can_view_all': False
    },
    'Reliability Engineer': {
        'dashboards': ['reliability', 'executive'],
        'can_approve_estimates': False,
        'can_close_jobs': False,
        'can_modify_costs': False,
        'can_view_all': True
    },
    'QA Inspector': {
        'dashboards': ['bay_engineer'],
        'can_approve_estimates': False,
        'can_close_jobs': False,
        'can_modify_costs': False,
        'can_view_all': False
    },
    'Technician': {
        'dashboards': ['bay_engineer'],
        'can_approve_estimates': False,
        'can_close_jobs': False,
        'can_modify_costs': False,
        'can_view_all': False
    }
}

# Dashboard Refresh Intervals (seconds)
REFRESH_INTERVALS = {
    'executive': 300,        # 5 minutes
    'workshop_manager': 60,  # 1 minute
    'bay_engineer': 30,      # 30 seconds
    'reliability': 300,      # 5 minutes
    'cost_analysis': 300     # 5 minutes
}

# Pagination Settings
PAGE_SIZE = {
    'jobs_list': 20,
    'cost_records': 50,
    'failure_events': 100
}

# SLA Thresholds (hours)
SLA_THRESHOLDS = {
    'NOTIFIED': 4,
    'TRIAGE': 8,
    'DIAGNOSIS': 24,
    'SCOPING': 16,
    'APPROVAL': 24,
    'PROCUREMENT': 72,
    'BAY_ASSIGN': 8,
    'DISASSEMBLY': 24,
    'REPAIR': 48,
    'ASSEMBLY': 24,
    'QA_TEST': 16,
    'DISPATCH': 8
}

# Target Metrics
TARGETS = {
    'fleet_availability': 95.0,  # Percent
    'mttr_days': 3.0,            # Days
    'rework_rate': 5.0,          # Percent
    'on_time_delivery': 90.0     # Percent
}
