# Workshop Control Tower - Power BI Implementation Guide

## Executive Summary

This document provides a complete, production-ready Power BI implementation for the Mining Machinery Workshop Control Tower and Digital Twin system. The solution transforms the 14-state job lifecycle and 5-level asset hierarchy into actionable intelligence for technicians, managers, and executives.

---

## 1. ARCHITECTURE OVERVIEW

### 1.1 Design Philosophy
- **Single Source of Truth**: SQL database as the authoritative data source
- **Star Schema**: Optimized for analytical queries and fast dashboard performance
- **Role-Based Security**: Different views for different organizational levels
- **Real-Time Capable**: DirectQuery for live monitoring, Import for historical analysis

### 1.2 Integration Points
```
┌─────────────┐
│   SAP ERP   │ ──────┐
│  (PM/MM/FI) │       │
└─────────────┘       │
                      ▼
┌─────────────┐   ┌──────────────┐   ┌─────────────┐
│    IIoT     │──▶│ SQL Database │──▶│  Power BI   │
│   Sensors   │   │ (State Mach) │   │  Dashboards │
└─────────────┘   └──────────────┘   └─────────────┘
                      ▲
┌─────────────┐       │
│    Excel    │ ──────┘
│  Uploads    │
└─────────────┘
```

---

## 2. DATA MODEL DESIGN

### 2.1 Star Schema Structure

#### FACT TABLES

**Fact_JobStateLog** (Primary Fact - Grain: One row per state transition)
- log_id (PK)
- job_id (FK)
- from_state_id (FK)
- to_state_id (FK)
- state_date_key (FK)
- employee_id (FK)
- bay_id (FK)
- change_timestamp
- state_hours (calculated)
- is_sla_breach (flag)
- labor_hours_logged
- remarks

**Fact_JobCost** (Cost Analysis)
- cost_id (PK)
- job_id (FK)
- sku_id (FK)
- cost_date_key (FK)
- cost_category (Labor/Material/Vendor)
- budgeted_cost
- actual_cost
- cost_variance
- sap_doc_number

**Fact_FailureEvent** (Reliability Intelligence)
- failure_id (PK)
- asset_id (FK)
- component_id (FK)
- failure_date_key (FK)
- failure_mode
- severity
- operating_hours_at_failure
- environmental_condition
- is_repeat_failure

**Fact_Inventory** (Parts Management)
- transaction_id (PK)
- job_id (FK)
- sku_id (FK)
- movement_date_key (FK)
- movement_type (Issue/Return)
- quantity
- unit_cost
- sap_material_doc

#### DIMENSION TABLES

**Dim_WorkshopState**
- state_id (PK)
- state_code
- state_name
- state_order
- state_category (Intake/Diagnosis/Execution/QA/Closure)
- is_terminal
- is_rework_state
- sla_hours
- color_code (for visuals)

**Dim_Asset** (Slowly Changing Dimension Type 2)
- asset_key (surrogate PK)
- asset_id (natural key)
- serial_number
- machine_category_id (FK)
- machine_model_id (FK)
- customer_name
- commissioning_date
- current_operating_hours
- effective_date
- expiry_date
- is_current

**Dim_MachineHierarchy** (5-Level Hierarchy)
- hierarchy_id (PK)
- level_1_facility
- level_2_area
- level_3_asset_id
- level_4_assembly_id
- level_5_component_id
- full_path
- level_number

**Dim_Component**
- component_id (PK)
- sub_assembly_id (FK)
- component_name
- component_category
- criticality_rating (A/B/C)
- mtbf_hours
- mttr_hours
- unit_replacement_cost

**Dim_SKU** (Parts Master)
- sku_id (PK)
- sku_code
- description
- component_id (FK)
- unit_cost
- lead_time_days
- min_stock_level
- preferred_vendor_id

**Dim_Bay**
- bay_id (PK)
- workshop_id (FK)
- bay_name
- bay_type (Engine/Hydraulic/Electrical/CleanRoom)
- capacity_hours_per_day
- is_clean_room
- specialized_equipment

**Dim_Employee**
- employee_id (PK)
- employee_name
- role_id (FK)
- primary_bay_id (FK)
- skill_level
- hourly_rate
- is_active

**Dim_Date** (Standard date dimension)
- date_key (PK - YYYYMMDD)
- full_date
- year
- quarter
- month_number
- month_name
- week_number
- day_of_week
- is_weekend
- is_holiday
- fiscal_year
- fiscal_quarter

**Dim_Job** (Job Master)
- job_id (PK)
- sap_order_number
- job_type
- priority (Emergency/High/Normal)
- customer_id
- received_date
- promised_date
- actual_dispatch_date
- job_status

### 2.2 Calculated Tables

