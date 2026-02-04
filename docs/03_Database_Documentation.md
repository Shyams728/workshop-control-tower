# Workshop Control Tower - Database Documentation
## Complete Data Dictionary and Schema Guide

---

## TABLE OF CONTENTS
1. Database Overview
2. Table Catalog (40+ tables)
3. Relationship Diagram (text-based)
4. Key Constraints and Indexes
5. Sample Queries for Common Use Cases
6. Data Volume Estimates
7. Maintenance Procedures

---

## 1. DATABASE OVERVIEW

### Purpose
This database supports a comprehensive Workshop Control Tower system for mining machinery maintenance operations, enabling:
- 14-state job lifecycle management
- 5-level asset hierarchy tracking
- Real-time cost and performance analysis
- Failure intelligence and predictive maintenance
- Complete audit trail and compliance

### Technology Stack
- **Database**: SQL Server 2016+ / PostgreSQL 12+
- **BI Tool**: Power BI (DirectQuery or Import mode)
- **Integration**: SAP PM/MM via APIs
- **Size**: ~10-50GB (depending on history retention)

### Key Design Principles
- Star schema optimized for analytics
- Audit trails on all transactions
- Support for parallel workflow
- Flexible for future extensions
- SAP integration ready

---

## 2. TABLE CATALOG

### MASTER DATA TABLES (18 tables)

#### Organization & People

**workshop**
- **Purpose**: Physical workshop/facility master
- **Key Fields**: workshop_id (PK), workshop_code, workshop_name, location, region
- **Rows Expected**: 3-10
- **Relationships**: Parent of `bay`
- **Notes**: Supports multi-site operations

**bay**
- **Purpose**: Work centers within workshops (Engine Bay, Hydraulic Bay, etc.)
- **Key Fields**: bay_id (PK), workshop_id (FK), bay_code, bay_type, capacity_hours_per_day
- **Rows Expected**: 10-50 per workshop
- **Relationships**: Parent of jobs, employees assigned to bays
- **Notes**: Includes clean room specification for ISO compliance

**role**
- **Purpose**: Job roles and permission levels
- **Key Fields**: role_id (PK), role_code, role_name, role_level, hourly_rate
- **Rows Expected**: 10-20
- **Relationships**: Parent of `employee`
- **Special Fields**: can_approve_estimates, can_close_jobs, can_modify_costs (permissions)

**employee**
- **Purpose**: Workforce master data
- **Key Fields**: employee_id (PK), employee_code, first_name, last_name, email, role_id (FK)
- **Rows Expected**: 20-500
- **Relationships**: Linked to jobs, state logs, approvals
- **Notes**: Includes skill level, certifications, hourly rates

**customer**
- **Purpose**: Internal and external customers
- **Key Fields**: customer_id (PK), customer_code, customer_name, customer_type
- **Rows Expected**: 5-100
- **Relationships**: Linked to assets and jobs
- **Notes**: Supports internal fleet and external contract work

**vendor**
- **Purpose**: Parts suppliers and service providers
- **Key Fields**: vendor_id (PK), vendor_code, vendor_name, vendor_type, quality_rating
- **Rows Expected**: 10-100
- **Relationships**: Linked to SKUs (preferred supplier), vendor jobs
- **Notes**: Tracks lead times, quality ratings, on-time delivery

---

#### Asset Hierarchy (5-Level)

**machine_category** (Level 1)
- **Purpose**: Top-level equipment categories
- **Key Fields**: category_id (PK), category_code, category_name
- **Examples**: Dump Trucks, Excavators, Loaders
- **Rows Expected**: 5-15
- **Relationships**: Parent of `machine_model`

**machine_model** (Level 2)
- **Purpose**: Specific makes and models
- **Key Fields**: model_id (PK), category_id (FK), manufacturer, model_code, model_name
- **Examples**: CAT 777D, Komatsu HD785-7
- **Rows Expected**: 20-100
- **Relationships**: Parent of `asset`, `assembly`
- **Special Fields**: estimated_mtbf_hours, replacement_value

