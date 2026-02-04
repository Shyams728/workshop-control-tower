"""
Bay Engineer Dashboard - Job-Level Management
Target Audience: Bay Engineers, Technicians
"""

import streamlit as st
import pandas as pd
from datetime import datetime
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))
from utils.database import DatabaseManager
from utils.charts import ChartBuilder
from config.settings import COLORS, PRIORITY_COLORS, STATUS_COLORS


def show():
    """Display the Bay Engineer Dashboard"""
    
    # Header
    st.markdown("""
        <div style='background: linear-gradient(90deg, #388E3C 0%, #1B5E20 100%); 
                    padding: 1.5rem; border-radius: 10px; margin-bottom: 1.5rem;'>
            <h1 style='color: white; margin: 0;'>🔧 Bay Engineer Dashboard</h1>
            <p style='color: rgba(255,255,255,0.8); margin: 0.5rem 0 0 0;'>
                Active Jobs & Task Management
            </p>
        </div>
    """, unsafe_allow_html=True)
    
    # Initialize
    db = DatabaseManager()
    charts = ChartBuilder()
    
    # Filters Row
    col_filter1, col_filter2, col_filter3 = st.columns(3)
    with col_filter1:
        show_view = st.selectbox("View", ["All Active Jobs", "My Bay Only", "Emergency Only"])
    with col_filter2:
        priority_filter = st.multiselect(
            "Priority Filter", 
            ["Emergency", "High", "Normal", "Low"], 
            default=["Emergency", "High", "Normal", "Low"]
        )
    with col_filter3:
        st.write("")
        if st.button("🔄 Refresh Data", type="primary"):
            st.cache_data.clear()
            st.rerun()
    
    st.markdown("---")
    
    # Get active jobs
    jobs = db.get_active_jobs()
    
    # ========== Pending Actions Cards ==========
    st.subheader("⚠️ Pending Actions - Immediate Attention Required")
    
    if not jobs.empty:
        col1, col2, col3 = st.columns(3)
        
        with col1:
            emergency_jobs = jobs[jobs['priority'] == 'Emergency']
            st.markdown(f"""
                <div style='background: #FFEBEE; border: 2px solid #F44336; border-radius: 10px; padding: 1rem;'>
                    <h3 style='color: #C62828; margin: 0;'>🔴 {len(emergency_jobs)} Emergency Jobs</h3>
                    <hr style='margin: 0.5rem 0; border-color: #FFCDD2;'>
            """, unsafe_allow_html=True)
            
            for _, job in emergency_jobs.head(3).iterrows():
                st.markdown(f"• **{job.get('job_number', 'N/A')}** - {job.get('asset_code', 'Unknown')}")
            
            if len(emergency_jobs) > 3:
                st.markdown(f"*...and {len(emergency_jobs) - 3} more*")
            
            st.markdown("</div>", unsafe_allow_html=True)
        
        with col2:
            # Jobs waiting >48 hours
            delayed_jobs = jobs[jobs.get('hours_in_workshop', 0) > 48] if 'hours_in_workshop' in jobs.columns else pd.DataFrame()
            st.markdown(f"""
                <div style='background: #FFF3E0; border: 2px solid #FF9800; border-radius: 10px; padding: 1rem;'>
                    <h3 style='color: #E65100; margin: 0;'>⚠️ {len(delayed_jobs)} Delayed Jobs</h3>
                    <p style='font-size: 0.9rem; color: #666;'>Over 48 hours in workshop</p>
                    <hr style='margin: 0.5rem 0; border-color: #FFE0B2;'>
            """, unsafe_allow_html=True)
            
            for _, job in delayed_jobs.head(3).iterrows():
                hours = job.get('hours_in_workshop', 0)
                st.markdown(f"• **{job.get('job_number', 'N/A')}** - {hours:.0f}h")
            
            st.markdown("</div>", unsafe_allow_html=True)
        
        with col3:
            # High priority
            high_jobs = jobs[jobs['priority'] == 'High']
            st.markdown(f"""
                <div style='background: #FFF8E1; border: 2px solid #FFC107; border-radius: 10px; padding: 1rem;'>
                    <h3 style='color: #F57F17; margin: 0;'>🟡 {len(high_jobs)} High Priority</h3>
                    <p style='font-size: 0.9rem; color: #666;'>Require attention today</p>
                    <hr style='margin: 0.5rem 0; border-color: #FFECB3;'>
            """, unsafe_allow_html=True)
            
            for _, job in high_jobs.head(3).iterrows():
                st.markdown(f"• **{job.get('job_number', 'N/A')}** - {job.get('current_state', 'Unknown')}")
            
            st.markdown("</div>", unsafe_allow_html=True)
    
    st.markdown("---")
    
    # ========== Active Jobs Table ==========
    st.subheader("📋 My Active Jobs")
    
    if not jobs.empty:
        # Apply filters
        filtered_jobs = jobs[jobs['priority'].isin(priority_filter)]
        
        if show_view == "Emergency Only":
            filtered_jobs = filtered_jobs[filtered_jobs['priority'] == 'Emergency']
        
        # Create display dataframe
        display_cols = ['job_number', 'asset_code', 'customer_name', 'current_state', 
                       'hours_in_workshop', 'priority', 'bay_name']
        
        available_cols = [col for col in display_cols if col in filtered_jobs.columns]
        display_df = filtered_jobs[available_cols].copy()
        
        # Rename columns
        column_names = {
            'job_number': 'Job #',
            'asset_code': 'Asset',
            'customer_name': 'Customer',
            'current_state': 'State',
            'hours_in_workshop': 'Hours',
            'priority': 'Priority',
            'bay_name': 'Bay'
        }
        display_df.rename(columns=column_names, inplace=True)
        
        # Format hours
        if 'Hours' in display_df.columns:
            display_df['Hours'] = display_df['Hours'].apply(lambda x: f"{x:.1f}h" if pd.notnull(x) else "N/A")
        
        # Show stats
        st.markdown(f"**{len(filtered_jobs)} jobs** | Priority breakdown: 🔴 Emergency: {len(filtered_jobs[filtered_jobs['priority']=='Emergency'])} | 🟡 High: {len(filtered_jobs[filtered_jobs['priority']=='High'])} | 🟢 Normal: {len(filtered_jobs[filtered_jobs['priority']=='Normal'])}")
        
        # Display table
        st.dataframe(
            display_df,
            use_container_width=True,
            hide_index=True,
            height=400
        )
        
        # Job selection for details
        st.markdown("---")
        st.subheader("📝 Job Details")
        
        job_options = ["Select a job..."] + filtered_jobs['job_number'].tolist()
        selected_job = st.selectbox("Select Job for Details", job_options)
        
        if selected_job != "Select a job...":
            job_data = filtered_jobs[filtered_jobs['job_number'] == selected_job].iloc[0]
            
            col1, col2 = st.columns(2)
            
            with col1:
                st.markdown("#### Job Information")
                st.write(f"**Job Number:** {job_data.get('job_number', 'N/A')}")
                st.write(f"**Asset:** {job_data.get('asset_code', 'N/A')} ({job_data.get('model_name', 'Unknown')})")
                st.write(f"**Customer:** {job_data.get('customer_name', 'N/A')}")
                st.write(f"**Priority:** {job_data.get('priority', 'N/A')}")
                st.write(f"**Category:** {job_data.get('category_name', 'N/A')}")
            
            with col2:
                st.markdown("#### Status")
                st.write(f"**Current State:** {job_data.get('current_state', 'N/A')}")
                st.write(f"**Bay:** {job_data.get('bay_name', 'Not Assigned')}")
                st.write(f"**Hours in Workshop:** {job_data.get('hours_in_workshop', 0):.1f}")
                st.write(f"**Received:** {job_data.get('received_date', 'N/A')}")
                st.write(f"**Promised:** {job_data.get('promised_date', 'N/A')}")
            
            # SOP Checklist placeholder
            st.markdown("---")
            st.markdown("#### 📋 SOP Checklist")
            st.info("SOP checklist will be loaded based on current job state. Interactive checklist coming soon!")
            
            # Example checklist
            current_state = job_data.get('current_state', 'Unknown')
            st.markdown(f"**Current State:** {current_state}")
            
            example_steps = [
                ("Tag and photograph all electrical connections", True),
                ("Drain all fluids (oil, coolant)", True),
                ("Remove primary assembly components", False),
                ("Document all measurements", False),
                ("Complete state transition report", False)
            ]
            
            progress = sum(1 for _, done in example_steps if done) / len(example_steps) * 100
            st.progress(progress / 100, text=f"Progress: {progress:.0f}%")
            
            for step, completed in example_steps:
                icon = "✅" if completed else "⬜"
                st.markdown(f"{icon} {step}")
    else:
        st.info("No active jobs found")
    
    # ========== Time Tracking ==========
    st.markdown("---")
    st.subheader("⏱️ Time Tracking Overview")
    
    if not jobs.empty and 'hours_in_workshop' in jobs.columns:
        col1, col2 = st.columns(2)
        
        with col1:
            # Average by priority
            time_by_priority = jobs.groupby('priority')['hours_in_workshop'].mean().reset_index()
            time_by_priority.columns = ['Priority', 'Avg Hours']
            
            fig = charts.create_bar_chart(time_by_priority, 'Priority', 'Avg Hours', 
                                         title='Average Time by Priority')
            st.plotly_chart(fig, use_container_width=True)
        
        with col2:
            # Distribution
            if 'current_state' in jobs.columns:
                time_by_state = jobs.groupby('current_state')['hours_in_workshop'].mean().reset_index()
                time_by_state.columns = ['State', 'Avg Hours']
                
                fig = charts.create_bar_chart(time_by_state, 'State', 'Avg Hours', 
                                             title='Average Time by State', orientation='h')
                st.plotly_chart(fig, use_container_width=True)
    else:
        st.info("No time tracking data available")
    
    # Footer
    st.markdown("---")
    st.caption(f"Last updated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')} | Refresh rate: 30 seconds")