**Calendar** (Extended time intelligence)
```DAX
Calendar = 
ADDCOLUMNS(
    CALENDAR(DATE(2020,1,1), DATE(2030,12,31)),
    "Year", YEAR([Date]),
    "Quarter", "Q" & FORMAT([Date], "Q"),
    "Month", FORMAT([Date], "MMM YYYY"),
    "Week", WEEKNUM([Date]),
    "Day", FORMAT([Date], "DDD"),
    "IsWeekend", IF(WEEKDAY([Date]) IN {1,7}, TRUE(), FALSE())
)
```

**State Flow** (For Sankey visualization)
```DAX
StateFlow = 
SUMMARIZE(
    Fact_JobStateLog,
    Dim_WorkshopState[state_name],
    Dim_WorkshopState[to_state_name],
    "JobCount", COUNT(Fact_JobStateLog[log_id]),
    "AvgHours", AVERAGE(Fact_JobStateLog[state_hours])
)
```

---

## 3. DAX MEASURES LIBRARY

### 3.1 Core KPI Measures

#### Jobs & Flow Metrics
```DAX
// Total Active Jobs
Active Jobs = 
CALCULATE(
    DISTINCTCOUNT(Dim_Job[job_id]),
    Dim_Job[job_status] <> "DISPATCHED"
)

// Jobs in State
Jobs in Current State = 
COUNTROWS(
    FILTER(
        Dim_Job,
        Dim_Job[current_state_id] = SELECTEDVALUE(Dim_WorkshopState[state_id])
    )
)

// Daily Job Intake
Daily Intake = 
CALCULATE(
    DISTINCTCOUNT(Dim_Job[job_id]),
    Dim_Date[full_date] = TODAY()
)

// Daily Dispatch
Daily Dispatch = 
CALCULATE(
    DISTINCTCOUNT(Dim_Job[job_id]),
    Dim_Job[actual_dispatch_date] = TODAY(),
    Dim_WorkshopState[state_name] = "DISPATCH"
)

// WIP (Work in Progress)
WIP Count = 
CALCULATE(
    DISTINCTCOUNT(Dim_Job[job_id]),
    Dim_WorkshopState[state_category] = "Execution"
)
```

#### Time & TAT Metrics
```DAX
// Average Time per State
Avg Time per State = 
AVERAGE(Fact_JobStateLog[state_hours])

// Total TAT (Turnaround Time)
Total TAT = 
VAR JobStart = MIN(Fact_JobStateLog[change_timestamp])
VAR JobEnd = MAX(Fact_JobStateLog[change_timestamp])
RETURN
DIVIDE(
    DATEDIFF(JobStart, JobEnd, HOUR),
    24,
    BLANK()
)

// MTTR (Mean Time To Repair)
MTTR = 
AVERAGEX(
    VALUES(Dim_Job[job_id]),
    [Total TAT]
)

// Target TAT
Target TAT = 
SWITCH(
    SELECTEDVALUE(Dim_Job[job_type]),
    "Minor Repair", 48,
    "Major Overhaul", 168,
    "Inspection", 24,
    72  // Default
)

// TAT Variance
TAT Variance = [Total TAT] - [Target TAT]

// TAT Performance %
TAT Performance % = 
DIVIDE(
    CALCULATE(
        DISTINCTCOUNT(Dim_Job[job_id]),
        [Total TAT] <= [Target TAT]
    ),
    DISTINCTCOUNT(Dim_Job[job_id]),
    0
)

// SLA Breach Count
SLA Breaches = 
CALCULATE(
    COUNT(Fact_JobStateLog[log_id]),
    Fact_JobStateLog[is_sla_breach] = TRUE()
)

// Time in Current State
Time in Current State = 
VAR LastChange = 
    CALCULATE(
        MAX(Fact_JobStateLog[change_timestamp]),
        FILTER(
            Fact_JobStateLog,
            Fact_JobStateLog[job_id] = SELECTEDVALUE(Dim_Job[job_id])
        )
    )
RETURN
DIVIDE(
    DATEDIFF(LastChange, NOW(), HOUR),
    24,
    BLANK()
)
```

#### Quality Metrics
```DAX
// Rework Rate
Rework Rate = 
VAR ReworkJobs = 
    CALCULATE(
        DISTINCTCOUNT(Fact_JobStateLog[job_id]),
        Dim_WorkshopState[is_rework_state] = TRUE()
    )
VAR TotalJobs = DISTINCTCOUNT(Fact_JobStateLog[job_id])
RETURN
DIVIDE(ReworkJobs, TotalJobs, 0)

// First Time Right %
First Time Right % = 1 - [Rework Rate]

// QA Pass Rate
QA Pass Rate = 
VAR PassedQA = 
    CALCULATE(
        DISTINCTCOUNT(Fact_JobStateLog[job_id]),
        Dim_WorkshopState[state_code] = "QA_TEST",
        Fact_JobStateLog[to_state_code] = "DISPATCH"
    )
VAR TotalQA = 
    CALCULATE(
        DISTINCTCOUNT(Fact_JobStateLog[job_id]),
        Dim_WorkshopState[state_code] = "QA_TEST"
    )
RETURN
DIVIDE(PassedQA, TotalQA, 0)

// Repeat Failure Rate
Repeat Failure Rate = 
VAR RepeatFailures = 
    CALCULATE(
        COUNT(Fact_FailureEvent[failure_id]),
        Fact_FailureEvent[is_repeat_failure] = TRUE()
    )
VAR TotalFailures = COUNT(Fact_FailureEvent[failure_id])
RETURN
DIVIDE(RepeatFailures, TotalFailures, 0)
```

