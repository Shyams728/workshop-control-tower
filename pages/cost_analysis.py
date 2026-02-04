"""
Cost Analysis Dashboard - Financial Performance
Target Audience: Finance, Management
"""

import streamlit as st
import pandas as pd
from datetime import datetime
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))
from utils.database import DatabaseManager
from utils.charts import ChartBuilder
from config.settings import COLORS


def show():
    """Display the Cost Analysis Dashboard"""
    
    # Header
    st.markdown("""
        <div style='background: linear-gradient(90deg, #F57C00 0%, #E65100 100%); 
                    padding: 1.5rem; border-radius: 10px; margin-bottom: 1.5rem;'>
            <h1 style='color: white; margin: 0;'>💰 Cost Analysis Dashboard</h1>
            <p style='color: rgba(255,255,255,0.8); margin: 0.5rem 0 0 0;'>
                Financial Performance & Variance Analysis
            </p>
        </div>
    """, unsafe_allow_html=True)
    
    # Initialize
    db = DatabaseManager()
    charts = ChartBuilder()
    
    # Filters
    col_filter1, col_filter2 = st.columns(2)
    with col_filter1:
        current_year = datetime.now().year
        year_options = list(range(current_year, current_year - 3, -1))
        selected_year = st.selectbox("Fiscal Year", year_options)
    with col_filter2:
        st.write("")
        if st.button("🔄 Refresh Data", type="primary"):
            st.cache_data.clear()
            st.rerun()
    
    st.markdown("---")
    
    # Get cost data
    cost_breakdown = db.get_cost_breakdown(selected_year)
    cost_trend = db.get_cost_trend()
    kpis = db.get_executive_kpis()
    
    # ========== KPI Cards ==========
    if not cost_breakdown.empty:
        total_budget = cost_breakdown['budgeted'].sum()
        total_actual = cost_breakdown['actual'].sum()
        total_variance = cost_breakdown['variance'].sum()
        variance_pct = (total_variance / total_budget * 100) if total_budget > 0 else 0
    else:
        total_budget = 0
        total_actual = kpis['ytd_cost']
        total_variance = 0
        variance_pct = 0
    
    col1, col2, col3, col4 = st.columns(4)
    
    with col1:
        st.markdown("""
            <div class='kpi-card' style='border-left-color: #F57C00;'>
                <p class='kpi-label'>Total Budget</p>
                <p class='kpi-value' style='font-size: 1.6rem;'>${:,.0f}</p>
                <p class='kpi-change'>FY {}</p>
            </div>
        """.format(total_budget, selected_year), unsafe_allow_html=True)
    
    with col2:
        st.markdown("""
            <div class='kpi-card' style='border-left-color: #F57C00;'>
                <p class='kpi-label'>Actual Spend</p>
                <p class='kpi-value' style='font-size: 1.6rem;'>${:,.0f}</p>
                <p class='kpi-change'>Year to Date</p>
            </div>
        """.format(total_actual), unsafe_allow_html=True)
    
    with col3:
        variance_color = 'positive' if total_variance <= 0 else 'negative'
        variance_sign = '+' if total_variance > 0 else ''
        st.markdown("""
            <div class='kpi-card' style='border-left-color: #F57C00;'>
                <p class='kpi-label'>Variance</p>
                <p class='kpi-value' style='font-size: 1.6rem;'>{}{:,.0f}</p>
                <p class='kpi-change {}'>{:.1f}% vs Budget</p>
            </div>
        """.format(variance_sign, total_variance, variance_color, variance_pct), unsafe_allow_html=True)
    
    with col4:
        st.markdown("""
            <div class='kpi-card' style='border-left-color: #F57C00;'>
                <p class='kpi-label'>Active Jobs</p>
                <p class='kpi-value' style='font-size: 1.6rem;'>{}</p>
                <p class='kpi-change'>In Workshop</p>
            </div>
        """.format(kpis['active_jobs']), unsafe_allow_html=True)
    
    st.markdown("---")
    
    # ========== Cost Waterfall ==========
    st.subheader("📊 Budget to Actual Waterfall")
    
    if not cost_breakdown.empty:
        # Create waterfall data
        categories = ['Budget'] + cost_breakdown['cost_category'].tolist() + ['Actual']
        variances = cost_breakdown['variance'].tolist()
        values = [total_budget] + variances + [total_actual]
        
        fig = charts.create_waterfall(categories, values, f"FY {selected_year} Cost Bridge")
        st.plotly_chart(fig, use_container_width=True)
    else:
        st.info("No cost breakdown data available")
    
    st.markdown("---")
    
    # ========== Cost Analysis Row ==========
    col_left, col_right = st.columns(2)
    
    with col_left:
        st.subheader("🍩 Cost by Category")
        
        if not cost_breakdown.empty:
            fig = charts.create_pie_chart(
                cost_breakdown, 'cost_category', 'actual',
                title='Actual Cost Distribution'
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info("No category data available")
    
    with col_right:
        st.subheader("📈 Monthly Cost Trend")
        
        if not cost_trend.empty:
            fig = charts.create_multi_line_chart(
                cost_trend, 'month', ['actual_cost', 'budgeted_cost'],
                title='Budget vs Actual by Month',
                colors=[COLORS['danger'], COLORS['primary']]
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info("No trend data available")
    
    st.markdown("---")
    
    # ========== Variance Analysis Table ==========
    st.subheader("📋 Detailed Variance Analysis")
    
    if not cost_breakdown.empty:
        variance_df = cost_breakdown.copy()
        variance_df['variance_pct'] = (variance_df['variance'] / variance_df['budgeted'] * 100).round(1)
        variance_df = variance_df.sort_values('variance', ascending=False)
        
        # Format for display
        display_df = variance_df.copy()
        display_df['budgeted'] = display_df['budgeted'].apply(lambda x: f"${x:,.0f}")
        display_df['actual'] = display_df['actual'].apply(lambda x: f"${x:,.0f}")
        display_df['variance'] = display_df['variance'].apply(lambda x: f"${x:+,.0f}")
        display_df['variance_pct'] = display_df['variance_pct'].apply(lambda x: f"{x:+.1f}%")
        
        display_df.columns = ['Category', 'Budget', 'Actual', 'Variance', 'Variance %']
        
        st.dataframe(display_df, use_container_width=True, hide_index=True)
        
        # Insights
        st.markdown("#### 📌 Key Insights")
        
        # Find biggest overspend
        if len(variance_df) > 0:
            biggest_overspend = variance_df[variance_df['variance'] > 0].head(1)
            biggest_savings = variance_df[variance_df['variance'] < 0].head(1)
            
            col1, col2 = st.columns(2)
            
            with col1:
                if not biggest_overspend.empty:
                    cat = biggest_overspend.iloc[0]['cost_category']
                    val = biggest_overspend.iloc[0]['variance']
                    st.error(f"🔴 **Highest Overspend:** {cat} (${val:,.0f} over budget)")
                else:
                    st.success("✅ No categories over budget")
            
            with col2:
                if not biggest_savings.empty:
                    cat = biggest_savings.iloc[0]['cost_category']
                    val = abs(biggest_savings.iloc[0]['variance'])
                    st.success(f"🟢 **Best Savings:** {cat} (${val:,.0f} under budget)")
    else:
        st.info("No variance data available")
    
    st.markdown("---")
    
    # ========== Rework Costs ==========
    st.subheader("🔄 Rework Cost Analysis")
    
    col1, col2 = st.columns([2, 1])
    
    with col1:
        st.markdown("""
            Rework costs represent additional expenses incurred when jobs require re-processing
            due to quality issues or incomplete work.
        """)
        
        # Placeholder rework data
        rework_data = pd.DataFrame({
            'Month': ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
            'Rework Cost': [15000, 18000, 12000, 22000, 16000, 14000],
            'Total Cost': [150000, 165000, 145000, 180000, 160000, 155000]
        })
        rework_data['Rework %'] = (rework_data['Rework Cost'] / rework_data['Total Cost'] * 100).round(1)
        
        fig = charts.create_bar_chart(rework_data, 'Month', 'Rework Cost', 
                                     title='Monthly Rework Costs')
        st.plotly_chart(fig, use_container_width=True)
    
    with col2:
        avg_rework_pct = rework_data['Rework %'].mean()
        st.markdown(f"""
            <div style='background: #FFF3E0; border-radius: 10px; padding: 1rem; text-align: center;'>
                <p style='margin: 0; font-size: 0.9rem; color: #666;'>Avg Rework Rate</p>
                <p style='margin: 0.5rem 0; font-size: 2rem; font-weight: bold; color: #E65100;'>{avg_rework_pct:.1f}%</p>
                <p style='margin: 0; font-size: 0.8rem; color: #888;'>Target: <5%</p>
            </div>
        """, unsafe_allow_html=True)
        
        st.markdown("<br>", unsafe_allow_html=True)
        
        total_rework = rework_data['Rework Cost'].sum()
        st.markdown(f"""
            <div style='background: #FFEBEE; border-radius: 10px; padding: 1rem; text-align: center;'>
                <p style='margin: 0; font-size: 0.9rem; color: #666;'>YTD Rework Cost</p>
                <p style='margin: 0.5rem 0; font-size: 1.5rem; font-weight: bold; color: #C62828;'>${total_rework:,.0f}</p>
            </div>
        """, unsafe_allow_html=True)
    
    # Footer
    st.markdown("---")
    st.caption(f"Last updated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')} | Fiscal Year: {selected_year}")
