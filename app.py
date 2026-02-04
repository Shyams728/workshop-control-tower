"""
Workshop Control Tower - Main Streamlit Application
Enterprise-grade workshop management system for mining machinery maintenance
"""

import streamlit as st
from datetime import datetime, timedelta
import sys
from pathlib import Path

# Add project root to path BEFORE imports
sys.path.insert(0, str(Path(__file__).parent))

from utils.database import DatabaseManager
from utils.auth import AuthManager

# Page configuration
st.set_page_config(
    page_title="Workshop Control Tower",
    page_icon="🏭",
    layout="wide",
    initial_sidebar_state="expanded",
    menu_items={
        'Get Help': 'https://docs.workshop-control-tower.com',
        'Report a bug': "mailto:support@workshop.com",
        'About': "Workshop Control Tower v2.0 - February 2026"
    }
)

# Custom CSS for professional styling
st.markdown("""
<style>
    /* Main theme colors */
    :root {
        --primary-color: #0066CC;
        --success-color: #4CAF50;
        --warning-color: #FFC107;
        --danger-color: #F44336;
        --neutral-color: #9E9E9E;
    }
    
    /* Hide Streamlit branding */
    #MainMenu {visibility: hidden;}
    footer {visibility: hidden;}
    
    /* Custom header styling */
    .main-header {
        background: linear-gradient(90deg, #0066CC 0%, #004C99 100%);
        padding: 1.5rem;
        border-radius: 10px;
        margin-bottom: 2rem;
        color: white;
    }
    
    /* KPI Cards */
    .kpi-card {
        background: white;
        border-radius: 10px;
        padding: 1.5rem;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        border-left: 4px solid #0066CC;
        transition: transform 0.2s;
    }
    
    .kpi-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.15);
    }
    
    .kpi-value {
        font-size: 2.5rem;
        font-weight: bold;
        color: #0066CC;
        margin: 0.5rem 0;
    }
    
    .kpi-label {
        font-size: 0.9rem;
        color: #666;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    
    .kpi-change {
        font-size: 0.9rem;
        margin-top: 0.5rem;
    }
    
    .kpi-change.positive {
        color: #4CAF50;
    }
    
    .kpi-change.negative {
        color: #F44336;
    }
    
    /* Data tables */
    .dataframe {
        font-size: 0.9rem;
    }
    
    /* Sidebar styling */
    .css-1d391kg {
        background-color: #f8f9fa;
    }
    
    /* Status badges */
    .status-badge {
        padding: 0.25rem 0.75rem;
        border-radius: 12px;
        font-size: 0.85rem;
        font-weight: 600;
        display: inline-block;
    }
    
    .status-active {
        background-color: #d4edda;
        color: #155724;
    }
    
    .status-warning {
        background-color: #fff3cd;
        color: #856404;
    }
    
    .status-critical {
        background-color: #f8d7da;
        color: #721c24;
    }
    
    /* Metric cards */
    div[data-testid="metric-container"] {
        background-color: #f8f9fa;
        border: 1px solid #dee2e6;
        padding: 1rem;
        border-radius: 8px;
    }
    
    /* Buttons */
    .stButton>button {
        border-radius: 6px;
        font-weight: 500;
        transition: all 0.3s;
    }
    
    .stButton>button:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.15);
    }
</style>
""", unsafe_allow_html=True)

def init_session_state():
    """Initialize session state variables"""
    if 'authenticated' not in st.session_state:
        st.session_state.authenticated = False
    if 'user' not in st.session_state:
        st.session_state.user = None
    if 'user_role' not in st.session_state:
        st.session_state.user_role = None
    if 'current_page' not in st.session_state:
        st.session_state.current_page = 'Executive Dashboard'