#### Cost Metrics
```DAX
// Total Maintenance Cost
Total Maintenance Cost = 
SUM(Fact_JobCost[actual_cost])

// Budgeted Cost
Budgeted Cost = 
SUM(Fact_JobCost[budgeted_cost])

// Cost Variance (Negative = Over Budget)
Cost Variance = 
[Budgeted Cost] - [Total Maintenance Cost]

// Cost Variance %
Cost Variance % = 
DIVIDE(
    [Cost Variance],
    [Budgeted Cost],
    0
)

// Labor Cost
Labor Cost = 
CALCULATE(
    [Total Maintenance Cost],
    Fact_JobCost[cost_category] = "Labor"
)

// Material Cost
Material Cost = 
CALCULATE(
    [Total Maintenance Cost],
    Fact_JobCost[cost_category] = "Material"
)

// Vendor Cost
Vendor Cost = 
CALCULATE(
    [Total Maintenance Cost],
    Fact_JobCost[cost_category] = "Vendor"
)

// Cost per Job
Cost per Job = 
DIVIDE(
    [Total Maintenance Cost],
    DISTINCTCOUNT(Fact_JobCost[job_id]),
    BLANK()
)

// Rework Cost (CRITICAL for leakage analysis)
Rework Cost = 
CALCULATE(
    [Total Maintenance Cost],
    Dim_WorkshopState[is_rework_state] = TRUE()
)

// Cost Leakage %
Cost Leakage % = 
DIVIDE(
    [Rework Cost],
    [Total Maintenance Cost],
    0
)

// Emergency Parts Cost
Emergency Parts Cost = 
CALCULATE(
    [Material Cost],
    Fact_Inventory[movement_type] = "Emergency"
)
```

#### Reliability Metrics (Failure Intelligence)
```DAX
// MTBF (Mean Time Between Failures)
MTBF = 
VAR TotalOperatingHours = SUM(Dim_Asset[current_operating_hours])
VAR FailureCount = COUNT(Fact_FailureEvent[failure_id])
RETURN
DIVIDE(TotalOperatingHours, FailureCount, BLANK())

// MTTF (Mean Time To Failure) - for non-repairable
MTTF = 
AVERAGE(Fact_FailureEvent[operating_hours_at_failure])

// Failure Frequency
Failure Frequency = 
COUNT(Fact_FailureEvent[failure_id])

// Critical Failure Count
Critical Failures = 
CALCULATE(
    COUNT(Fact_FailureEvent[failure_id]),
    Fact_FailureEvent[severity] = "Critical"
)

// Top Failing Component
Top Failing Component = 
TOPN(
    1,
    SUMMARIZE(
        Fact_FailureEvent,
        Dim_Component[component_name],
        "Failures", COUNT(Fact_FailureEvent[failure_id])
    ),
    [Failures],
    DESC
)
```

#### Resource Utilization
```DAX
// Bay Utilization %
Bay Utilization = 
VAR TotalHours = SUM(Dim_Bay[capacity_hours_per_day])
VAR UsedHours = SUM(Fact_JobStateLog[labor_hours_logged])
RETURN
DIVIDE(UsedHours, TotalHours, 0)

// Technician Utilization %
Technician Utilization = 
VAR AvailableHours = 
    COUNTROWS(Dim_Employee) * 8 * 
    COUNTROWS(FILTER(Dim_Date, Dim_Date[is_weekend] = FALSE()))
VAR WorkedHours = SUM(Fact_JobStateLog[labor_hours_logged])
RETURN
DIVIDE(WorkedHours, AvailableHours, 0)

// Average Technicians per Job
Avg Technicians per Job = 
AVERAGEX(
    VALUES(Dim_Job[job_id]),
    CALCULATE(DISTINCTCOUNT(Fact_JobStateLog[employee_id]))
)
```

#### Inventory Metrics
```DAX
// Parts Waiting Time
Parts Wait Time = 
CALCULATE(
    [Avg Time per State],
    Dim_WorkshopState[state_code] = "PROCUREMENT"
)

// Stock Value
Stock Value = 
SUMX(
    Dim_SKU,
    Dim_SKU[current_stock] * Dim_SKU[unit_cost]
)

// Stock Turnover
Stock Turnover = 
DIVIDE(
    [Material Cost],
    [Stock Value],
    BLANK()
)

// Parts Availability %
Parts Availability = 
VAR RequestedParts = COUNT(Fact_Inventory[transaction_id])
VAR IssuedParts = 
    CALCULATE(
        COUNT(Fact_Inventory[transaction_id]),
        Fact_Inventory[movement_type] = "Issue"
    )
RETURN
DIVIDE(IssuedParts, RequestedParts, 0)
```