**asset** (Level 3)
- **Purpose**: Individual equipment units (serialized)
- **Key Fields**: asset_id (PK), model_id (FK), serial_number, current_operating_hours
- **Examples**: Truck 777D-01 (Serial: CAT777D-00123)
- **Rows Expected**: 50-500
- **Relationships**: Central to jobs and failure events
- **Notes**: Tracks status, operating hours, criticality rating

**assembly** (Level 4)
- **Purpose**: Major systems within machines
- **Key Fields**: assembly_id (PK), model_id (FK), assembly_code, assembly_name
- **Examples**: Engine Assembly, Hydraulic System, Transmission
- **Rows Expected**: 50-200
- **Relationships**: Parent of `sub_assembly`, linked to inspections
- **Special Fields**: rebuild_interval_hours, average_rebuild_cost

**sub_assembly** (Level 4.5)
- **Purpose**: Sub-systems within assemblies
- **Key Fields**: sub_assembly_id (PK), assembly_id (FK), sub_assembly_code
- **Examples**: Fuel System, Cooling System, Turbocharger System
- **Rows Expected**: 100-500
- **Relationships**: Parent of `component`

**component** (Level 5)
- **Purpose**: Individual components that can fail
- **Key Fields**: component_id (PK), sub_assembly_id (FK), mtbf_hours, mttr_hours
- **Examples**: Fuel Injection Pump, Turbocharger, Hydraulic Pump
- **Rows Expected**: 500-5000
- **Relationships**: Parent of `sku`, linked to failures and inspections
- **Special Fields**: failure_probability, criticality_rating

**sku**
- **Purpose**: Stocked parts and consumables
- **Key Fields**: sku_id (PK), component_id (FK), sku_code, part_number, unit_cost
- **Examples**: SKU-PL-001 (Plunger and Barrel)
- **Rows Expected**: 5000-50000
- **Relationships**: Linked to estimates, costs, inventory movements
- **Special Fields**: current_stock_qty, min/max stock levels, lead_time_days

---

#### Workflow & Standards

**workshop_state**
- **Purpose**: Defines the 14-state lifecycle
- **Key Fields**: state_id (PK), state_code, state_name, state_order, sla_hours
- **Examples**: NOTIFIED, DIAGNOSIS, REPAIR, QA_TEST, DISPATCH
- **Rows Expected**: 14 (fixed)
- **Relationships**: Parent of state transitions, job current state
- **Special Fields**: is_terminal, is_rework_state, color_code (for UI)

**workshop_state_transition**
- **Purpose**: Allowed state transitions (workflow rules)
- **Key Fields**: transition_id (PK), from_state_id (FK), to_state_id (FK)
- **Rows Expected**: 16-20
- **Relationships**: Enforces workflow logic
- **Special Fields**: allowed_role_id, requires_approval, requires_parts

**sop**
- **Purpose**: Standard Operating Procedures master
- **Key Fields**: sop_id (PK), sop_code, sop_title, workflow_state_id (FK)
- **Examples**: SOP-ENG-012 - Injector Pump Assembly
- **Rows Expected**: 100-500
- **Relationships**: Parent of `sop_step`, linked to executions
- **Special Fields**: is_mandatory, requires_certification

**sop_step**
- **Purpose**: Individual steps within SOPs (checklists)
- **Key Fields**: step_id (PK), sop_id (FK), step_number, step_description
- **Rows Expected**: 500-5000
- **Relationships**: Linked to step executions
- **Special Fields**: is_mandatory, requires_photo, measurement_spec

**instrument**
- **Purpose**: Tools and measuring instruments
- **Key Fields**: instrument_id (PK), instrument_code, instrument_type
- **Examples**: Torque Wrench, Hydraulic Test Bench, Micrometer
- **Rows Expected**: 50-500
- **Relationships**: Linked to calibration records
- **Special Fields**: calibration_required, next_calibration_due

---

#### Time Dimension