def show_login():
    """Display login page"""
    st.markdown("""
        <div style='text-align: center; padding: 3rem 0;'>
            <h1 style='color: #0066CC; font-size: 3rem; margin-bottom: 0.5rem;'>🏭</h1>
            <h1 style='color: #0066CC;'>Workshop Control Tower</h1>
            <p style='color: #666; font-size: 1.1rem;'>Enterprise Maintenance Management System</p>
        </div>
    """, unsafe_allow_html=True)
    
    col1, col2, col3 = st.columns([1, 2, 1])
    
    with col2:
        st.markdown("### Login to Your Account")
        
        with st.form("login_form"):
            username = st.text_input("Username", placeholder="Enter your employee code")
            password = st.text_input("Password", type="password", placeholder="Enter your password")
            
            col_btn1, col_btn2 = st.columns(2)
            with col_btn1:
                login_btn = st.form_submit_button("🔐 Login", use_container_width=True)
            with col_btn2:
                demo_btn = st.form_submit_button("👁️ Demo Mode", use_container_width=True)
            
            if login_btn:
                # Initialize auth manager
                auth = AuthManager()
                user = auth.authenticate(username, password)
                
                if user:
                    st.session_state.authenticated = True
                    st.session_state.user = user
                    st.session_state.user_role = user['role_name']
                    st.success(f"Welcome, {user['first_name']} {user['last_name']}!")
                    st.rerun()
                else:
                    st.error("Invalid credentials. Please try again.")
            
            if demo_btn:
                # Demo mode with full access
                st.session_state.authenticated = True
                st.session_state.user = {
                    'employee_id': 0,
                    'employee_code': 'DEMO',
                    'first_name': 'Demo',
                    'last_name': 'User',
                    'email': 'demo@workshop.com',
                    'role_name': 'Demo User'
                }
                st.session_state.user_role = 'Demo User'
                st.success("Logged in as Demo User with full access!")
                st.rerun()
        
        st.markdown("---")
        st.info("""
        **Demo Credentials:**
        - Username: `DEMO`
        - Password: (any)
        
        **Or use:** Demo Mode button for instant access
        """)

def show_sidebar():
    """Display navigation sidebar"""
    with st.sidebar:
        st.markdown(f"""
            <div style='text-align: center; padding: 1rem 0; border-bottom: 2px solid #0066CC;'>
                <h2 style='color: #0066CC; margin: 0;'>🏭 WCT</h2>
                <p style='margin: 0; color: #666; font-size: 0.85rem;'>Control Tower</p>
            </div>
        """, unsafe_allow_html=True)
        
        st.markdown("---")
        
        # User info
        if st.session_state.user:
            user = st.session_state.user
            st.markdown(f"""
                <div style='padding: 0.5rem; background: #f8f9fa; border-radius: 8px;'>
                    <p style='margin: 0; font-size: 0.9rem;'><strong>{user['first_name']} {user['last_name']}</strong></p>
                    <p style='margin: 0; font-size: 0.8rem; color: #666;'>{st.session_state.user_role}</p>
                </div>
            """, unsafe_allow_html=True)
        
        st.markdown("---")
        
        # Navigation menu
        st.markdown("### 📊 Dashboards")
        
        pages = {
            "Executive Dashboard": "📈",
            "Workshop Manager": "🎯",
            "Bay Engineer": "🔧",
            "Reliability Dashboard": "⚡",
            "Cost Analysis": "💰"
        }
        
        for page, icon in pages.items():
            if st.button(f"{icon} {page}", use_container_width=True, 
                        key=f"nav_{page}",
                        type="primary" if st.session_state.current_page == page else "secondary"):
                st.session_state.current_page = page
                st.rerun()
        
        st.markdown("---")
        st.markdown("### ⚙️ Settings")
        
        if st.button("🔄 Refresh Data", use_container_width=True):
            st.cache_data.clear()
            st.success("Data refreshed!")
            st.rerun()
        
        if st.button("🚪 Logout", use_container_width=True):
            st.session_state.authenticated = False
            st.session_state.user = None
            st.session_state.user_role = None
            st.rerun()
        
        st.markdown("---")
        st.markdown(f"""
            <div style='font-size: 0.75rem; color: #999; text-align: center;'>
                <p>Last Updated: {datetime.now().strftime('%H:%M:%S')}</p>
                <p>Version 2.0 | Feb 2026</p>
            </div>
        """, unsafe_allow_html=True)

def main():
    """Main application logic"""
    init_session_state()
    
    if not st.session_state.authenticated:
        show_login()
    else:
        show_sidebar()
        
        # Load the selected page
        if st.session_state.current_page == "Executive Dashboard":
            from pages import executive_dashboard
            executive_dashboard.show()
        elif st.session_state.current_page == "Workshop Manager":
            from pages import workshop_manager
            workshop_manager.show()
        elif st.session_state.current_page == "Bay Engineer":
            from pages import bay_engineer
            bay_engineer.show()
        elif st.session_state.current_page == "Reliability Dashboard":
            from pages import reliability_dashboard
            reliability_dashboard.show()
        elif st.session_state.current_page == "Cost Analysis":
            from pages import cost_analysis
            cost_analysis.show()

if __name__ == "__main__":
    main()