### 3.2 Time Intelligence Measures
```DAX
// MTD (Month to Date)
MTD Maintenance Cost = 
TOTALMTD(
    [Total Maintenance Cost],
    Dim_Date[full_date]
)

// YTD (Year to Date)
YTD Maintenance Cost = 
TOTALYTD(
    [Total Maintenance Cost],
    Dim_Date[full_date]
)

// Previous Month
PM Maintenance Cost = 
CALCULATE(
    [Total Maintenance Cost],
    DATEADD(Dim_Date[full_date], -1, MONTH)
)

// Month over Month Growth
MoM Growth = 
VAR CurrentMonth = [Total Maintenance Cost]
VAR PreviousMonth = [PM Maintenance Cost]
RETURN
DIVIDE(
    CurrentMonth - PreviousMonth,
    PreviousMonth,
    BLANK()
)

// Rolling 3 Month Average
Rolling 3M Avg = 
CALCULATE(
    [Total Maintenance Cost],
    DATESINPERIOD(
        Dim_Date[full_date],
        LASTDATE(Dim_Date[full_date]),
        -3,
        MONTH
    )
) / 3
```

### 3.3 Conditional Formatting Measures
```DAX
// State Color (for heatmaps)
State Color = 
SWITCH(
    TRUE(),
    [Time in Current State] > 3, "#D32F2F",  // Red - Critical
    [Time in Current State] > 2, "#F57C00",  // Orange - Warning
    [Time in Current State] > 1, "#FBC02D",  // Yellow - Attention
    "#388E3C"  // Green - Normal
)

// TAT Status Icon
TAT Status = 
SWITCH(
    TRUE(),
    [Total TAT] <= [Target TAT], "✓",
    [Total TAT] <= [Target TAT] * 1.1, "⚠",
    "✗"
)

// Cost Status
Cost Status = 
SWITCH(
    TRUE(),
    [Cost Variance %] >= 0, "#4CAF50",  // Green - Under budget
    [Cost Variance %] >= -0.1, "#FFC107",  // Amber - Slightly over
    "#F44336"  // Red - Significantly over
)
```

---

## 4. DASHBOARD PAGE DESIGNS

### 4.1 Executive Dashboard (Strategic View)

**Purpose**: High-level KPIs for C-suite and plant leadership

**Visual Layout**:
```
┌────────────────────────────────────────────────────────────┐
│  WORKSHOP CONTROL TOWER - EXECUTIVE OVERVIEW               │
│  Last Refresh: [Live]                          [Filter Bar]│
├────────────┬────────────┬────────────┬─────────────────────┤
│ Active Jobs│   MTTR     │  Fleet     │   Total Cost YTD    │
│    247     │  4.2 days  │Available   │    $12.4M           │
│  ▲ 12%     │  ▼ 8%      │   94.2%    │    ▲ 5%             │
├────────────┴────────────┴────────────┴─────────────────────┤
│                                                            │
│  Cost Breakdown (Waterfall)          TAT Trend (Line)      │
│  ┌─────────────────────────┐         ┌──────────────────┐  │
│  │ Budget → Actual         │         │ Target vs Actual │  │
│  │ Show variance sources   │         │ Last 12 months   │  │
│  └─────────────────────────┘         └──────────────────┘  │
│                                                            │
├─────────────────────────────┬──────────────────────────────┤
│ Top 5 Failing Components    │  Workshop Throughput         │
│ (Bar Chart - Pareto)        │  (Clustered Column)          │
│                             │  Intake vs Dispatch vs WIP   │
├─────────────────────────────┴──────────────────────────────┤
│ Fleet Availability Forecast (Next 30 Days)                 │
│ [What-if Analysis Slicer: Production ↑10% ↓10%]            │
└────────────────────────────────────────────────────────────┘
```

**Key Visuals**:
1. **KPI Cards** (4 across top)
   - Active Jobs (with MoM trend)
   - MTTR (with target comparison)
   - Fleet Availability (with threshold indicator)
   - Total Cost YTD (with budget variance)

2. **Cost Waterfall Chart**
   - Starting Budget
   - Labor variance
   - Material variance
   - Rework impact
   - Vendor overruns
   - Ending Actual

3. **TAT Trend Line**
   - Target TAT (constant line)
   - Actual TAT (dynamic)
   - Conditional formatting for breaches

4. **Top Failing Components** (Horizontal Bar)
   - Sorted by failure frequency
   - Color by severity
   - Drill-down to failure modes

5. **Workshop Throughput** (Clustered Column)
   - X-axis: Months
   - Series: Intake, Dispatch, WIP
   - Show capacity line

6. **Fleet Availability Gauge**
   - Current: 94.2%
   - Target: 95%
   - Ranges: Red <90%, Yellow 90-95%, Green >95%

**Filters**:
- Date Range (default: Last 12 months)
- Machine Category
- Priority Level

---

### 4.2 Workshop Manager Dashboard (Tactical Control)

