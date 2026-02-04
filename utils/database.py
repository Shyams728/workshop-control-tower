"""
Database Manager for Workshop Control Tower
Handles MySQL connections and data retrieval
"""

import streamlit as st
import pandas as pd
import mysql.connector
from mysql.connector import pooling
from datetime import datetime, timedelta
from typing import Optional, Dict, List, Any
import sys
from pathlib import Path

# Add config to path
sys.path.insert(0, str(Path(__file__).parent.parent))
from config.settings import DB_CONFIG, CACHE_TTL


class DatabaseManager:
    """Manages database connections and queries for Workshop Control Tower"""
    
    _connection_pool = None
    
    def __init__(self):
        """Initialize database manager with connection pool"""
        if DatabaseManager._connection_pool is None:
            try:
                DatabaseManager._connection_pool = pooling.MySQLConnectionPool(
                    pool_name="workshop_pool",
                    pool_size=5,
                    pool_reset_session=True,
                    **DB_CONFIG
                )
            except mysql.connector.Error as e:
                st.error(f"Database connection error: {e}")
                DatabaseManager._connection_pool = None
    
    def get_connection(self):
        """Get a connection from the pool"""
        if DatabaseManager._connection_pool:
            try:
                return DatabaseManager._connection_pool.get_connection()
            except mysql.connector.Error as e:
                st.error(f"Failed to get connection: {e}")
                return None
        return None
    
    def get_dataframe(self, query: str, params: tuple = None) -> pd.DataFrame:
        """Execute query and return results as DataFrame"""
        conn = self.get_connection()
        if conn is None:
            return pd.DataFrame()
        
        try:
            df = pd.read_sql(query, conn, params=params)
            return df
        except Exception as e:
            st.error(f"Query error: {e}")
            return pd.DataFrame()
        finally:
            conn.close()
    
    def execute_query(self, query: str, params: tuple = None) -> bool:
        """Execute a query without returning results"""
        conn = self.get_connection()
        if conn is None:
            return False
        
        try:
            cursor = conn.cursor()
            cursor.execute(query, params)
            conn.commit()
            return True
        except Exception as e:
            st.error(f"Execution error: {e}")
            return False
        finally:
            conn.close()
    
    # ========== Active Jobs Queries ==========
    
    @st.cache_data(ttl=CACHE_TTL['realtime'])
    def get_active_jobs(_self) -> pd.DataFrame:
        """Get all active jobs with current state"""
        query = """
        SELECT 
            j.job_id,
            j.job_number,
            j.priority,
            j.job_type,
            j.job_status,
            j.received_date,
            j.promised_date,
            j.current_state_id,
            ws.state_name as current_state,
            ws.state_order,
            a.asset_code,
            a.serial_number,
            mm.model_name,
            mc.category_name,
            c.customer_name,
            b.bay_name,
            TIMESTAMPDIFF(HOUR, j.received_date, NOW()) as hours_in_workshop
        FROM job j
        LEFT JOIN workshop_state ws ON j.current_state_id = ws.state_id
        LEFT JOIN asset a ON j.asset_id = a.asset_id
        LEFT JOIN machine_model mm ON a.model_id = mm.model_id
        LEFT JOIN machine_category mc ON mm.category_id = mc.category_id
        LEFT JOIN customer c ON j.customer_id = c.customer_id
        LEFT JOIN bay b ON j.bay_id = b.bay_id
        WHERE j.job_status = 'Active'
        ORDER BY 
            FIELD(j.priority, 'Emergency', 'High', 'Normal', 'Low'),
            j.received_date ASC
        """
        return _self.get_dataframe(query)
    
    @st.cache_data(ttl=CACHE_TTL['realtime'])
    def get_jobs_by_state(_self) -> pd.DataFrame:
        """Get job counts by state"""
        query = """
        SELECT 
            ws.state_id,
            ws.state_name,
            ws.state_order,
            ws.sla_hours,
            ws.color_code,
            COUNT(j.job_id) as job_count,
            SUM(CASE WHEN j.priority = 'Emergency' THEN 1 ELSE 0 END) as emergency_count,
            AVG(TIMESTAMPDIFF(HOUR, 
                (SELECT MAX(jsl.change_timestamp) 
                 FROM job_state_log jsl 
                 WHERE jsl.job_id = j.job_id AND jsl.to_state_id = j.current_state_id),
                NOW())) as avg_hours_in_state
        FROM workshop_state ws
        LEFT JOIN job j ON ws.state_id = j.current_state_id AND j.job_status = 'Active'
        WHERE ws.is_terminal = 0
        GROUP BY ws.state_id, ws.state_name, ws.state_order, ws.sla_hours, ws.color_code
        ORDER BY ws.state_order
        """
        return _self.get_dataframe(query)
    
    # ========== State Flow Queries ==========
    
    @st.cache_data(ttl=CACHE_TTL['dashboard'])
    def get_state_flow(_self, days: int = 30) -> pd.DataFrame:
        """Get state transitions for Sankey diagram"""
        query = """
        SELECT 
            ws_from.state_name as from_state,
            ws_to.state_name as to_state,
            COUNT(*) as transition_count,
            AVG(jsl.state_hours) as avg_hours
        FROM job_state_log jsl
        JOIN workshop_state ws_from ON jsl.from_state_id = ws_from.state_id
        JOIN workshop_state ws_to ON jsl.to_state_id = ws_to.state_id
        WHERE jsl.change_timestamp >= DATE_SUB(NOW(), INTERVAL %s DAY)
        GROUP BY ws_from.state_name, ws_to.state_name
        ORDER BY transition_count DESC
        """
        return _self.get_dataframe(query, (days,))
    
    @st.cache_data(ttl=CACHE_TTL['realtime'])
    def get_state_aging(_self) -> pd.DataFrame:
        """Get state aging breakdown for heatmap"""
        query = """
        SELECT 
            ws.state_name,
            ws.state_order,
            SUM(CASE WHEN hours_in_state < 24 THEN 1 ELSE 0 END) as under_24h,
            SUM(CASE WHEN hours_in_state >= 24 AND hours_in_state < 48 THEN 1 ELSE 0 END) as h_24_48,
            SUM(CASE WHEN hours_in_state >= 48 AND hours_in_state < 72 THEN 1 ELSE 0 END) as h_48_72,
            SUM(CASE WHEN hours_in_state >= 72 AND hours_in_state < 168 THEN 1 ELSE 0 END) as h_72_plus,
            SUM(CASE WHEN hours_in_state >= 168 THEN 1 ELSE 0 END) as over_1_week,
            COUNT(*) as total,
            AVG(hours_in_state) as avg_hours
        FROM (
            SELECT 
                j.job_id,
                j.current_state_id,
                TIMESTAMPDIFF(HOUR, 
                    (SELECT MAX(jsl.change_timestamp) 
                     FROM job_state_log jsl 
                     WHERE jsl.job_id = j.job_id AND jsl.to_state_id = j.current_state_id),
                    NOW()) as hours_in_state
            FROM job j
            WHERE j.job_status = 'Active'
        ) job_hours
        JOIN workshop_state ws ON job_hours.current_state_id = ws.state_id
        GROUP BY ws.state_name, ws.state_order
        ORDER BY ws.state_order
        """
        return _self.get_dataframe(query)
    
    # ========== KPI Queries ==========
    
    @st.cache_data(ttl=CACHE_TTL['dashboard'])
    def get_executive_kpis(_self) -> Dict[str, Any]:
        """Get executive dashboard KPIs"""
        # Active Jobs Count
        active_query = "SELECT COUNT(*) as count FROM job WHERE job_status = 'Active'"
        active_df = _self.get_dataframe(active_query)
        active_jobs = active_df['count'].iloc[0] if not active_df.empty else 0
        
        # MTTR (Mean Time To Repair) in days
        mttr_query = """
        SELECT AVG(TIMESTAMPDIFF(HOUR, received_date, actual_dispatch_date)/24) as mttr
        FROM job 
        WHERE job_status = 'Completed' 
        AND actual_dispatch_date >= DATE_SUB(NOW(), INTERVAL 90 DAY)
        """
        mttr_df = _self.get_dataframe(mttr_query)
        mttr = round(mttr_df['mttr'].iloc[0], 1) if not mttr_df.empty and mttr_df['mttr'].iloc[0] else 0
        
        # Fleet Availability
        availability_query = """
        SELECT 
            (1 - (COUNT(DISTINCT CASE WHEN j.job_status = 'Active' THEN a.asset_id END) / 
                  NULLIF(COUNT(DISTINCT a.asset_id), 0))) * 100 as availability
        FROM asset a
        LEFT JOIN job j ON a.asset_id = j.asset_id AND j.job_status = 'Active'
        WHERE a.status = 'Active'
        """
        avail_df = _self.get_dataframe(availability_query)
        availability = round(avail_df['availability'].iloc[0], 1) if not avail_df.empty and avail_df['availability'].iloc[0] else 0
        
        # YTD Cost
        cost_query = """
        SELECT SUM(jc.actual_cost) as ytd_cost
        FROM job_cost jc
        JOIN dim_date d ON jc.cost_date_key = d.date_key
        WHERE d.year = YEAR(NOW())
        """
        cost_df = _self.get_dataframe(cost_query)
        ytd_cost = cost_df['ytd_cost'].iloc[0] if not cost_df.empty and cost_df['ytd_cost'].iloc[0] else 0
        
        return {
            'active_jobs': active_jobs,
            'mttr': mttr,
            'fleet_availability': availability,
            'ytd_cost': ytd_cost
        }
    
    # ========== Cost Queries ==========
    
    @st.cache_data(ttl=CACHE_TTL['dashboard'])
    def get_cost_breakdown(_self, year: int = None) -> pd.DataFrame:
        """Get cost breakdown by category"""
        if year is None:
            year = datetime.now().year
        
        query = """
        SELECT 
            jc.cost_category,
            SUM(jc.budgeted_cost) as budgeted,
            SUM(jc.actual_cost) as actual,
            SUM(jc.cost_variance) as variance
        FROM job_cost jc
        JOIN dim_date d ON jc.cost_date_key = d.date_key
        WHERE d.year = %s
        GROUP BY jc.cost_category
        ORDER BY actual DESC
        """
        return _self.get_dataframe(query, (year,))
    
    @st.cache_data(ttl=CACHE_TTL['dashboard'])
    def get_cost_trend(_self, months: int = 12) -> pd.DataFrame:
        """Get monthly cost trend"""
        query = """
        SELECT 
            DATE_FORMAT(d.full_date, '%%Y-%%m') as month,
            SUM(jc.actual_cost) as actual_cost,
            SUM(jc.budgeted_cost) as budgeted_cost
        FROM job_cost jc
        JOIN dim_date d ON jc.cost_date_key = d.date_key
        WHERE d.full_date >= DATE_SUB(NOW(), INTERVAL %s MONTH)
        GROUP BY DATE_FORMAT(d.full_date, '%%Y-%%m')
        ORDER BY month
        """
        return _self.get_dataframe(query, (months,))
    
    # ========== Reliability Queries ==========
    
    @st.cache_data(ttl=CACHE_TTL['dashboard'])
    def get_failure_events(_self, months: int = 24) -> pd.DataFrame:
        """Get failure events for reliability analysis"""
        query = """
        SELECT 
            fe.failure_id,
            fe.failure_timestamp,
            fe.failure_mode,
            fe.operating_hours_at_failure,
            fe.repair_cost,
            fe.is_repeat_failure,
            a.asset_code,
            c.component_name,
            sa.sub_assembly_name,
            asm.assembly_name
        FROM failure_event fe
        JOIN asset a ON fe.asset_id = a.asset_id
        JOIN component c ON fe.component_id = c.component_id
        LEFT JOIN sub_assembly sa ON c.sub_assembly_id = sa.sub_assembly_id
        LEFT JOIN assembly asm ON sa.assembly_id = asm.assembly_id
        WHERE fe.failure_timestamp >= DATE_SUB(NOW(), INTERVAL %s MONTH)
        ORDER BY fe.failure_timestamp DESC
        """
        return _self.get_dataframe(query, (months,))
    
    @st.cache_data(ttl=CACHE_TTL['dashboard'])
    def get_mtbf_by_component(_self) -> pd.DataFrame:
        """Get MTBF by component"""
        query = """
        SELECT 
            c.component_name,
            COUNT(fe.failure_id) as failure_count,
            AVG(fe.operating_hours_at_failure) as avg_hours_at_failure,
            c.mtbf_hours as expected_mtbf,
            AVG(fe.repair_cost) as avg_repair_cost
        FROM component c
        LEFT JOIN failure_event fe ON c.component_id = fe.component_id
        GROUP BY c.component_id, c.component_name, c.mtbf_hours
        HAVING failure_count > 0
        ORDER BY failure_count DESC
        LIMIT 20
        """
        return _self.get_dataframe(query)
    
    # ========== Bay Utilization ==========
    
    @st.cache_data(ttl=CACHE_TTL['realtime'])
    def get_bay_utilization(_self) -> pd.DataFrame:
        """Get bay utilization"""
        query = """
        SELECT 
            b.bay_id,
            b.bay_name,
            b.bay_type,
            b.capacity_hours_per_day,
            COUNT(j.job_id) as active_jobs,
            b.capacity_hours_per_day * 0.85 as target_hours,
            COALESCE(SUM(
                CASE WHEN j.job_status = 'Active' 
                THEN TIMESTAMPDIFF(HOUR, j.received_date, NOW()) 
                ELSE 0 END
            ) / NULLIF(b.capacity_hours_per_day, 0) * 100, 0) as utilization_pct
        FROM bay b
        LEFT JOIN job j ON b.bay_id = j.bay_id AND j.job_status = 'Active'
        GROUP BY b.bay_id, b.bay_name, b.bay_type, b.capacity_hours_per_day
        ORDER BY b.bay_name
        """
        return _self.get_dataframe(query)
    
    # ========== Throughput Queries ==========
    
    @st.cache_data(ttl=CACHE_TTL['dashboard'])
    def get_throughput_trend(_self, months: int = 6) -> pd.DataFrame:
        """Get workshop throughput trend"""
        query = """
        SELECT 
            DATE_FORMAT(date_col, '%%Y-%%m') as month,
            SUM(intake) as intake,
            SUM(dispatch) as dispatch,
            SUM(wip) as wip
        FROM (
            SELECT received_date as date_col, 1 as intake, 0 as dispatch, 0 as wip
            FROM job WHERE received_date >= DATE_SUB(NOW(), INTERVAL %s MONTH)
            UNION ALL
            SELECT actual_dispatch_date, 0, 1, 0
            FROM job WHERE actual_dispatch_date >= DATE_SUB(NOW(), INTERVAL %s MONTH) AND job_status = 'Completed'
        ) combined
        GROUP BY DATE_FORMAT(date_col, '%%Y-%%m')
        ORDER BY month
        """
        result = _self.get_dataframe(query, (months, months))
        
        # Add WIP calculation
        if not result.empty:
            result['wip'] = result['intake'].cumsum() - result['dispatch'].cumsum()
        
        return result
    
    # ========== TAT Analysis ==========
    
    @st.cache_data(ttl=CACHE_TTL['dashboard'])
    def get_tat_trend(_self, months: int = 12) -> pd.DataFrame:
        """Get TAT trend over time"""
        query = """
        SELECT 
            DATE_FORMAT(actual_dispatch_date, '%%Y-%%m') as month,
            AVG(TIMESTAMPDIFF(HOUR, received_date, actual_dispatch_date)/24) as avg_tat,
            COUNT(*) as job_count
        FROM job
        WHERE job_status = 'Completed'
        AND actual_dispatch_date >= DATE_SUB(NOW(), INTERVAL %s MONTH)
        GROUP BY DATE_FORMAT(actual_dispatch_date, '%%Y-%%m')
        ORDER BY month
        """
        return _self.get_dataframe(query, (months,))
    
    # ========== Employee/Auth Queries ==========
    
    def get_employee_by_code(self, employee_code: str) -> Optional[Dict]:
        """Get employee by code for authentication"""
        query = """
        SELECT 
            e.employee_id,
            e.employee_code,
            e.first_name,
            e.last_name,
            e.email,
            r.role_name,
            r.can_approve_estimates,
            r.can_close_jobs,
            r.can_modify_costs
        FROM employee e
        JOIN role r ON e.role_id = r.role_id
        WHERE e.employee_code = %s AND e.is_active = 1
        """
        df = self.get_dataframe(query, (employee_code,))
        if not df.empty:
            return df.iloc[0].to_dict()
        return None
    
    # ========== Test Connection ==========
    
    def test_connection(self) -> bool:
        """Test database connection"""
        conn = self.get_connection()
        if conn:
            conn.close()
            return True
        return False