**dim_date**
- **Purpose**: Complete date dimension for time intelligence
- **Key Fields**: date_key (PK - YYYYMMDD), full_date, year, month, week
- **Rows Expected**: 2192 (6 years of daily data)
- **Relationships**: Linked to all fact tables via date_key
- **Special Fields**: is_weekend, is_holiday, fiscal_year, fiscal_quarter
- **Notes**: CRITICAL for Power BI time intelligence functions

---

### TRANSACTION TABLES (15+ tables)

#### Job Management

**job**
- **Purpose**: Work order header (central transaction table)
- **Key Fields**: job_id (PK), job_number, asset_id (FK), current_state_id (FK)
- **Rows Expected**: 10000-100000+ annually
- **Relationships**: Parent of all job transactions
- **Special Fields**: priority, job_type, sap_order_number, promised_date
- **Notes**: This is the heart of the system

**job_received_item**
- **Purpose**: Items received with job (initial inventory)
- **Key Fields**: item_id (PK), job_id (FK), item_name, condition_description
- **Rows Expected**: 1-10 per job
- **Relationships**: Child of `job`

**job_state_log** (CRITICAL FACT TABLE)
- **Purpose**: Every state transition for every job (audit trail + analytics)
- **Key Fields**: log_id (PK), job_id (FK), from_state_id, to_state_id, change_timestamp
- **Rows Expected**: 14 per job average = 140K-1.4M annually
- **Relationships**: Linked to jobs, states, employees, bays, dates
- **Special Fields**: state_hours (time in state), labor_hours_logged, is_sla_breach
- **Notes**: PRIMARY FACT TABLE for TAT and bottleneck analysis

**job_task**
- **Purpose**: Parallel tasks within a job (e.g., cleaning + machining)
- **Key Fields**: task_id (PK), job_id (FK), task_type, task_status
- **Rows Expected**: 0-10 per job
- **Relationships**: Child of `job`
- **Notes**: Supports complex jobs with parallel workflows

---

#### Inspection & Estimation

**inspection**
- **Purpose**: Inspection records (initial, detailed, final, QA)
- **Key Fields**: inspection_id (PK), job_id (FK), inspection_type, inspection_date
- **Rows Expected**: 2-4 per job
- **Relationships**: Linked to jobs, assemblies, employees
- **Special Fields**: severity, recommendation, photo_url

**inspection_failure_map**
- **Purpose**: Links inspections to specific component failures
- **Key Fields**: map_id (PK), inspection_id (FK), component_id (FK)
- **Rows Expected**: 1-10 per inspection
- **Relationships**: Bridge table between inspections and components
- **Special Fields**: failure_mode, estimated_repair_cost

**estimate**
- **Purpose**: Cost estimates (provisional and final)
- **Key Fields**: estimate_id (PK), job_id (FK), estimate_type, total_cost
- **Rows Expected**: 1-3 per job
- **Relationships**: Parent of `estimate_line`
- **Special Fields**: is_approved, contingency_pct, revision_number

**estimate_line**
- **Purpose**: Line items in estimates
- **Key Fields**: line_id (PK), estimate_id (FK), line_type, sku_id (FK)
- **Rows Expected**: 5-50 per estimate
- **Relationships**: Child of `estimate`, linked to SKUs

---

#### Cost Tracking

**job_cost** (CRITICAL FACT TABLE)
- **Purpose**: All costs by job (labor, material, vendor, overhead)
- **Key Fields**: cost_id (PK), job_id (FK), cost_category, actual_cost, budgeted_cost
- **Rows Expected**: 10-100 per job = 100K-1M annually
- **Relationships**: Linked to jobs, SKUs, vendors, employees, states, dates
- **Special Fields**: cost_variance, sap_doc_number
- **Notes**: PRIMARY FACT TABLE for financial analysis

---

#### Inventory

**inventory_movement**
- **Purpose**: Parts issued, returned, scrapped
- **Key Fields**: movement_id (PK), job_id (FK), sku_id (FK), quantity
- **Rows Expected**: 5-50 per job
- **Relationships**: Linked to jobs, SKUs, employees, dates
- **Special Fields**: movement_type (Request, Issue, Return, Scrap, Emergency)

---