**Purpose**: Operational control for workshop managers

**Visual Layout**:
```
┌────────────────────────────────────────────────────────────┐
│  WORKSHOP TACTICAL CONTROL                                 │
│  [Bay Filter] [Priority Filter] [Date Range]               │
├────────────────────────────────────────────────────────────┤
│  Live Workshop Map (State Flow Sankey)                     │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ NOTIFIED ══════════╗                                 │  │
│  │              ╔═════╩══▶ TRIAGE ═════╗               │  │
│  │              ║              ╔════════╩══▶ DIAGNOSIS  │  │
│  │              ║              ║              │         │  │
│  │           REWORK ◀══════════╝              ▼         │  │
│  │              ║                          APPROVED     │  │
│  │              ╚══════════════════════════════╗        │  │
│  │                                             ▼        │  │
│  │                                         DISPATCH     │  │
│  └──────────────────────────────────────────────────────┘  │
│  Thickness = Job volume | Red loops = Bottlenecks          │
├────────────────────────────────────────────────────────────┤
│  State Aging Heatmap                                       │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ State        │ <24h │ 24-48h│ 48-72h│ >72h │ Total  │  │
│  ├──────────────┼──────┼───────┼───────┼──────┼────────┤  │
│  │ Triage       │  45  │   12  │   3   │   1  │   61   │  │
│  │ Procurement  │  23  │   34  │  18   │   8  │   83   │◄─Red
│  │ QA Testing   │  67  │    8  │   2   │   0  │   77   │  │
│  └──────────────────────────────────────────────────────┘  │
├─────────────────────┬──────────────────────────────────────┤
│ Bay Utilization     │  Bottleneck Analysis                 │
│ (Donut Chart)       │  (Bar Chart - Sorted by Avg Time)    │
│ By Bay Type         │  Top 10 Stuck States                 │
├─────────────────────┴──────────────────────────────────────┤
│ Daily Performance (Multi-line Chart)                       │
│ • Jobs Received  • Jobs Dispatched  • WIP Level            │
└────────────────────────────────────────────────────────────┘
```

**Key Visuals**:
1. **State Flow Sankey Diagram** (CRITICAL)
   - Source: From State
   - Destination: To State
   - Value: Job Count
   - Tooltip: Avg time, cost
   - Highlight rework loops in red

2. **State Aging Heatmap** (Matrix)
   - Rows: State names
   - Columns: Time buckets
   - Values: Job count
   - Conditional formatting: Red >72h, Amber 48-72h

3. **Bay Utilization** (Gauge or Donut)
   - Per bay percentage
   - Target line at 85%
   - Alert if >95% (overload)

4. **Bottleneck Bar Chart**
   - States sorted by average dwell time
   - Show against SLA threshold
   - Drill-through to job details

5. **Daily Trend** (Line Chart)
   - Last 30 days
   - Intake vs Output
   - WIP trend

**Filters**:
- Bay (multi-select)
- Priority
- Date Range
- Job Type

**Actions**:
- Click state → Drill to job list
- Click bay → Bay detail page
- Right-click → Export to Excel

---

### 4.3 Bay Engineer Dashboard (Operational Execution)

**Purpose**: Day-to-day job management for bay engineers and technicians

**Visual Layout**:
```
┌────────────────────────────────────────────────────────────┐
│  MY BAY: HYDRAULIC BAY                    Engineer: [Name]  │
│  [Today] [This Week] [Show Completed]                      │
├────────────────────────────────────────────────────────────┤
│  MY ACTIVE JOBS                                            │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ Job     │ Asset   │ State      │ Hours │ Status     │  │
│  ├─────────┼─────────┼────────────┼───────┼────────────┤  │
│  │ J-12345 │ HD785-01│ Disassembly│  8.2  │ On Track ✓ │  │
│  │ J-12387 │ CAT793  │ Procurement│ 52.1  │ Delayed ⚠  │  │
│  │ J-12401 │ EX5600  │ QA Testing │ 12.0  │ Rework ✗   │  │
│  └──────────────────────────────────────────────────────┘  │
│  Click row for job details                                 │
├────────────────────────────────────────────────────────────┤
│  PENDING ACTIONS (Alert Cards)                             │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐         │
│  │ 3 Jobs      │ │ 2 Parts     │ │ 1 QA        │         │
│  │ Need        │ │ Arrived     │ │ Failed      │         │
│  │ Approval    │ │ Today       │ │ Retest      │         │
│  └─────────────┘ └─────────────┘ └─────────────┘         │
├─────────────────────┬──────────────────────────────────────┤
│ Time Tracking       │  Job Timeline (Gantt)                │
│ (Stacked Bar)       │  Visual schedule for next 5 days     │
│ Actual vs Standard  │                                      │
└─────────────────────┴──────────────────────────────────────┘
```

**Key Visuals**:
1. **My Active Jobs Table**
   - Filtered to current user's bay
   - Sortable columns
   - Color-coded status
   - Clickable for details

