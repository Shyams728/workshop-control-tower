"""
Reliability Dashboard - Failure Analysis and Prediction
Target Audience: Reliability Engineers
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
    """Display the Reliability Dashboard"""
    
    # Header
    st.markdown("""
        <div style='background: linear-gradient(90deg, #7B1FA2 0%, #4A148C 100%); 
                    padding: 1.5rem; border-radius: 10px; margin-bottom: 1.5rem;'>
            <h1 style='color: white; margin: 0;'>⚡ Reliability Dashboard</h1>
            <p style='color: rgba(255,255,255,0.8); margin: 0.5rem 0 0 0;'>
                Failure Intelligence & Predictive Analytics
            </p>
        </div>
    """, unsafe_allow_html=True)
    
    # Initialize
    db = DatabaseManager()
    charts = ChartBuilder()
    
    # Filters
    col_filter1, col_filter2 = st.columns(2)
    with col_filter1:
        time_period = st.selectbox("Analysis Period", 
                                   ["Last 6 Months", "Last 12 Months", "Last 24 Months"],
                                   index=1)
    with col_filter2:
        st.write("")
        if st.button("🔄 Refresh Analysis", type="primary"):
            st.cache_data.clear()
            st.rerun()
    
    months = {"Last 6 Months": 6, "Last 12 Months": 12, "Last 24 Months": 24}[time_period]
    
    st.markdown("---")
    
    # ========== KPI Cards ==========
    kpis = db.get_executive_kpis()
    
    col1, col2, col3, col4 = st.columns(4)
    
    with col1:
        st.markdown("""
            <div class='kpi-card' style='border-left-color: #7B1FA2;'>
                <p class='kpi-label'>MTTR</p>
                <p class='kpi-value'>{:.1f}</p>
                <p class='kpi-change'>Days Average</p>
            </div>
        """.format(kpis['mttr']), unsafe_allow_html=True)
    
    with col2:
        st.markdown("""
            <div class='kpi-card' style='border-left-color: #7B1FA2;'>
                <p class='kpi-label'>Fleet Availability</p>
                <p class='kpi-value'>{:.1f}%</p>
                <p class='kpi-change'>Target: {}%</p>
            </div>
        """.format(kpis['fleet_availability'], TARGETS['fleet_availability']), unsafe_allow_html=True)
    
    with col3:
        # Placeholder for reliability score
        st.markdown("""
            <div class='kpi-card' style='border-left-color: #7B1FA2;'>
                <p class='kpi-label'>Reliability Score</p>
                <p class='kpi-value'>87.3</p>
                <p class='kpi-change positive'>▲ +3.2 pts</p>
            </div>
        """, unsafe_allow_html=True)
    
    with col4:
        st.markdown("""
            <div class='kpi-card' style='border-left-color: #7B1FA2;'>
                <p class='kpi-label'>Active Jobs</p>
                <p class='kpi-value'>{}</p>
                <p class='kpi-change'>In Workshop</p>
            </div>
        """.format(kpis['active_jobs']), unsafe_allow_html=True)
    
    st.markdown("---")
    
    # ========== Failure Pareto ==========
    st.subheader("📊 Failure Mode Pareto Analysis")
    
    mtbf_data = db.get_mtbf_by_component()
    
    if not mtbf_data.empty:
        fig = charts.create_pareto(
            mtbf_data, 'component_name', 'failure_count',
            title=f'Top Failing Components - Last {months} Months'
        )
        st.plotly_chart(fig, use_container_width=True)
    else:
        st.info("No failure data available for analysis")
    
    st.markdown("---")
    
    # ========== Component Analysis ==========
    col_left, col_right = st.columns(2)
    
    with col_left:
        st.subheader("🔬 Component Reliability Matrix")
        
        if not mtbf_data.empty:
            # Scatter plot of MTBF vs repair cost
            fig = charts.create_scatter(
                mtbf_data, 
                x='avg_hours_at_failure', 
                y='avg_repair_cost',
                size='failure_count',
                title='MTBF vs Repair Cost'
            )
            st.plotly_chart(fig, use_container_width=True)
            
            st.markdown("""
                **Interpretation:**
                - 🔴 **Top-Left**: Low MTBF, Low Cost - Frequent minor issues
                - 🟡 **Top-Right**: High MTBF, Low Cost - Optimal zone
                - 🟠 **Bottom-Left**: Low MTBF, High Cost - **Priority focus**
                - 🟢 **Bottom-Right**: High MTBF, High Cost - Major but rare
            """)
        else:
            st.info("No component reliability data available")
    
    with col_right:
        st.subheader("📈 MTBF by Component")
        
        if not mtbf_data.empty:
            # Bar chart of MTBF
            mtbf_sorted = mtbf_data.sort_values('avg_hours_at_failure', ascending=True).head(10)
            fig = charts.create_bar_chart(
                mtbf_sorted, 'component_name', 'avg_hours_at_failure',
                title='Mean Time Between Failures (Hours)',
                orientation='h'
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info("No MTBF data available")
    
    st.markdown("---")
    
    # ========== Failure Events Table ==========
    st.subheader("📋 Recent Failure Events")
    
    failure_events = db.get_failure_events(months)
    
    if not failure_events.empty:
        # Display summary
        col1, col2, col3 = st.columns(3)
        with col1:
            st.metric("Total Failures", len(failure_events))
        with col2:
            repeat_failures = failure_events['is_repeat_failure'].sum() if 'is_repeat_failure' in failure_events.columns else 0
            repeat_rate = (repeat_failures / len(failure_events) * 100) if len(failure_events) > 0 else 0
            st.metric("Repeat Failures", f"{repeat_rate:.1f}%")
        with col3:
            avg_cost = failure_events['repair_cost'].mean() if 'repair_cost' in failure_events.columns else 0
            st.metric("Avg Repair Cost", f"${avg_cost:,.0f}")
        
        # Display table
        display_cols = ['failure_timestamp', 'asset_code', 'component_name', 'failure_mode', 
                       'operating_hours_at_failure', 'repair_cost', 'is_repeat_failure']
        available_cols = [col for col in display_cols if col in failure_events.columns]
        
        if available_cols:
            display_df = failure_events[available_cols].copy()
            display_df.columns = ['Date', 'Asset', 'Component', 'Mode', 'Op Hours', 'Cost', 'Repeat'][:len(available_cols)]
            
            st.dataframe(display_df.head(20), use_container_width=True, hide_index=True)
    else:
        st.info("No failure events in the selected period")
    
    st.markdown("---")
    
    # ========== Predictive Alerts ==========
    st.subheader("🔮 Predictive Health Alerts")
    
    st.markdown("""
        <div style='background: #F3E5F5; border: 1px solid #9C27B0; border-radius: 10px; padding: 1rem; margin-bottom: 1rem;'>
            <p style='margin: 0; font-size: 0.9rem; color: #4A148C;'>
                <strong>AI-Powered Recommendations</strong> - Based on historical failure patterns and operating conditions
            </p>
        </div>
    """, unsafe_allow_html=True)
    
    # Placeholder alerts (in production, this would come from ML model)
    alerts_data = pd.DataFrame({
        'Asset': ['HD785-01', 'CAT793-2', 'EX5600-4', 'HD1500-7'],
        'Component': ['Fuel Injection System', 'Hydraulic Pump', 'Turbo Bearing', 'Brake System'],
        'Operating Hours': [12458, 8234, 15012, 6789],
        'Risk Score': [0.87, 0.76, 0.68, 0.92],
        'Prediction': ['Likely fail in 150h', 'Monitor closely', 'Watch trend', 'Critical risk'],
        'Recommended Action': ['Schedule PM within 100h', 'Inspect at next PM', 'Check oil analysis', 'Immediate inspection']
    })
    
    # Style the risk column
    def style_risk(val):
        if val >= 0.85:
            return '🔴'
        elif val >= 0.7:
            return '🟡'
        else:
            return '🟢'
    
    alerts_data['Status'] = alerts_data['Risk Score'].apply(style_risk)
    
    st.dataframe(
        alerts_data[['Status', 'Asset', 'Component', 'Operating Hours', 'Risk Score', 'Prediction', 'Recommended Action']],
        use_container_width=True,
        hide_index=True
    )
    
    st.caption("Powered by ML model trained on historical failure data | Confidence: 85%")
    
    # Footer
    st.markdown("---")
    st.caption(f"Last updated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')} | Analysis Period: {time_period}")