#### Vendor Management

**vendor_job**
- **Purpose**: Outsourced work (machining, coating, rebuild)
- **Key Fields**: vendor_job_id (PK), job_id (FK), vendor_id (FK)
- **Rows Expected**: 0-5 per job (when applicable)
- **Relationships**: Linked to jobs, vendors, components
- **Special Fields**: sent_date, received_date, quality_rating, on_time

---

#### Quality Control

**qa_check**
- **Purpose**: Quality assurance test results
- **Key Fields**: qa_id (PK), job_id (FK), qa_type, test_result
- **Rows Expected**: 2-5 per job
- **Relationships**: Linked to jobs, assemblies, components, employees
- **Special Fields**: rework_required, certificate_number

**calibration**
- **Purpose**: Instrument calibration records
- **Key Fields**: calibration_id (PK), instrument_id (FK), calibration_date
- **Rows Expected**: 50-500 annually (per instrument)
- **Relationships**: Linked to instruments, jobs (if job-specific)

---

#### SOP Execution

**sop_execution**
- **Purpose**: Tracks SOP compliance per job
- **Key Fields**: execution_id (PK), job_id (FK), sop_id (FK)
- **Rows Expected**: 1-10 per job
- **Relationships**: Parent of `sop_step_execution`
- **Special Fields**: completion_pct, is_completed

**sop_step_execution**
- **Purpose**: Individual step completion tracking
- **Key Fields**: step_execution_id (PK), execution_id (FK), step_id (FK)
- **Rows Expected**: 5-50 per SOP execution
- **Relationships**: Linked to SOP steps
- **Special Fields**: measurement_value, photo_url

---

#### Failure Intelligence

**failure_event** (CRITICAL FACT TABLE)
- **Purpose**: Historical failure data for reliability analysis
- **Key Fields**: failure_id (PK), asset_id (FK), component_id (FK), failure_timestamp
- **Rows Expected**: 1000-10000 annually
- **Relationships**: Linked to assets, components, jobs, dates
- **Special Fields**: operating_hours_at_failure, failure_mode, is_repeat_failure
- **Notes**: PRIMARY FACT TABLE for MTBF/MTTR/reliability metrics

**component_failure_probability**
- **Purpose**: ML-based failure prediction scores
- **Key Fields**: probability_id (PK), component_id (FK), failure_mode
- **Rows Expected**: 1-10 per component
- **Relationships**: Linked to components
- **Special Fields**: probability_score, mtbf_hours, model_version

---

#### Dispatch

**dispatch**
- **Purpose**: Final handover records
- **Key Fields**: dispatch_id (PK), job_id (FK), dispatch_date
- **Rows Expected**: 1 per completed job
- **Relationships**: Linked to jobs, employees, inspections
- **Special Fields**: warranty_start_date, warranty_end_date

---

#### Audit & Logging

**job_audit_log**
- **Purpose**: Tracks all changes to job records
- **Key Fields**: audit_id (PK), job_id (FK), changed_field, old_value, new_value
- **Rows Expected**: 10-50 per job
- **Relationships**: Linked to jobs, employees
- **Notes**: Complete audit trail for compliance

**system_log**
- **Purpose**: Application and error logging
- **Key Fields**: log_id (PK), log_level, event_type, user_id (FK)
- **Rows Expected**: 1000-100000 daily (depending on verbosity)
- **Relationships**: Linked to employees
- **Notes**: Operational monitoring and troubleshooting

---

## 3. RELATIONSHIP DIAGRAM (Text-Based)