2. **Action Alert Cards**
   - Count of items needing attention
   - Click to filter job table
   - Auto-refresh every 5 minutes

3. **Time vs Standard** (Clustered Bar)
   - Per job comparison
   - Highlight overruns in red

4. **Job Timeline** (Gantt Chart)
   - Next 5-7 days
   - Planned vs actual
   - Resource assignments

5. **SOP Checklist** (Embedded)
   - Per current job state
   - Checkbox tracking
   - Mandatory before state transition

**Mobile-Friendly**:
- Large touch targets
- Simplified for tablets
- QR code scanner integration

---

### 4.4 Reliability Engineer Dashboard (Failure Intelligence)

**Purpose**: Long-term asset health and predictive maintenance

**Visual Layout**:
```
┌────────────────────────────────────────────────────────────┐
│  RELIABILITY INTELLIGENCE CENTER                           │
│  [Machine Category] [Time Period] [Failure Severity]       │
├────────────┬────────────┬────────────┬─────────────────────┤
│   MTBF     │   MTTR     │  Failure   │  Reliability        │
│ 2,847 hrs  │  4.2 days  │   Rate     │      Score          │
│  ▲ 12%     │  ▼ 8%      │   0.035    │       87.3          │
├────────────┴────────────┴────────────┴─────────────────────┤
│  Failure Mode Pareto (Combo Chart)                         │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ Bars: Failure count by mode                          │  │
│  │ Line: Cumulative %                                    │  │
│  │ 80% failures caused by 20% of modes                  │  │
│  └──────────────────────────────────────────────────────┘  │
├──────────────────────────┬─────────────────────────────────┤
│ Component Reliability    │  Failure Trend Analysis         │
│ (Scatter Plot)           │  (Multi-line Time Series)       │
│ X: MTBF, Y: Criticality  │  By system type over 24 months  │
│ Size: Replacement cost   │                                 │
├──────────────────────────┴─────────────────────────────────┤
│ Predictive Health Alerts                                   │
│ ┌──────────────────────────────────────────────────────┐  │
│ │ Asset    │ Component      │ Risk Score │ Action      │  │
│ ├──────────┼────────────────┼────────────┼─────────────┤  │
│ │ HD785-01 │ Fuel Injection │    0.87    │ Schedule PM │  │
│ │ CAT793-2 │ Hyd Pump       │    0.76    │ Monitor     │  │
│ └──────────────────────────────────────────────────────┘  │
└────────────────────────────────────────────────────────────┘
```

**Key Visuals**:
1. **MTBF/MTTR KPI Cards**
   - Trend indicators
   - Benchmark comparison
   - Drill-down to component

2. **Failure Pareto** (Combo Chart)
   - Bars: Failure frequency
   - Line: Cumulative percentage
   - Identify vital few

3. **Reliability Matrix** (Scatter Plot)
   - X-axis: MTBF (hours)
   - Y-axis: Criticality (1-5)
   - Bubble size: Replacement cost
   - Color: Failure trend
   - Quadrants: High/Low priority

4. **Trend Analysis** (Line Chart)
   - Multi-series by system
   - Seasonal patterns
   - Anomaly detection

5. **Predictive Alerts Table**
   - ML-driven risk scores
   - Recommended actions
   - Integration with SAP PM

**Advanced Features**:
- R/Python visual for survival analysis
- What-if parameter for PM schedule impact
- Export to reliability report

---

### 4.5 Cost Control Dashboard (Financial View)

**Purpose**: Track and analyze maintenance costs

**Visual Layout**:
```
┌────────────────────────────────────────────────────────────┐
│  COST CONTROL & VARIANCE ANALYSIS                          │
│  [Fiscal Period] [Cost Center] [Budget Version]            │
├────────────────────────────────────────────────────────────┤
│  Cost Waterfall (Bridge Chart)                             │
│  Budget ──▶ Labor ──▶ Material ──▶ Vendor ──▶ Actual      │
│           (+$50K)    (-$120K)     (+$30K)                  │
├─────────────────────┬──────────────────────────────────────┤
│ Cost by Category    │  Cost Variance Heatmap               │
│ (Treemap)           │  (Matrix: Job Type vs Cost Type)     │
│ Size = $ Amount     │  Red = Over budget                   │
│ Color = Variance    │                                      │
├─────────────────────┴──────────────────────────────────────┤
│  Rework Cost Analysis (CRITICAL)                           │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ Month │ Total Cost│ Rework $│ % Leakage│ Root Cause │  │
│  ├───────┼───────────┼─────────┼──────────┼────────────┤  │
│  │ Jan   │  $1.2M    │  $180K  │   15%    │ QA Process │  │
│  │ Feb   │  $1.1M    │  $132K  │   12%    │ Parts Qual │  │
│  └──────────────────────────────────────────────────────┘  │
├────────────────────────────────────────────────────────────┤
│  Cost per Asset (Bar Chart)                                │
│  Top 10 most expensive machines to maintain                │
└────────────────────────────────────────────────────────────┘
```

