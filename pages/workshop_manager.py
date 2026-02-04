"""
Workshop Manager Dashboard - Tactical Operations Control
Target Audience: Workshop Manager, Operations
"""

import streamlit as st
import pandas as pd
from datetime import datetime
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))
from utils.database import DatabaseManager
from utils.charts import ChartBuilder
from config.settings import COLORS, STATE_COLORS, SLA_THRESHOLDS


def show():
    """Display the Workshop Manager Dashboard"""
    
    # Header
    st.markdown("""
        <div style='background: linear-gradient(90deg, #1976D2 0%, #0D47A1 100%); 
                    padding: 1.5rem; border-radius: 10px; margin-bottom: 1.5rem;'>
            <h1 style='color: white; margin: 0;'>🎯 Workshop Manager Dashboard</h1>
            <p style='color: rgba(255,255,255,0.8); margin: 0.5rem 0 0 0;'>
                Tactical Operations Control & Real-time Monitoring
            </p>
        </div>
    """, unsafe_allow_html=True)
    
    # Initialize
    db = DatabaseManager()
    charts = ChartBuilder()
    
    # Filters
    col_filter1, col_filter2, col_filter3 = st.columns(3)
    with col_filter1:
        date_range = st.selectbox("Date Range", ["Last 7 Days", "Last 30 Days", "Last 90 Days"], index=1)
    with col_filter2:
        priority_filter = st.multiselect("Priority", ["Emergency", "High", "Normal", "Low"], default=["Emergency", "High", "Normal", "Low"])
    with col_filter3:
        st.write("")  # Spacer
        if st.button("🔄 Refresh", type="primary"):
            st.cache_data.clear()
            st.rerun()
    
    days = {"Last 7 Days": 7, "Last 30 Days": 30, "Last 90 Days": 90}[date_range]
    
    st.markdown("---")
    
    # ========== State Flow Sankey ==========
    st.subheader("🔀 Job State Flow (Sankey Diagram)")
    
    state_flow = db.get_state_flow(days)
    
    if not state_flow.empty and len(state_flow) >= 2:
        fig = charts.create_sankey(state_flow, 'from_state', 'to_state', 'transition_count', 
                                   title=f'State Transitions - Last {days} Days')
        st.plotly_chart(fig, use_container_width=True)
    else:
        # Create a simple state overview instead
        st.info("Not enough transition data for Sankey diagram. Showing state summary instead.")
        jobs_by_state = db.get_jobs_by_state()
        if not jobs_by_state.empty:
            fig = charts.create_bar_chart(jobs_by_state, 'state_name', 'job_count', 
                                         title='Jobs by State', orientation='h')
            st.plotly_chart(fig, use_container_width=True)
    
    st.markdown("---")
    
    # ========== State Aging Heatmap ==========
    st.subheader("🌡️ State Aging Heatmap")
    
    state_aging = db.get_state_aging()
    
    if not state_aging.empty:
        # Display as a styled dataframe
        aging_display = state_aging[['state_name', 'under_24h', 'h_24_48', 'h_48_72', 'h_72_plus', 'over_1_week', 'total', 'avg_hours']].copy()
        aging_display.columns = ['State', '<24h', '24-48h', '48-72h', '>72h', '>1 Week', 'Total', 'Avg Hours']
        aging_display['Avg Hours'] = aging_display['Avg Hours'].round(1)
        
        # Color the cells
        def color_aging(val, col_name):
            if col_name == '<24h':
                return 'background-color: #C8E6C9'
            elif col_name == '24-48h':
                return 'background-color: #FFF9C4'
            elif col_name == '48-72h':
                return 'background-color: #FFE0B2'
            elif col_name == '>72h':
                return 'background-color: #FFCDD2'
            elif col_name == '>1 Week':
                return 'background-color: #EF9A9A'
            return ''
        
        st.dataframe(aging_display, use_container_width=True, hide_index=True)
        
        # Legend
        st.markdown("""
            <div style='display: flex; gap: 1rem; margin-top: 0.5rem; font-size: 0.8rem;'>
                <span style='padding: 0.25rem 0.5rem; background: #C8E6C9; border-radius: 4px;'>✅ <24h</span>
                <span style='padding: 0.25rem 0.5rem; background: #FFF9C4; border-radius: 4px;'>⚠️ 24-48h</span>
                <span style='padding: 0.25rem 0.5rem; background: #FFE0B2; border-radius: 4px;'>🔶 48-72h</span>
                <span style='padding: 0.25rem 0.5rem; background: #FFCDD2; border-radius: 4px;'>🔴 >72h</span>
                <span style='padding: 0.25rem 0.5rem; background: #EF9A9A; border-radius: 4px;'>⛔ >1 Week</span>
            </div>
        """, unsafe_allow_html=True)
    else:
        st.info("No state aging data available")
    
    st.markdown("---")
    
    # ========== Bay Utilization & Bottleneck Analysis ==========
    col_left, col_right = st.columns(2)
    
    with col_left:
        st.subheader("⚙️ Bay Utilization")
        bay_util = db.get_bay_utilization()
        
        if not bay_util.empty:
            for _, bay in bay_util.iterrows():
                util_pct = min(bay['utilization_pct'], 100)
                color = COLORS['success'] if util_pct < 85 else (COLORS['warning'] if util_pct < 95 else COLORS['danger'])
                
                st.markdown(f"""
                    <div style='margin-bottom: 1rem;'>
                        <div style='display: flex; justify-content: space-between; margin-bottom: 0.25rem;'>
                            <span><strong>{bay['bay_name']}</strong></span>
                            <span>{util_pct:.0f}%</span>
                        </div>
                        <div style='background: #e9ecef; border-radius: 4px; height: 20px;'>
                            <div style='background: {color}; width: {util_pct}%; height: 100%; border-radius: 4px;'></div>
                        </div>
                        <div style='font-size: 0.8rem; color: #666;'>{int(bay['active_jobs'])} active jobs</div>
                    </div>
                """, unsafe_allow_html=True)
        else:
            st.info("No bay utilization data available")
    
    with col_right:
        st.subheader("🚧 Bottleneck Analysis")
        jobs_by_state = db.get_jobs_by_state()
        
        if not jobs_by_state.empty:
            # Sort by average hours descending
            bottleneck = jobs_by_state[jobs_by_state['avg_hours_in_state'].notna()].sort_values(
                'avg_hours_in_state', ascending=True
            )
            
            if not bottleneck.empty:
                fig = charts.create_bar_chart(
                    bottleneck, 'state_name', 'avg_hours_in_state',
                    title='Average Time in State (Hours)',
                    orientation='h'
                )
                st.plotly_chart(fig, use_container_width=True)
            else:
                st.info("No bottleneck data available")
        else:
            st.info("No state data available")
    
    st.markdown("---")
    
    # ========== Daily Performance ==========
    st.subheader("📊 Daily Performance Trend")
    
    throughput = db.get_throughput_trend(months=3)
    
    if not throughput.empty:
        fig = charts.create_multi_line_chart(
            throughput, 'month', ['intake', 'dispatch', 'wip'],
            title='Jobs Received, Dispatched & WIP',
            colors=[COLORS['primary'], COLORS['success'], COLORS['warning']]
        )
        st.plotly_chart(fig, use_container_width=True)
    else:
        st.info("No throughput data available")
    
    # ========== Quick Stats ==========
    st.markdown("---")
    st.subheader("📋 Quick Stats")
    
    jobs = db.get_active_jobs()
    
    if not jobs.empty:
        col1, col2, col3, col4 = st.columns(4)
        
        with col1:
            emergency_count = len(jobs[jobs['priority'] == 'Emergency'])
            st.metric("🔴 Emergency Jobs", emergency_count)
        
        with col2:
            high_count = len(jobs[jobs['priority'] == 'High'])
            st.metric("🟡 High Priority", high_count)
        
        with col3:
            avg_age = jobs['hours_in_workshop'].mean() / 24 if 'hours_in_workshop' in jobs.columns else 0
            st.metric("⏱️ Avg Age (Days)", f"{avg_age:.1f}")
        
        with col4:
            over_sla = len(jobs[jobs.get('hours_in_workshop', 0) > 72])
            st.metric("⚠️ Over 72h", over_sla)
    else:
        st.info("No active jobs")
    
    # Footer
    st.markdown("---")
    st.caption(f"Last updated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')} | Refresh rate: 1 minute")