```
┌──────────────────────────────────────────────────────────────┐
│                    MASTER DATA LAYER                         │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  workshop (1) ────┐                                         │
│                   │                                         │
│                   └──▶ bay (M) ──┐                          │
│                                  │                          │
│  role (1) ────────────▶ employee (M) ──────┐                │
│                                  ▲         │                │
│                                  │         ▼                │
│  customer (1) ──┐                │    (Used in logs)        │
│                 │                │                          │
│                 ▼                │                          │
│  machine_category (1)            │                          │
│       │                          │                          │
│       └──▶ machine_model (M) ────┼──▶ assembly (M)         │
│                  │               │         │                │
│                  └──▶ asset (M) ─┤         └──▶ sub_assembly│
│                        │         │                   │      │
│                        │         │                   └─▶ component
│                        │         │                        │ │
│  vendor (1) ───────────┼─────────┼───────────────────────┘ │
│                        │         │                          │
│                        │         └──▶ sku (M) ◀─────────────┘
│                        │                                    │
│                        │                                    │
│  workshop_state (1) ───┼────────────────────────────┐      │
│       │                │                            │      │
│       └──▶ workshop_state_transition (M)           │      │
│                                                     │      │
└─────────────────────────────────────────────────────┼──────┘
                                                      │
┌─────────────────────────────────────────────────────┼──────┐
│                 TRANSACTION LAYER                   │      │
├─────────────────────────────────────────────────────┼──────┤
│                                                     │      │
│               ┌──────────────────────────┐          │      │
│               │      job (CENTRAL)       │          │      │
│               │   ┌────┬────┬────┬────┐ │          │      │
│               │   │    │    │    │    │ │          │      │
│               │   ▼    ▼    ▼    ▼    ▼ │          │      │
│               └───┬────┬────┬────┬────┬─┘          │      │
│                   │    │    │    │    │            │      │
│   job_received────┤    │    │    │    └──▶ dispatch│      │
│   _item           │    │    │    │                 │      │
│                   │    │    │    └────▶ qa_check   │      │
│   job_state_log ◀─┤    │    │                      │      │
│   (CRITICAL FACT) │    │    │                      │      │
│          │        │    │    └─────▶ vendor_job     │      │
│          ├────────┼────┤                           │      │
│          │        │    └──────────▶ inspection     │      │
│          │        │                      │         │      │
│          │        └───────────────▶ estimate       │      │
│          │                               │         │      │
│          │                               └─▶ estimate_line│
│          │                                         │      │
│          └──▶ job_task                            │      │
│                                                    │      │
│   job_cost ◀──────────────────────────────────────┘      │
│   (CRITICAL FACT)                                        │
│                                                          │
│   inventory_movement ◀───────────────────────────────────┘
│                                                          │
│   failure_event (CRITICAL FACT)                         │
│                                                          │
└──────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│                      SUPPORT LAYER                           │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│   dim_date ◀────────────────── (FK to all fact tables)      │
│   (CRITICAL for time intelligence)                          │
│                                                              │
│   sop ──────▶ sop_step                                      │
│     │               │                                        │
│     └──▶ sop_execution ──▶ sop_step_execution               │
│                                                              │
│   instrument ──▶ calibration                                │
│                                                              │
│   job_audit_log                                             │
│   system_log                                                │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 4. KEY CONSTRAINTS AND INDEXES

### Primary Keys
All tables have a primary key (single column):
- **BIGINT** for high-volume transaction tables (job_id, log_id, cost_id, etc.)
- **INT** for master data tables

### Foreign Keys
Over 50 foreign key relationships enforce referential integrity.

Critical relationships:
- `job.asset_id` → `asset.asset_id`
- `job.current_state_id` → `workshop_state.state_id`
- `job_state_log.job_id` → `job.job_id`
- `job_cost.job_id` → `job.job_id`
- `failure_event.asset_id` → `asset.asset_id`

### Indexes (Performance Critical)

**job table**:
```sql
CREATE INDEX idx_job_status ON job(job_status);
CREATE INDEX idx_job_current_state ON job(current_state_id);
CREATE INDEX idx_job_asset ON job(asset_id);
CREATE INDEX idx_job_received_date ON job(received_date);
CREATE INDEX idx_job_asset_status ON job(asset_id, job_status);
CREATE INDEX idx_job_state_priority ON job(current_state_id, priority);
```

**job_state_log table** (CRITICAL for performance):
```sql
CREATE INDEX idx_state_log_job ON job_state_log(job_id);
CREATE INDEX idx_state_log_date ON job_state_log(state_date_key);
CREATE INDEX idx_state_log_state ON job_state_log(to_state_id);
CREATE INDEX idx_state_log_employee ON job_state_log(employee_id);
CREATE INDEX idx_state_log_job_state ON job_state_log(job_id, to_state_id);
```

**job_cost table**:
```sql
CREATE INDEX idx_cost_job ON job_cost(job_id);
CREATE INDEX idx_cost_date ON job_cost(cost_date_key);
CREATE INDEX idx_cost_category ON job_cost(cost_category);
CREATE INDEX idx_cost_sku ON job_cost(sku_id);
```

**failure_event table**:
```sql
CREATE INDEX idx_failure_asset ON failure_event(asset_id);
CREATE INDEX idx_failure_component ON failure_event(component_id);
CREATE INDEX idx_failure_date ON failure_event(failure_date_key);
```

**inventory_movement table**:
```sql
CREATE INDEX idx_inventory_sku ON inventory_movement(sku_id);
CREATE INDEX idx_inventory_job ON inventory_movement(job_id);
CREATE INDEX idx_inventory_date ON inventory_movement(movement_date_key);
```

---

## 5. SAMPLE QUERIES FOR COMMON USE CASES

### Active Jobs Count by State
```sql
SELECT 
    ws.state_name,
    COUNT(*) as job_count,
    SUM(CASE WHEN j.priority = 'Emergency' THEN 1 ELSE 0 END) as emergency_count,
    AVG(DATEDIFF(HOUR, j.received_date, GETDATE())) as avg_age_hours
