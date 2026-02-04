-- ============================================================================
-- WORKSHOP CONTROL TOWER - DATA FIXES
-- Shifts sample data to 2026 and fixes missing dates for KPIs
-- ============================================================================

USE workshop;

-- 1. FIX COMPLETED JOBS (MTTR CALCULATION)
-- Update timestamps to 2026 and ensure actual_dispatch_date is set

UPDATE job 
SET received_date = '2026-01-05 08:30:00',
    actual_dispatch_date = '2026-01-10 16:00:00',
    current_state_id = 14, -- Closure
    job_status = 'Completed'
WHERE job_id = 10001;

UPDATE job 
SET received_date = '2026-01-12 09:00:00',
    actual_dispatch_date = '2026-01-15 14:30:00',
    current_state_id = 14,
    job_status = 'Completed'
WHERE job_id = 10002;

UPDATE job 
SET received_date = '2026-01-20 07:00:00',
    actual_dispatch_date = '2026-01-22 11:00:00',
    current_state_id = 14,
    job_status = 'Completed'
WHERE job_id = 10003;

-- 2. FIX ACTIVE JOBS (AGING & FLOW)
-- Bring active jobs to Feb 2026

UPDATE job 
SET received_date = '2026-02-01 10:00:00'
WHERE job_id = 10010; -- Emergency

UPDATE job 
SET received_date = '2026-01-28 08:00:00'
WHERE job_id = 10012; -- Rework

UPDATE job 
SET received_date = '2026-02-02 09:30:00'
WHERE job_id = 10013; -- Active

UPDATE job 
SET received_date = '2026-02-03 11:30:00'
WHERE job_id = 10014; -- Active

UPDATE job 
SET received_date = '2026-02-04 08:00:00'
WHERE job_id = 10020; -- Active

-- 3. FIX JOB COSTS (YTD COST CALCULATION)
-- Update cost_date_key to 2026 dates (Format YYYYMMDD)

-- Shift 2024-11 costs to 2026-01
UPDATE job_cost 
SET cost_date_key = REPLACE(CAST(cost_date_key AS CHAR), '202411', '202601')
WHERE CAST(cost_date_key AS CHAR) LIKE '202411%';

-- Shift 2024-12 costs to 2026-02
UPDATE job_cost 
SET cost_date_key = REPLACE(CAST(cost_date_key AS CHAR), '202412', '202602')
WHERE CAST(cost_date_key AS CHAR) LIKE '202412%';

-- Ensure we didn't break foreign keys (dates must exist in dim_date)
-- (We verified dim_date covers 2023-2026)

-- 4. VERIFY DATA
SELECT job_id, received_date, actual_dispatch_date FROM job WHERE job_status = 'Completed';
SELECT SUM(actual_cost) as ytd_cost_verification FROM job_cost WHERE CAST(cost_date_key AS CHAR) LIKE '2026%';
