"""
Executive Dashboard - Strategic KPIs and High-Level Metrics
Target Audience: C-Suite, Plant Leadership
"""

import streamlit as st
import pandas as pd
from datetime import datetime
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))
from utils.database import DatabaseManager
from utils.charts import ChartBuilder
from config.settings import COLORS, TARGETS


def show():
    """Display the Executive Dashboard"""
    
    # Header
    st.markdown("""
        <div style='background: linear-gradient(90deg, #0066CC 0%, #004C99 100%); 
                    padding: 1.5rem; border-radius: 10px; margin-bottom: 1.5rem;'>
            <h1 style='color: white; margin: 0;'>📈 Executive Dashboard</h1>
            <p style='color: rgba(255,255,255,0.8); margin: 0.5rem 0 0 0;'>
                Strategic KPIs and Performance Overview
            </p>
        </div>
    """, unsafe_allow_html=True)
    
    # Initialize
    db = DatabaseManager()
    charts = ChartBuilder()
    
    # Get KPIs
    kpis = db.get_executive_kpis()
    
    # ========== KPI Cards Row ==========
    col1, col2, col3, col4 = st.columns(4)
    
    with col1:
        st.markdown("""
            <div class='kpi-card'>
                <p class='kpi-label'>Active Jobs</p>
                <p class='kpi-value'>{}</p>
                <p class='kpi-change'>In Workshop</p>
            </div>
        """.format(kpis['active_jobs']), unsafe_allow_html=True)
    
    with col2:
        mttr_color = 'positive' if kpis['mttr'] <= TARGETS['mttr_days'] else 'negative'
        st.markdown("""
            <div class='kpi-card'>
                <p class='kpi-label'>MTTR (Avg Days)</p>
                <p class='kpi-value'>{:.1f}</p>
                <p class='kpi-change {}'>Target: {} days</p>
            </div>
        """.format(kpis['mttr'], mttr_color, TARGETS['mttr_days']), unsafe_allow_html=True)
    
    with col3:
        avail_color = 'positive' if kpis['fleet_availability'] >= TARGETS['fleet_availability'] else 'negative'
        st.markdown("""
            <div class='kpi-card'>
                <p class='kpi-label'>Fleet Availability</p>
                <p class='kpi-value'>{:.1f}%</p>
                <p class='kpi-change {}'>Target: {}%</p>
            </div>
        """.format(kpis['fleet_availability'], avail_color, TARGETS['fleet_availability']), unsafe_allow_html=True)
    
    with col4:
        cost_formatted = "${:,.0f}".format(kpis['ytd_cost']) if kpis['ytd_cost'] else "$0"
        st.markdown("""
            <div class='kpi-card'>
                <p class='kpi-label'>YTD Maintenance Cost</p>
                <p class='kpi-value' style='font-size: 1.8rem;'>{}</p>
                <p class='kpi-change'>Year to Date</p>
            </div>
        """.format(cost_formatted), unsafe_allow_html=True)
    
    st.markdown("---")
    
    # ========== Charts Row 1 ==========
    col_left, col_right = st.columns(2)
    
    with col_left:
        st.subheader("💰 Cost Analysis")
        cost_data = db.get_cost_breakdown()
        
        if not cost_data.empty:
            # Create waterfall data
            categories = ['Budget'] + cost_data['cost_category'].tolist() + ['Actual']
            
            # Calculate values for waterfall
            total_budget = cost_data['budgeted'].sum()
            variances = cost_data['variance'].tolist()
            total_actual = cost_data['actual'].sum()
            
            values = [total_budget] + variances + [total_actual]
            
            fig = charts.create_waterfall(categories, values, "Budget vs Actual")
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info("No cost data available")
    
    with col_right:
        st.subheader("📊 TAT Trend")
        tat_data = db.get_tat_trend()
        
        if not tat_data.empty:
            fig = charts.create_line_chart(
                tat_data, 'month', 'avg_tat',
                title='Average Turnaround Time (Days)',
                target_line=TARGETS['mttr_days']
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info("No TAT data available")
    
    # ========== Charts Row 2 ==========
    col_left2, col_right2 = st.columns(2)
    
    with col_left2:
        st.subheader("🔧 Top Failing Components")
        failure_data = db.get_mtbf_by_component()
        
        if not failure_data.empty:
            fig = charts.create_pareto(
                failure_data, 'component_name', 'failure_count',
                title='Failure Pareto Analysis'
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info("No failure data available")
    
    with col_right2:
        st.subheader("📈 Workshop Throughput")
        throughput_data = db.get_throughput_trend()
        
        if not throughput_data.empty:
            fig = charts.create_clustered_bar(
                throughput_data, 'month', ['intake', 'dispatch'],
                title='Monthly Intake vs Dispatch',
                colors=[COLORS['primary'], COLORS['success']]
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info("No throughput data available")
    
    # ========== Jobs by State Summary ==========
    st.markdown("---")
    st.subheader("📋 Current Job Status Overview")
    
    jobs_by_state = db.get_jobs_by_state()
    
    if not jobs_by_state.empty:
        # Create columns for each state
        cols = st.columns(min(len(jobs_by_state), 7))
        for idx, row in jobs_by_state.head(7).iterrows():
            with cols[idx % 7]:
                emergency_badge = f" 🔴{int(row['emergency_count'])}" if row['emergency_count'] > 0 else ""
                st.metric(
                    label=row['state_name'],
                    value=int(row['job_count']),
                    delta=f"{row['avg_hours_in_state']:.1f}h avg" if row['avg_hours_in_state'] else None
                )
    else:
        st.info("No active jobs")
    
    # Footer
    st.markdown("---")
    st.caption(f"Last updated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')} | Refresh rate: 5 minutes")