FROM job j
JOIN workshop_state ws ON j.current_state_id = ws.state_id
WHERE j.job_status = 'Active'
GROUP BY ws.state_name, ws.state_order
ORDER BY ws.state_order;
```

### Average Time per State (TAT Analysis)
```sql
SELECT 
    ws.state_name,
    AVG(jsl.state_hours) as avg_hours,
    MIN(jsl.state_hours) as min_hours,
    MAX(jsl.state_hours) as max_hours,
    ws.sla_hours,
    COUNT(*) as transition_count,
    SUM(CASE WHEN jsl.is_sla_breach = 1 THEN 1 ELSE 0 END) as breach_count
FROM job_state_log jsl
JOIN workshop_state ws ON jsl.to_state_id = ws.state_id
WHERE jsl.state_hours IS NOT NULL
GROUP BY ws.state_name, ws.sla_hours
ORDER BY avg_hours DESC;
```

### Cost Variance by Job
```sql
SELECT 
    j.job_number,
    a.asset_code,
    SUM(jc.budgeted_cost) as total_budget,
    SUM(jc.actual_cost) as total_actual,
    SUM(jc.cost_variance) as total_variance,
    (SUM(jc.cost_variance) / NULLIF(SUM(jc.budgeted_cost), 0)) * 100 as variance_pct
FROM job j
LEFT JOIN asset a ON j.asset_id = a.asset_id
LEFT JOIN job_cost jc ON j.job_id = jc.job_id
WHERE j.job_status IN ('Completed', 'Active')
GROUP BY j.job_number, a.asset_code
HAVING SUM(jc.budgeted_cost) > 0
ORDER BY variance_pct DESC;
```

### MTBF by Component
```sql
SELECT 
    c.component_name,
    COUNT(fe.failure_id) as failure_count,
    SUM(fe.operating_hours_at_failure) / NULLIF(COUNT(fe.failure_id), 0) as mtbf_hours,
    AVG(fe.repair_cost) as avg_repair_cost,
    SUM(CASE WHEN fe.is_repeat_failure = 1 THEN 1 ELSE 0 END) as repeat_failures
FROM component c
LEFT JOIN failure_event fe ON c.component_id = fe.component_id
GROUP BY c.component_id, c.component_name
HAVING COUNT(fe.failure_id) > 0
ORDER BY failure_count DESC;
```

### Rework Rate
```sql
SELECT 
    COUNT(DISTINCT CASE WHEN ws.is_rework_state = 1 THEN jsl.job_id END) * 1.0 / 
    NULLIF(COUNT(DISTINCT jsl.job_id), 0) as rework_rate,
    COUNT(DISTINCT CASE WHEN ws.is_rework_state = 1 THEN jsl.job_id END) as jobs_with_rework,
    COUNT(DISTINCT jsl.job_id) as total_jobs