**Key Visuals**:
1. **Cost Waterfall**
   - Starting budget
   - Variance contributors
   - Ending actual
   - Annotations for major variances

2. **Cost Treemap**
   - Hierarchy: Category → Job → SKU
   - Size by amount
   - Color by variance %

3. **Variance Heatmap**
   - Rows: Job types
   - Columns: Cost categories
   - Values: Variance %
   - Conditional formatting

4. **Rework Analysis Table**
   - Trend over time
   - % of total cost
   - Root cause tracking

5. **Asset Cost Ranking**
   - Horizontal bar chart
   - Total cost of ownership
   - Drill-through to job history

**Financial Controls**:
- Budget vs Actual toggle
- Accrual vs Cash basis
- Cost allocation rules
- Export to SAP CO

---

## 5. IMPLEMENTATION CHECKLIST

### Phase 1: Foundation (Weeks 1-2)
- [ ] Install Power BI Desktop (latest version)
- [ ] Set up SQL Server connection
- [ ] Configure gateway for scheduled refresh
- [ ] Create workspace in Power BI Service
- [ ] Import core fact and dimension tables
- [ ] Validate data relationships
- [ ] Create base date dimension
- [ ] Set up row-level security framework

### Phase 2: Data Model (Weeks 3-4)
- [ ] Build star schema relationships
- [ ] Create hierarchy levels
- [ ] Implement calculated columns
- [ ] Build measure library (50+ measures)
- [ ] Test measure accuracy against SQL
- [ ] Optimize model size (remove unused columns)
- [ ] Set up incremental refresh policies
- [ ] Document data lineage

### Phase 3: Dashboard Development (Weeks 5-8)
- [ ] Design Executive Dashboard
- [ ] Design Workshop Manager Dashboard
- [ ] Design Bay Engineer Dashboard
- [ ] Design Reliability Dashboard
- [ ] Design Cost Control Dashboard
- [ ] Implement drill-through pages
- [ ] Add bookmarks for scenarios
- [ ] Configure tooltips
- [ ] Apply consistent theme/branding

### Phase 4: Security & Governance (Weeks 9-10)
- [ ] Define security roles
- [ ] Implement RLS rules
- [ ] Test access by role
- [ ] Set up approval workflow
- [ ] Configure sensitivity labels
- [ ] Enable audit logging
- [ ] Create data dictionary
- [ ] Document measure definitions

### Phase 5: Integration (Weeks 11-12)
- [ ] Connect to SAP via connector/API
- [ ] Set up Excel data imports
- [ ] Configure IoT sensor feeds
- [ ] Test end-to-end data flow
- [ ] Validate against SAP reports
- [ ] Set up email subscriptions
- [ ] Configure mobile app access
- [ ] Create embedded analytics

### Phase 6: Training & Rollout (Weeks 13-14)
- [ ] Train power users
- [ ] Create user guides
- [ ] Record video tutorials
- [ ] Conduct workshop sessions
- [ ] Pilot with 2-3 bays
- [ ] Gather feedback
- [ ] Refine based on feedback
- [ ] Full production rollout

### Phase 7: Optimization (Weeks 15-16)
- [ ] Monitor query performance
- [ ] Optimize slow visuals
- [ ] Review and prune measures
- [ ] Set up performance baselines
- [ ] Configure alerts and thresholds
- [ ] Enable AI insights
- [ ] Implement Q&A feature
- [ ] Plan for version 2 features

---

## 6. TECHNICAL REQUIREMENTS

### 6.1 Software Requirements
- Power BI Desktop (latest version)
- Power BI Pro or Premium licenses
- SQL Server 2016+ or Azure SQL
- Power BI Gateway (for on-premises SQL)
- (Optional) R/Python for advanced analytics
- (Optional) Power Automate for workflows

### 6.2 Data Volume Estimates
- Fact_JobStateLog: ~500K rows/year
- Fact_JobCost: ~200K rows/year
- Fact_FailureEvent: ~50K rows/year
- Dimensions: <100K rows total
- Estimated model size: 2-5 GB
- Refresh time: 10-30 minutes

### 6.3 Performance Optimization
- Use Import mode for <10GB datasets
- Use DirectQuery for real-time requirements
- Implement aggregations for large tables
- Partition fact tables by year/quarter
- Remove unused columns early
- Use DAX Studio for query optimization
- Enable query folding where possible

### 6.4 Security Model
```
Role: Executive
- Access: All data
- Filters: None

Role: Workshop Manager
- Access: All data for assigned workshop
- Filter: Dim_Bay[workshop_id] = USERPRINCIPALNAME()

Role: Bay Engineer
- Access: Data for assigned bay only
- Filter: Dim_Bay[bay_id] IN (UserBays())

Role: Technician
- Access: Own jobs only
- Filter: Fact_JobStateLog[employee_id] = USERPRINCIPALNAME()
```

---

## 7. POWER BI SERVICE CONFIGURATION