FROM job_state_log jsl
JOIN workshop_state ws ON jsl.to_state_id = ws.state_id
WHERE jsl.change_timestamp >= DATEADD(MONTH, -3, GETDATE());
```

### Inventory Turnover
```sql
SELECT 
    s.sku_code,
    s.description,
    s.current_stock_qty,
    s.unit_cost,
    COUNT(im.movement_id) as movement_count,
    SUM(CASE WHEN im.movement_type = 'Issue' THEN im.quantity ELSE 0 END) as total_issued,
    SUM(CASE WHEN im.movement_type = 'Issue' THEN im.total_cost ELSE 0 END) as total_cost
FROM sku s
LEFT JOIN inventory_movement im ON s.sku_id = im.sku_id
    AND im.movement_date_key >= FORMAT(DATEADD(YEAR, -1, GETDATE()), 'yyyyMMdd')
GROUP BY s.sku_id, s.sku_code, s.description, s.current_stock_qty, s.unit_cost
ORDER BY total_cost DESC;
```

### Top 10 Most Expensive Assets to Maintain
```sql
SELECT TOP 10
    a.asset_code,
    mm.model_name,
    COUNT(j.job_id) as job_count,
    SUM(jc.actual_cost) as total_cost,
    AVG(jc.actual_cost) as avg_cost_per_job,
    a.current_operating_hours,
    SUM(jc.actual_cost) / NULLIF(a.current_operating_hours, 0) as cost_per_hour
FROM asset a
LEFT JOIN machine_model mm ON a.model_id = mm.model_id
LEFT JOIN job j ON a.asset_id = j.asset_id
LEFT JOIN job_cost jc ON j.job_id = jc.job_id
WHERE jc.actual_cost IS NOT NULL
GROUP BY a.asset_id, a.asset_code, mm.model_name, a.current_operating_hours
ORDER BY total_cost DESC;
```

---

## 6. DATA VOLUME ESTIMATES

### Annual Growth Rates (typical large mining operation)

| Table | Estimated Annual Rows | Growth Rate | Retention Period |
|-------|----------------------|-------------|------------------|
| job | 5,000 - 20,000 | Linear | 7 years |
| job_state_log | 70,000 - 280,000 | Linear | 7 years |
| job_cost | 50,000 - 200,000 | Linear | 7 years |
| inventory_movement | 25,000 - 100,000 | Linear | 5 years |
| failure_event | 1,000 - 10,000 | Linear | 10 years |
| inspection | 10,000 - 40,000 | Linear | 5 years |
| qa_check | 10,000 - 40,000 | Linear | 5 years |
| job_audit_log | 50,000 - 200,000 | Linear | 7 years |
| system_log | 365,000 - 3,650,000 | Linear | 1 year |

### Database Size Projections

**Year 1**: 5-10 GB  
**Year 3**: 15-30 GB  
**Year 5**: 25-50 GB  
**Year 7**: 35-70 GB  

*Note: Highly dependent on fleet size, job complexity, and logging verbosity*

### Performance Considerations

- **Partitioning**: Implement table partitioning on `job_state_log`, `job_cost`, and `failure_event` by year or quarter
- **Archiving**: Archive completed jobs older than 2 years to separate tables/database
- **Indexing**: Monitor index fragmentation monthly, rebuild as needed
- **Statistics**: Update statistics weekly on fact tables

---

## 7. MAINTENANCE PROCEDURES

### Daily Tasks
- Monitor database growth
- Check for failed jobs or long-running queries
- Review system logs for errors

### Weekly Tasks
- Update statistics on fact tables
- Review index usage and fragmentation
- Backup verification test
- Review slow query log

### Monthly Tasks
- Archive old system_log entries (keep last 30 days)
- Review partition strategy
- Capacity planning review
- Index maintenance (rebuild if fragmentation >30%)

### Quarterly Tasks
- Review retention policies
- Archive completed jobs >2 years old
- Review and optimize slow queries
- Database health check report

### Annual Tasks
- Major version upgrade planning
- Disaster recovery drill
- Complete data dictionary review
- Schema optimization review

---

## 8. SECURITY & COMPLIANCE

### Row-Level Security (RLS)
Implement RLS in Power BI and/or database:

**Workshop Level**:
```sql
-- Users only see data for their workshop
WHERE workshop_id = USER_WORKSHOP_ID()
```

**Bay Level**:
```sql
-- Bay engineers only see their bay's jobs
WHERE bay_id IN (SELECT bay_id FROM user_bay_assignments WHERE user_id = CURRENT_USER())
```

**Cost Visibility**:
```sql
-- Hide cost data from non-finance users
WHERE USER_HAS_ROLE('Finance') OR USER_HAS_ROLE('Management')
```

### Audit Requirements
All critical tables have audit trails:
- `job_audit_log`: Tracks all job changes
- `created_by`, `created_date`: Who created the record
- `modified_by`, `modified_date`: Who last modified
- `system_log`: Application-level events

### Data Retention
- **Transactional data**: 7 years (regulatory compliance)
- **Failure data**: 10 years (reliability analysis)
- **System logs**: 1 year (operational)
- **Archived data**: Offsite backup indefinitely

---

## 9. INTEGRATION POINTS

### SAP PM/MM Integration
**Inbound** (SAP → Workshop DB):
- Equipment master data → `asset`
- Material master → `sku`
- Work orders → `job`
- Purchase orders → vendor tracking

**Outbound** (Workshop DB → SAP):
- Job status updates
- Cost confirmations → `job_cost`
- Inventory movements → goods issue
- Vendor invoices

**Integration Method**:
- REST APIs
- BAPIs (BAPI_ALM_ORDER_MAINTAIN, etc.)
- Scheduled batch jobs (hourly/daily)

### Power BI Integration
- **Connection Mode**: DirectQuery for real-time + Import for historical
- **Refresh Schedule**: Hourly for active jobs, daily for completed
- **Data Model**: Star schema optimized
- **Security**: Row-level security mirrored from database

---

## 10. TROUBLESHOOTING GUIDE

### Common Issues

**Slow Dashboard Performance**:
1. Check index fragmentation on fact tables
2. Review Power BI query folding
3. Consider aggregation tables for complex measures
4. Implement incremental refresh in Power BI

**Data Quality Issues**:
1. Jobs stuck in state without transitions → Check `job_state_log`
2. Cost variance unexplained → Review `job_cost` entries
3. Negative stock levels → Audit `inventory_movement`

**Integration Failures**:
1. SAP sync errors → Check `system_log` for API failures
2. Duplicate job numbers → Enforce unique constraints
3. Missing master data → Validate foreign key relationships

---

## APPENDIX: SAMPLE DATA STATISTICS

Based on the provided sample data:

| Table | Sample Row Count | Notes |
|-------|-----------------|-------|
| workshop | 3 | Multi-site setup |
| bay | 10 | Various types |
| employee | 40 | Full workforce |
| customer | 5 | Mix of internal/external |
| vendor | 7 | Parts and services |
| machine_model | 14 | Major equipment types |
| asset | 20+ | Fleet sample |
| component | 16 | Critical components |
| sku | 18 | Common parts |
| workshop_state | 14 | Complete lifecycle |
| job | 17 | Active and completed |
| job_state_log | 30+ | Full transition history |
| estimate | 2 | Sample estimates |
| job_cost | 20+ | Cost breakdown |
| failure_event | 10+ | Historical failures |
| dim_date | 2192 | 6 years daily |

**Total Database Size** (sample data): ~50 MB  
**Projected Size** (production 1 year): ~10 GB  
**Projected Size** (production 5 years): ~40 GB  

---

*Database Documentation Version 1.0*  
*Last Updated: February 2026*  
*Maintained by: Workshop Digital Transformation Team*