### 7.1 Workspace Setup
1. Create Premium workspace "Workshop Control Tower"
2. Set up development/test/production workspaces
3. Configure workspace roles:
   - Admin: IT + Analytics Team
   - Member: Workshop Managers
   - Contributor: Power Users
   - Viewer: All employees

### 7.2 Refresh Schedule
- Incremental refresh: Hourly for last 7 days
- Full refresh: Daily at 2 AM
- On-demand refresh: Available to admins
- Refresh failure alerts: Email to IT team

### 7.3 Distribution
- Embedded in SharePoint intranet
- Mobile app for field access
- Email subscriptions for daily KPIs
- Teams integration for alerts
- Export to PowerPoint for executive briefings

### 7.4 Monitoring
- Usage metrics enabled
- Query performance tracking
- User feedback collection
- Monthly review meetings
- Quarterly roadmap updates

---

## 8. BEST PRACTICES

### 8.1 Dashboard Design
- Follow 5-second rule (key insight visible in 5 sec)
- Use consistent color scheme
- Limit to 7 visuals per page
- Put key KPIs top-left
- Enable drill-through, avoid clutter
- Test on different screen sizes
- Optimize for touch (mobile/tablet)

### 8.2 DAX Optimization
- Use variables to improve readability
- Avoid calculated columns for large tables
- Use SELECTEDVALUE() instead of VALUES()
- Filter before aggregating
- Use KEEPFILTERS() appropriately
- Measure dependencies: Keep shallow
- Document complex logic

### 8.3 Data Modeling
- Star schema over snowflake
- One date table, many relationships
- Avoid bi-directional filters unless necessary
- Use integer keys for relationships
- Denormalize dimensions where appropriate
- Hide unnecessary columns from report view
- Use display folders for organization

### 8.4 Governance
- Version control for PBIX files
- Change log for major updates
- Peer review before deployment
- Backup before major changes
- Test in dev environment first
- Maintain data dictionary
- Regular security audits

---

## 9. SUCCESS METRICS

Track adoption and value of Power BI implementation:

### 9.1 Usage Metrics
- Daily active users (target: >80% of workshop staff)
- Reports accessed per day
- Mobile app usage
- Time spent in dashboards
- Most used reports/pages

### 9.2 Business Impact
- TAT reduction (target: 30-50%)
- Rework rate reduction (target: 40%)
- SLA breach reduction (target: 60%)
- Cost variance improvement
- Decision response time reduction

### 9.3 Data Quality
- Refresh success rate (target: >99%)
- Data latency (target: <1 hour)
- User-reported data issues
- Calculation accuracy vs. SAP
- Completeness of state logging

---

## 10. SUPPORT & MAINTENANCE

### 10.1 Help Desk
- Dedicated email: workshop-analytics@company.com
- Teams channel for quick questions
- Monthly office hours
- Ticket system for bugs/enhancements
- Knowledge base articles

### 10.2 Continuous Improvement
- Quarterly user feedback surveys
- Monthly power user meetings
- Bi-annual feature voting
- Regular performance reviews
- Stay current with Power BI updates

---

## APPENDICES

### A. Naming Conventions
- Tables: PascalCase (Dim_Asset, Fact_JobStateLog)
- Measures: Spaces allowed (Total Maintenance Cost)
- Columns: snake_case (job_id, state_hours)
- Parameters: PascalCase (SelectedYear)

### B. Color Palette
- Primary: #0066CC (Blue)
- Success: #4CAF50 (Green)
- Warning: #FFC107 (Amber)
- Danger: #F44336 (Red)
- Neutral: #9E9E9E (Gray)

### C. Icon Library
- ✓ = On track / Passed
- ⚠ = Warning / Attention needed
- ✗ = Failed / Critical
- ▲ = Increase / Better
- ▼ = Decrease / Worse

### D. Useful Resources
- Power BI Documentation: docs.microsoft.com/power-bi
- DAX Guide: dax.guide
- SQLBI Articles: sqlbi.com
- Power BI Community: community.powerbi.com

---

## CONCLUSION

This implementation guide provides a complete blueprint for deploying a world-class Power BI solution for mining workshop operations. The combination of a robust data model, comprehensive DAX measures, and role-specific dashboards will transform workshop management from reactive to proactive.

Key success factors:
1. **Data Quality**: Clean, timely SQL state machine data
2. **User Adoption**: Training and change management
3. **Iterative Improvement**: Regular feedback and enhancement
4. **Executive Support**: Visible sponsorship and KPI ownership

When properly implemented, this system will:
- Reduce MTTR by 30-50%
- Eliminate 40% of rework
- Improve fleet availability by 5-10%
- Cut maintenance costs by 20-30%
- Provide unprecedented visibility into workshop operations

**Next Steps**: 
1. Review and approve this guide
2. Set up Power BI environment
3. Validate SQL data model
4. Begin Phase 1 implementation
5. Schedule training sessions

---

*Document Version: 1.0*  
*Last Updated: February 2026*  
*Author: Workshop Digital Transformation Team*
