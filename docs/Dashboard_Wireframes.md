# Power BI Dashboard Wireframes & Visual Specifications
## Workshop Control Tower - Detailed Visual Designs

---

## DASHBOARD 1: EXECUTIVE STRATEGIC VIEW

### Page Name: "Executive Overview"
**Target Audience**: C-Suite, Plant Leadership  
**Refresh**: Daily at 6 AM  
**Export**: Enabled  

---

### LAYOUT STRUCTURE
```
┌──────────────────────────────────────────────────────────────────────────┐
│ WORKSHOP CONTROL TOWER - EXECUTIVE DASHBOARD         Last Update: [Live] │
│ ┌──────────────────────────────────────────────────────────────────────┐ │
│ │ Filters: [Date Range ▼] [Machine Category ▼] [Priority ▼]           │ │
│ └──────────────────────────────────────────────────────────────────────┘ │
├──────────────────────────────────────────────────────────────────────────┤
│ ┏━━━━━━━━━━━━┓ ┏━━━━━━━━━━━━┓ ┏━━━━━━━━━━━━┓ ┏━━━━━━━━━━━━━━━━━━━━┓ │
│ ┃ Active Jobs┃ ┃    MTTR    ┃ ┃   Fleet    ┃ ┃ Total Cost YTD     ┃ │
│ ┃            ┃ ┃            ┃ ┃ Availability┃ ┃                    ┃ │
│ ┃    247     ┃ ┃  4.2 days  ┃ ┃   94.2%    ┃ ┃     $12.4M         ┃ │
│ ┃  ▲ +12%    ┃ ┃  ▼ -8%     ┃ ┃   Target:  ┃ ┃   ▲ +5% vs Budget  ┃ │
│ ┃   vs PM    ┃ ┃  Target: 3 ┃ ┃    95%     ┃ ┃                    ┃ │
│ ┗━━━━━━━━━━━━┛ ┗━━━━━━━━━━━━┛ ┗━━━━━━━━━━━━┛ ┗━━━━━━━━━━━━━━━━━━━━┛ │
├──────────────────────────────────┬───────────────────────────────────────┤
│ COST BREAKDOWN (Waterfall)       │ TAT TREND (Line Chart)                │
│ ┌────────────────────────────────┤ ┌─────────────────────────────────────┤
│ │                                │ │ 6 ┬                    Target ─ ─ ─ │
│ │ Budget ┬───┐                   │ │   │         ╱╲                      │
│ │ $12.0M │   │ +$0.5M Labor      │ │ 5 ┤        ╱  ╲      ╱╲             │
│ │        └───┼───┐               │ │   │       ╱    ╲    ╱  ╲            │
│ │            │   │               │ │ 4 ┤      ╱      ╲  ╱    ╲   Actual  │
│ │      -$1.2M│   │ Material      │ │   │     ╱        ╲╱                 │
│ │ Parts      └───┼───┐           │ │ 3 ┼────┬────┬────┬────┬────┬───    │
│ │                │   │ +$0.8M    │ │     Jan  Mar  May  Jul  Sep  Nov   │
│ │            Rework  │           │ │                                      │
│ │                └───┤           │ │ [Tooltip: Click point for details]  │
│ │            $12.4M Actual       │ └─────────────────────────────────────┘
│ └────────────────────────────────┘                                        │
├──────────────────────────────────┴───────────────────────────────────────┤
│ TOP 5 FAILING COMPONENTS (Pareto Chart)                                  │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │                                                               100%      │
│ │ ████████████████████ Fuel Injection (89)            ───────── 80%      │
│ │ █████████ Hyd Pump (42)                   ─────── 60%                  │
│ │ ██████ Turbo (28)                ────── 40%                            │
│ │ ████ Brake System (18)     ──── 20%                                    │
│ │ ███ Suspension (12)    ─── 0%                                          │
│ │ └──[Bars=Count] [Line=Cumulative %]                                    │
│ └────────────────────────────────────────────────────────────────────────┘
├──────────────────────────────────┬───────────────────────────────────────┤
│ WORKSHOP THROUGHPUT              │ FLEET AVAILABILITY FORECAST           │
│ (Clustered Column)               │ (What-If Analysis)                    │
│ ┌────────────────────────────────┤ ┌─────────────────────────────────────┤
│ │ 300┬            ■ Intake       │ │ 98%┬                                │
│ │    │            ■ Dispatch     │ │    │         ╱────────────          │
│ │ 250┤ ┃ ┃        ■ WIP          │ │ 96%┤        ╱                       │
│ │    │ ┃ ┃ ┃ ┃                   │ │    │       ╱   Current Forecast     │
│ │ 200┤ ┃ ┃ ┃ ┃ ┃ ┃              │ │ 94%┤────────────────────────────    │
│ │    │ ┃ ┃ ┃ ┃ ┃ ┃ ┃ ┃          │ │    │     Actual                      │
│ │ 150┼─╂─╂─╂─╂─╂─╂─╂─╂──        │ │ 92%┼────┬────┬────┬────┬────       │
│ │  Jan Feb Mar Apr May Jun       │ │    Today  +7d  +14d +21d +30d      │
│ └────────────────────────────────┘ │ Production ↑ 10%: [Slider: 0]      │
│                                    │ [Scenario shows -2% availability]   │
│                                    └─────────────────────────────────────┘
└──────────────────────────────────────────────────────────────────────────┘
```

### VISUAL SPECIFICATIONS

#### KPI Cards (4x across top)
**Visual Type**: Card with spark line  
**Dimensions**: 320px W x 180px H each  
**Features**:
- Large numeric value (48pt, bold)
- Trend indicator (arrow + percentage)
- Comparison text (vs PM, vs Target, vs Budget)
- Mini trend line (last 12 months)
- Conditional color: Green (good), Red (bad), Yellow (warning)

**Specific Card Settings**:
1. **Active Jobs**
   - Measure: `[Active Jobs]`
   - Comparison: `[Active Jobs] - [PM Active Jobs]`
   - Trend: Green if decreasing (faster throughput)

2. **MTTR**
   - Measure: `[MTTR]`
   - Comparison: `[MTTR] - [Target TAT]`
   - Trend: Green if decreasing

3. **Fleet Availability**
   - Measure: `[Fleet Availability]`
   - Gauge background showing 95% target
   - Red if <90%, Yellow if 90-95%, Green if >95%

4. **Total Cost YTD**
   - Measure: `[YTD Maintenance Cost]`
   - Comparison: `[Cost Variance %]`
   - Red if over budget

#### Cost Waterfall Chart
**Visual Type**: Waterfall  
**Dimensions**: 600px W x 400px H  
**Data**:
- Start: Budgeted Cost
- Increase: Labor variance (if positive)
- Decrease: Material savings, Rework cost, Vendor overrun
- Total: Actual Cost

**Formatting**:
- Increase bars: Green (#4CAF50)
- Decrease bars: Red (#F44336)
- Total bars: Blue (#2196F3)
- Data labels: On all bars
- Connector lines: Dashed gray

**Interactivity**:
- Click bar → Drill to detail table
- Tooltip: Show breakdown by job type

#### TAT Trend Line Chart
**Visual Type**: Line and clustered column  
**Dimensions**: 600px W x 400px H  
**Data**:
- X-axis: Month (last 12 months)
- Y1-axis (line): Actual TAT (days)
- Y1-axis (constant line): Target TAT
- Y2-axis (columns): Job count

**Formatting**:
- Actual line: Solid blue, 3px width
- Target line: Dashed gray, 2px width
- Markers on actual line: Circle, 8px
- Columns: Light gray, 50% opacity
- Data labels: On line only
- Grid lines: Horizontal only, subtle

**Conditional Formatting**:
- Line segments red when above target
- Line segments green when below target

#### Pareto Chart (Top Failing Components)
**Visual Type**: Combo (Column + Line)  
**Dimensions**: Full width, 350px H  
**Data**:
- X-axis: Component name (top 5 by failure count)
- Y1-axis (columns): Failure count
- Y2-axis (line): Cumulative percentage

**Formatting**:
- Columns: Gradient from dark red (highest) to orange (lowest)
- Cumulative line: Black, 3px, with markers
- 80% reference line: Dashed gray
- Sort: Descending by failure count
- Data labels: On both columns and line

**Interactivity**:
- Click column → Drill to failure detail page
- Tooltip: Shows MTBF, last failure date, cost

#### Workshop Throughput (Clustered Column)
**Visual Type**: Clustered column chart  
**Dimensions**: 600px W x 350px H  
**Data**:
- X-axis: Month
- Y-axis: Job count
- Series: Intake (Blue), Dispatch (Green), WIP (Orange)

**Formatting**:
- Column gap: 15%
- Series gap: 5%
- Capacity line: Dashed red at 250 jobs
- Data labels: On all columns
- Legend: Bottom, horizontal

#### Fleet Availability Forecast
**Visual Type**: Line chart with What-If parameter  
**Dimensions**: 600px W x 350px H  
**Data**:
- X-axis: Days (0, +7, +14, +21, +30)
- Y-axis: Availability %
- Actual line (historical)
- Forecast line (projected)
- Scenario line (what-if adjusted)

**What-If Parameter**:
- Slicer: Production change (-20% to +20%)
- Default: 0%
- Updates forecast line in real-time

**Formatting**:
- Actual: Solid blue
- Forecast: Dashed blue
- Scenario: Dotted orange
- Target zone: Shaded green area at 95%+
- Data labels: End points only

---

## DASHBOARD 2: WORKSHOP MANAGER TACTICAL CONTROL

### Page Name: "Workshop Control"
**Target Audience**: Workshop Manager, Operations  
**Refresh**: Every 15 minutes (near real-time)  
**Export**: Enabled  

---

### LAYOUT STRUCTURE
```
┌──────────────────────────────────────────────────────────────────────────┐
│ WORKSHOP TACTICAL CONTROL                    [Refresh: 2 mins ago]       │
│ Filters: [Bay ▼] [Priority ▼] [Date Range ▼] [Job Type ▼]               │
├──────────────────────────────────────────────────────────────────────────┤
│ LIVE WORKSHOP MAP - STATE FLOW SANKEY                                    │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │                                                                         │
│ │ NOTIFIED (45) ═════════════╗                                          │
│ │                      ╔═════╩══▶ TRIAGE (38) ═════╗                    │
│ │                      ║             ╔════════╩══▶ DIAGNOSIS (32)        │
│ │                      ║             ║                 │                 │
│ │                   REWORK (12)◀═════╝                 ▼                 │
│ │                      ║ │                         SCOPING (28)          │
│ │                      ╚═╝                             │                 │
│ │                                                      ▼                 │
│ │                                                 APPROVAL (22)          │
│ │                                                      │                 │
│ │                                                      ▼                 │
│ │                                              PROCUREMENT (56) ◄─Thick  │
│ │                                                      │                 │
│ │                                                      ▼                 │
│ │                                               BAY ASSIGN (18)          │
│ │                                                      │                 │
│ │                                                      ▼                 │
│ │                                              DISASSEMBLY (24)          │
│ │                                                      │                 │
│ │                                                      ▼                 │
│ │                                                 REPAIR (31)            │
│ │                                                      │                 │
│ │                                                      ▼                 │
│ │                                                ASSEMBLY (19)           │
│ │                                                      │                 │
│ │                                                      ▼                 │
│ │                                                QA TEST (14)            │
│ │                                                      │                 │
│ │                                                      ▼                 │
│ │                                                DISPATCH (8/day)        │
│ │                                                                         │
│ │ [Flow thickness = Job volume] [Red flows = Bottleneck (>48h avg)]     │
│ └────────────────────────────────────────────────────────────────────────┘
├──────────────────────────────────────────────────────────────────────────┤
│ STATE AGING HEATMAP                                                      │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │ State Name      │ <24h │24-48h│48-72h│ >72h │>1wk │ Total │Avg Hours│ │
│ ├─────────────────┼──────┼──────┼──────┼──────┼─────┼───────┼─────────┤ │
│ │ Notified        │  42  │   3  │   0  │   0  │  0  │   45  │   8.2   │ │
│ │ Triage          │  35  │   2  │   1  │   0  │  0  │   38  │  12.1   │ │
│ │ Diagnosis       │  28  │   3  │   1  │   0  │  0  │   32  │  15.7   │ │
│ │ Procurement     │  12  │  18  │  14  │   8  │  4  │   56  │  67.3   │◄─RED
│ │ Bay Assignment  │  16  │   2  │   0  │   0  │  0  │   18  │  10.5   │ │
│ │ Disassembly     │  20  │   3  │   1  │   0  │  0  │   24  │  18.2   │ │
│ │ Repair          │  22  │   6  │   2  │   1  │  0  │   31  │  28.4   │ │
│ │ Assembly        │  17  │   2  │   0  │   0  │  0  │   19  │  14.3   │ │
│ │ QA Testing      │  13  │   1  │   0  │   0  │  0  │   14  │   9.8   │ │
│ │ Rework          │   8  │   3  │   1  │   0  │  0  │   12  │  22.1   │ │
│ └─────────────────────────────────────────────────────────────────────────┘
│ [Green: <24h] [Yellow: 24-48h] [Orange: 48-72h] [Red: >72h] [DarkRed: >1wk]
├────────────────────────────┬─────────────────────────────────────────────┤
│ BAY UTILIZATION (Gauge)    │ BOTTLENECK ANALYSIS                         │
│ ┌──────────────────────────┤ (Horizontal Bar - Sorted by Avg Time)       │
│ │ Engine Bay      ╔════╗   │ ┌───────────────────────────────────────────┤
│ │           87%   ║████║   │ │ Procurement      ████████████ 67.3h       │
│ │                 ╚════╝   │ │ Repair           ██████ 28.4h              │
│ │ Hydraulic Bay   ╔════╗   │ │ Rework           █████ 22.1h               │
│ │           92%   ║████║   │ │ Disassembly      ████ 18.2h                │
│ │                 ╚════╝   │ │ Diagnosis        ███ 15.7h                 │
│ │ Electrical Bay  ╔════╗   │ │ Assembly         ███ 14.3h                 │
│ │           78%   ║███░║   │ │ Triage           ██ 12.1h                  │
│ │                 ╚════╝   │ │ Bay Assignment   ██ 10.5h                  │
│ │ Clean Room      ╔════╗   │ │ QA Testing       ██ 9.8h                   │
│ │           68%   ║██░░║   │ │ Notified         █ 8.2h                    │
│ │                 ╚════╝   │ │ └─────────────────────────────────────────┘
│ └──────────────────────────┘ │ [Red bar if > SLA] [Click to drill]       │
│ [Red zone: >95%]             │                                             │
│ [Amber: 85-95%]              │                                             │
│ [Green: <85%]                │                                             │
├──────────────────────────────┴─────────────────────────────────────────────┤
│ DAILY PERFORMANCE - LAST 30 DAYS (Multi-Line Chart)                       │
│ ┌────────────────────────────────────────────────────────────────────────┐ │
│ │ 50 ┬                                ─ ─ Jobs Received                  │ │
│ │    │                    ╱╲         ─── Jobs Dispatched                 │ │
│ │ 40 ┤         ╱╲        ╱  ╲       ─ ─ WIP Level                        │ │
│ │    │        ╱  ╲      ╱    ╲  ╱╲                                       │ │
│ │ 30 ┤   ╱╲  ╱    ╲╱╲  ╱      ╲╱  ╲   ╱╲                                 │ │
│ │    │  ╱  ╲╱              ╲╱       ╲ ╱  ╲                               │ │
│ │ 20 ┤ ╱                              ╲    ╲                             │ │
│ │    │╱                                                                   │ │
│ │ 10 ┼────┬────┬────┬────┬────┬────┬────┬────                           │ │
│ │    -30d -25d -20d -15d -10d  -5d  Today                                │ │
│ └────────────────────────────────────────────────────────────────────────┘ │
│ [Hover for daily breakdown] [Click to see job list]                       │
└──────────────────────────────────────────────────────────────────────────┘
```

### VISUAL SPECIFICATIONS

#### Sankey Diagram (State Flow)
**Visual Type**: Sankey diagram (custom visual)  
**Dimensions**: Full width, 600px H  
**Data**:
- Source: From State
- Destination: To State
- Value: Job count
- Link color: By source state

**Formatting**:
- Node width: 30px
- Node labels: Inside nodes, white text
- Link opacity: 0.5
- Highlight on hover: Full opacity
- Rework loops: Red color
- Bottleneck flows (>48h avg): Orange color

**Interactivity**:
- Click node → Filter all visuals to that state
- Hover link → Tooltip shows avg time, job count, cost
- Right-click node → Drill to job list

#### State Aging Heatmap
**Visual Type**: Matrix  
**Dimensions**: Full width, 400px H  
**Data**:
- Rows: State name
- Columns: Time buckets (<24h, 24-48h, 48-72h, >72h, >1wk)
- Values: Job count
- Additional column: Average hours

**Conditional Formatting**:
- <24h: Green (#4CAF50)
- 24-48h: Yellow (#FFEB3B)
- 48-72h: Orange (#FF9800)
- >72h: Red (#F44336)
- >1wk: Dark Red (#B71C1C)

**Formatting**:
- Font: 11pt for counts, bold
- Totals: Right column, bold
- Zebra striping: Light gray alternate rows
- Heat intensity: Based on count within bucket

**Interactivity**:
- Click cell → Drill to job detail page
- Show/hide totals toggle

#### Bay Utilization Gauges
**Visual Type**: Gauge (4x in grid)  
**Dimensions**: 250px W x 200px H each  
**Data**:
- Value: Bay utilization %
- Target: 85%
- Maximum: 100%

**Formatting**:
- Gauge arc: 180 degrees
- Colors:
  - 0-85%: Green
  - 85-95%: Amber
  - 95-100%: Red
- Value label: Large, center, with % symbol
- Target line: Dashed gray

#### Bottleneck Analysis Bar Chart
**Visual Type**: Horizontal bar chart  
**Dimensions**: 600px W x 400px H  
**Data**:
- Y-axis: State name (all 14 states)
- X-axis: Average hours in state
- Sort: Descending by hours

**Conditional Formatting**:
- Bar color:
  - Red if hours > SLA for that state
  - Amber if hours > 80% of SLA
  - Green if within SLA
- Data labels: End of bar, showing hours

**Reference Lines**:
- SLA threshold line for selected state (if single select)

**Interactivity**:
- Click bar → Filter dashboard to that state
- Tooltip: Shows job count, max time, min time

#### Daily Performance Line Chart
**Visual Type**: Line chart (3 series)  
**Dimensions**: Full width, 300px H  
**Data**:
- X-axis: Date (last 30 days)
- Y-axis: Job count
- Series:
  - Jobs Received (Dashed blue)
  - Jobs Dispatched (Solid green)
  - WIP Level (Dotted orange)

**Formatting**:
- Line width: 2px
- Markers: Circle, 6px
- Fill area under WIP line: 10% opacity orange
- Grid lines: Horizontal only
- Legend: Top right

**Interactivity**:
- Zoom: Enabled
- Cross-filter: Click point to filter by date
- Tooltip: Shows breakdown by priority

---

## DASHBOARD 3: BAY ENGINEER OPERATIONAL VIEW

### Page Name: "My Bay Operations"
**Target Audience**: Bay Engineers, Technicians  
**Refresh**: Every 5 minutes  
**Mobile**: Optimized  

---

### LAYOUT STRUCTURE
```
┌──────────────────────────────────────────────────────────────────────────┐
│ MY BAY: [ENGINE BAY]                           Engineer: [John Doe]      │
│ [Today] [This Week] [Show Completed: ☐]        [Auto-refresh: ON]        │
├──────────────────────────────────────────────────────────────────────────┤
│ MY ACTIVE JOBS                                                            │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │Job ID  │Asset    │Customer│State       │Hours│Status  │Priority│Action│
│ ├────────┼─────────┼────────┼────────────┼─────┼────────┼────────┼──────┤
│ │J-12345 │HD785-01 │MineCo  │Disassembly │ 8.2 │On Track│ Normal │[View]│
│ │        │         │        │            │     │   ✓    │   🟢   │      │
│ ├────────┼─────────┼────────┼────────────┼─────┼────────┼────────┼──────┤
│ │J-12387 │CAT793-2 │BigHaul │Procurement │52.1 │Delayed │  High  │[View]│
│ │        │         │        │            │     │   ⚠    │   🟡   │      │
│ ├────────┼─────────┼────────┼────────────┼─────┼────────┼────────┼──────┤
│ │J-12401 │EX5600-4 │MegaMine│QA Testing  │12.0 │Rework  │Emergency[View]│
│ │        │         │        │            │     │   ✗    │   🔴   │      │
│ ├────────┼─────────┼────────┼────────────┼─────┼────────┼────────┼──────┤
│ │J-12408 │HD1500-7 │MineCo  │Repair      │18.5 │On Track│  High  │[View]│
│ │        │         │        │            │     │   ✓    │   🟡   │      │
│ └────────────────────────────────────────────────────────────────────────┘
│ [14 total jobs] [3 delayed] [1 needs approval]  [Sort▼] [Filter▼]        │
├──────────────────────────────────────────────────────────────────────────┤
│ PENDING ACTIONS - IMMEDIATE ATTENTION REQUIRED                           │
│ ┌─────────────────────┬────────────────────────┬────────────────────────┐│
│ │ ⚠ 3 JOBS            │ ✓ 2 PARTS              │ ✗ 1 JOB                ││
│ │   NEED APPROVAL     │   ARRIVED TODAY        │   FAILED QA            ││
│ │                     │                        │                        ││
│ │ J-12399 - Estimate  │ SKU-PL-001 for J-12387 │ J-12401 - Retest       ││
│ │ J-12405 - Scope     │ SKU-BR-002 for J-12387 │ Required               ││
│ │ J-12410 - Overtime  │                        │                        ││
│ │                     │                        │                        ││
│ │ [Review Now →]      │ [Issue Parts →]        │ [View Details →]       ││
│ └─────────────────────┴────────────────────────┴────────────────────────┘│
├────────────────────────────┬─────────────────────────────────────────────┤
│ TIME TRACKING              │ JOB TIMELINE - NEXT 5 DAYS (Gantt)         │
│ (Actual vs Standard)       │ ┌───────────────────────────────────────────┤
│ ┌──────────────────────────┤ │       Mon   Tue   Wed   Thu   Fri       │
│ │                          │ │ J-12345 ████████░░                       │
│ │ J-12345 ██████████ 8.2h  │ │ J-12387 ░░░░░░░░░░████████ (parts wait) │
│ │ Std:    ████████ 6.0h    │ │ J-12401 ██████                           │
│ │         ─────────────    │ │ J-12408     ██████████████               │
│ │ J-12387 ████░░░░ 52.1h   │ │ J-12412          ████████                │
│ │ Std:    ██ 12.0h         │ │ ├───────────────────────────────────────┤
│ │         ─────────────    │ │ Legend:                                  │
│ │ J-12401 ████████ 12.0h   │ │ ████ Work scheduled                      │
│ │ Std:    ████ 8.0h        │ │ ░░░░ Waiting (parts/approval)            │
│ │         ─────────────    │ │ [Click to expand weekly view]            │
│ │ J-12408 ████████ 18.5h   │ └───────────────────────────────────────────┘
│ │ Std:    ████████ 16.0h   │                                             │
│ │         ─────────────    │                                             │
│ │ [Red = Over standard]    │                                             │
│ │ [Green = Under standard] │                                             │
│ └──────────────────────────┘                                             │
├──────────────────────────────────────────────────────────────────────────┤
│ CURRENT JOB SOP CHECKLIST (if single job selected)                       │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │ Job: J-12345 | Asset: HD785-01 | State: Disassembly                    │
│ │ SOP: SOP-ENG-008 - Engine Disassembly Procedure                        │
│ ├────────────────────────────────────────────────────────────────────────┤
│ │ ☑ 1. Tag and photograph all electrical connections                     │
│ │ ☑ 2. Drain all fluids (oil, coolant) - disposal ticket: DT-2401        │
│ │ ☐ 3. Remove turbocharger assembly - torque: 180 Nm                     │
│ │ ☐ 4. Disconnect fuel injection lines - use caps                        │
│ │ ☐ 5. Lift cylinder head - use overhead crane, 2-ton capacity           │
│ │ ☐ 6. Inspect cylinder walls for scoring - record measurements          │
│ │ ☐ 7. Store all components in labeled bins                              │
│ │ ☐ 8. Complete disassembly report - attach photos                       │
│ │ ├────────────────────────────────────────────────────────────────────┤ │
│ │ │ Progress: ████░░░░░░░░░░ 25% (2 of 8 steps)                       │ │
│ │ │ [Cannot advance to next state until 100% complete]                 │ │
│ │ │ [Mark Step 3 Complete] [View Full SOP Document]                    │ │
│ │ └────────────────────────────────────────────────────────────────────┘ │
│ └────────────────────────────────────────────────────────────────────────┘
└──────────────────────────────────────────────────────────────────────────┘
```

### VISUAL SPECIFICATIONS

#### My Active Jobs Table
**Visual Type**: Table with conditional formatting  
**Dimensions**: Full width, 300px H  
**Data**:
- Columns: Job ID, Asset, Customer, State, Hours, Status, Priority, Action
- Filtered: Current user's bay + active jobs only
- Sorted: Priority (Emergency first), then Hours (descending)

**Conditional Formatting**:
- Status column:
  - ✓ (green) = On track
  - ⚠ (yellow) = Delayed
  - ✗ (red) = Critical issue
- Priority column:
  - 🔴 Emergency
  - 🟡 High
  - 🟢 Normal
- Hours column:
  - Red background if >SLA

**Interactivity**:
- Click row → Select job (updates SOP checklist below)
- Click [View] → Navigate to job detail page
- Right-click → Export, add comment

#### Pending Actions Cards
**Visual Type**: Card with action button  
**Dimensions**: 3 cards, 350px W x 250px H each  
**Data**:
- Card 1: Jobs needing approval (count + list)
- Card 2: Parts arrived today (count + list)
- Card 3: Jobs failed QA (count + list)

**Styling**:
- Warning triangle icon (large, top)
- Count number (large, bold)
- List of items (scrollable if >3)
- Action button (bottom, full width)

**Alerts**:
- Red border if any count >0
- Desktop notification if new item added

#### Time Tracking Chart
**Visual Type**: Bullet chart (horizontal)  
**Dimensions**: 400px W x 400px H  
**Data**:
- Category: Job ID
- Value: Actual hours
- Target: Standard hours
- Maximum: 2x standard hours

**Formatting**:
- Actual bar:
  - Green if ≤ standard
  - Red if > standard
- Standard marker: Vertical line, black
- Background ranges:
  - 0-100% standard: Light green
  - 100-150%: Light yellow
  - 150-200%: Light red

#### Job Timeline Gantt
**Visual Type**: Gantt chart (custom visual)  
**Dimensions**: 600px W x 300px H  
**Data**:
- Tasks: Job IDs
- Start: Current timestamp
- Duration: Estimated remaining time
- Dependencies: None (parallel)

**Formatting**:
- Work bars: Solid blue
- Waiting bars: Striped gray
- Current time: Red vertical line
- Weekend shading: Light gray background
- Milestones: Diamond markers

**Interactivity**:
- Drag bar to reschedule (if permissions allow)
- Hover → Tooltip with details
- Click → Select job

#### SOP Checklist (Conditional Display)
**Visual Type**: Custom HTML visual / table  
**Dimensions**: Full width, 400px H  
**Data**:
- SOP steps for current job's state
- Completion status per step
- Notes/measurements per step

**Functionality**:
- Checkbox to mark complete
- Cannot advance state unless 100% complete
- Timestamp and user recorded on check
- Mandatory vs optional steps indicated

**Integration**:
- Linked to SQL: sop_execution table
- Real-time update to database
- Audit trail for compliance

---

## DASHBOARD 4: RELIABILITY ENGINEER VIEW

### Page Name: "Failure Intelligence"
**Target Audience**: Reliability Engineers  
**Refresh**: Daily  
**Advanced**: ML-powered insights  

---

### LAYOUT STRUCTURE
```
┌──────────────────────────────────────────────────────────────────────────┐
│ RELIABILITY INTELLIGENCE CENTER                                          │
│ Filters: [Machine Category ▼] [Time Period: Last 24 Months ▼]           │
│          [Failure Severity ▼] [Operating Environment ▼]                 │
├────────────┬────────────┬────────────┬────────────────────────────────────┤
│   MTBF     │   MTTR     │  Failure   │  Reliability Score                │
│ 2,847 hrs  │  4.2 days  │   Rate     │                                   │
│  ▲ +12%    │  ▼ -8%     │  0.035     │        87.3                       │
│  vs Target │  Target: 3 │ failures/  │    ██████████████████░░           │
│  2,500 hrs │            │  1000h     │    Excellent ▲ +3.2 pts           │
└────────────┴────────────┴────────────┴────────────────────────────────────┘
├──────────────────────────────────────────────────────────────────────────┤
│ FAILURE MODE PARETO ANALYSIS (Combo Chart)                              │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │ 100┬                                               ─────── 100%        │
│ │    │                                         ─────── 80%               │
│ │  80┤████████ Fuel System (89)        ─────── 60%                       │
│ │    │                          ──────  40%                              │
│ │  60┤         ██████ Hydraulic ──── 20%                                 │
│ │    │                     Pump (42)                                     │
│ │  40┤                ████ Turbo (28)                                    │
│ │    │                     ███ Brake (18)                                │
│ │  20┤                         ██ Suspension (12)                        │
│ │    │                            █ Electrical (8)                       │
│ │   0┼────┴────┴────┴────┴────┴────┴────┴────                           │
│ │    [Bars: Failure Count] [Line: Cumulative %]                         │
│ │    [80% line shows vital few]                                         │
│ └────────────────────────────────────────────────────────────────────────┘
├──────────────────────────────┬───────────────────────────────────────────┤
│ COMPONENT RELIABILITY MATRIX │ FAILURE TREND ANALYSIS (24 Months)       │
│ (Scatter Plot)               │ (Multi-Line Time Series)                  │
│ ┌────────────────────────────┤ ┌─────────────────────────────────────────┤
│ │ 5┬ High Cost│              │ │ 15┬                                     │
│ │  │ Low MTBF │              │ │   │  ╱╲    Fuel System                  │
│ │ 4┤    ●     │●  ●          │ │ 12┤ ╱  ╲  ╱╲     ╱╲                    │
│ │  │          │              │ │   │╱    ╲╱  ╲   ╱  ╲                   │
│ │ 3┤  ●  ●    │    ●         │ │  9┤          ╲ ╱    ╲   Hydraulics     │
│ │  │   ●●     │  ●●●         │ │   │           ╲      ╲ ╱╲  ╱╲          │
│ │ 2┤●●●       │●●●●●●        │ │  6┤                  ╲  ╲╱  ╲         │
│ │  │──────────┼──────────    │ │   │                   ╲               │
│ │ 1┤  Low Cost│ High Cost    │ │  3┤        Electrical ─────────────    │
│ │  │ High MTBF│ High MTBF    │ │   │                                     │
│ │  ├──────────┼──────────    │ │  0┼─┬──┬──┬──┬──┬──┬──┬──┬──┬──┬──     │
│ │    500  1500 2500 3500     │ │    2y 18m 12m  6m Today                │
│ │       MTBF (hours)          │ │                                         │
│ │ [Size = Replacement Cost]   │ │ [Shows seasonal patterns]              │
│ │ [Color = Failure Trend]     │ │ [Anomaly detection enabled]            │
│ └────────────────────────────┘ └─────────────────────────────────────────┘
├──────────────────────────────────────────────────────────────────────────┤
│ PREDICTIVE HEALTH ALERTS - AI-POWERED RECOMMENDATIONS                    │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │Asset    │Component      │Op.Hours│Risk Score│Prediction│Action        ││
│ ├─────────┼───────────────┼────────┼──────────┼──────────┼──────────────┤│
│ │HD785-01 │Fuel Injection │ 12,458 │   0.87   │Likely    │Schedule PM  ││
│ │         │System         │        │   🔴     │fail in   │within 100h  ││
│ │         │               │        │          │150h      │             ││
│ ├─────────┼───────────────┼────────┼──────────┼──────────┼──────────────┤│
│ │CAT793-2 │Hydraulic Pump │  8,234 │   0.76   │Monitor   │Inspect at   ││
│ │         │               │        │   🟡     │closely   │next PM      ││
│ ├─────────┼───────────────┼────────┼──────────┼──────────┼──────────────┤│
│ │EX5600-4 │Turbo Bearing  │ 15,012 │   0.68   │Watch     │Check oil    ││
│ │         │               │        │   🟡     │trend     │analysis     ││
│ ├─────────┼───────────────┼────────┼──────────┼──────────┼──────────────┤│
│ │HD1500-7 │Brake System   │  6,789 │   0.92   │Critical  │Immediate    ││
│ │         │               │        │   🔴     │failure   │inspection   ││
│ │         │               │        │          │risk      │required     ││
│ └────────────────────────────────────────────────────────────────────────┘
│ [Powered by ML model trained on 5 years of failure data]                 │
│ [Confidence interval: 85%] [Last model update: 2 days ago]               │
├──────────────────────────────────────────────────────────────────────────┤
│ SURVIVAL CURVE (Weibull Analysis)                                        │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │100%┬                                                                   │
│ │    │ ─────────────                                                     │
│ │ 90%┤              ╲                                                    │
│ │    │               ╲        Fuel Injection System                      │
│ │ 80%┤                ╲                                                  │
│ │    │                 ╲                                                 │
│ │ 70%┤                  ╲                                                │
│ │    │                   ╲╲                                              │
│ │ 60%┤                     ╲╲                                            │
│ │    │                       ╲╲                                          │
│ │ 50%┤                         ╲╲                                        │
│ │    │                           ╲╲╲                                     │
│ │ 40%┤                              ╲╲╲                                  │
│ │    │                                 ╲╲╲                               │
│ │ 30%┤                                    ╲╲╲                            │
│ │    ├────┬────┬────┬────┬────┬────┬────┬────                           │
│ │      0  2K  4K  6K  8K  10K 12K 14K                                    │
│ │                 Operating Hours                                        │
│ │                                                                         │
│ │ [Characteristic Life (η): 8,500 hours]                                │
│ │ [Shape Parameter (β): 2.1 - Wear-out phase]                           │
│ │ [Confidence Band: 95%]                                                 │
│ └────────────────────────────────────────────────────────────────────────┘
└──────────────────────────────────────────────────────────────────────────┘
```

### VISUAL SPECIFICATIONS

#### MTBF/MTTR KPI Cards
**Visual Type**: Multi-row card  
**Features**:
- Large metric value
- Trend vs previous period
- Comparison to target/benchmark
- Spark line (last 12 months)

#### Failure Pareto
**Visual Type**: Combo chart (column + line)  
**Purpose**: 80/20 analysis  
**Formatting**:
- Columns: Descending by count
- Line: Cumulative percentage
- 80% reference line highlighted

#### Component Reliability Matrix
**Visual Type**: Scatter chart  
**Axes**:
- X: MTBF (hours)
- Y: Criticality score (1-5)
- Size: Replacement cost
- Color: Failure trend (↑ red, → yellow, ↓ green)

**Quadrants**:
- High criticality, Low MTBF: **Immediate focus**
- High criticality, High MTBF: Monitor
- Low criticality, Low MTBF: Standard maintenance
- Low criticality, High MTBF: Optimal

#### Predictive Alerts Table
**Visual Type**: Table with AI insights  
**Features**:
- Risk score (ML-generated)
- Confidence indicator
- Recommended action
- Link to create PM work order

**Alerts**:
- Email notification for critical scores
- Integration with SAP PM to auto-create orders

#### Survival Curve
**Visual Type**: Area chart with Weibull distribution  
**Purpose**: Reliability modeling  
**Features**:
- Characteristic life marker
- Confidence bands
- Failure probability calculation
- Useful for replacement planning

---

## DASHBOARD 5: COST CONTROL VIEW

### Page Name: "Cost & Variance Analysis"
**Target Audience**: Finance, Controllers  
**Refresh**: Daily after SAP sync  
**Currency**: USD  

---

### LAYOUT STRUCTURE
```
┌──────────────────────────────────────────────────────────────────────────┐
│ MAINTENANCE COST CONTROL & VARIANCE ANALYSIS                             │
│ Filters: [Fiscal Period ▼] [Cost Center ▼] [Budget Version ▼]           │
├──────────────────────────────────────────────────────────────────────────┤
│ COST WATERFALL - BUDGET TO ACTUAL (Bridge Chart)                        │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │ $14M┬                                                                  │
│ │     │                                                                   │
│ │ $13M┤ ┏━━━━━┓                                                         │
│ │     │ ┃$12.0M┃       ╔═════╗                                          │
│ │ $12M┤ ┃ Bdgt ┃─┬─────╢     ║     ╔═════╗                              │
│ │     │ ┗━━━━━┛ │     ║$0.5M║     ║     ║    ╔══════╗                   │
│ │ $11M┤         │Labor║  +  ║     ║     ║    ║      ║     ╔══════╗      │
│ │     │         └─────╜     ║     ║     ║    ║      ║     ║      ║      │
│ │ $10M┤                     ║     ║     ║    ║      ║     ║ $0.8M║      │
│ │     │                  Material║     ║    ║Vendor║     ║Rework║      │
│ │  $9M┤                  $-1.2M  ║Parts║    ║$0.3M ║     ║  +   ║      │
│ │     │                     ║  -  ║ $0.1M    ║  +   ║     ║      ║ Actual│
│ │  $8M┤                     ╚═════╝ +  ║     ║      ║     ║      ║$12.4M │
│ │     │                           ╚═════╝     ╚══════╝     ╚══════╝      │
│ │  $7M┼────────────────────────────────────────────────────────────      │
│ │                                                                         │
│ │ [Green bars: Favorable] [Red bars: Unfavorable] [Blue: Total]         │
│ │ [Click bar to drill into transactions]                                │
│ └────────────────────────────────────────────────────────────────────────┘
├──────────────────────────────┬───────────────────────────────────────────┤
│ COST BY CATEGORY (Treemap)   │ VARIANCE HEATMAP                          │
│ Size: $ Amount | Color: Var% │ (Matrix: Job Type × Cost Type)            │
│ ┌────────────────────────────┤ ┌─────────────────────────────────────────┤
│ │┌──────────────┬────────────┤ │         │Labor│Matrl│Vendor│Ovhd│Total││
│ ││              │  Material  ││ ├─────────┼─────┼─────┼──────┼────┼─────┤│
│ ││   Labor      │   $4.2M    ││ │Breakdown│ -8% │ +15%│  +5% │ +2%│ +3% ││
│ ││   $5.8M      │  (+12%)    ││ │Overhaul │ +3% │  -5%│  +8% │ +1%│ +2% ││
│ ││  (+5%)       ├────────────┤│ │PM       │ +1% │  -2%│   0% │  0%│ -1% ││
│ ││              │  Vendor    ││ │Inspect  │  0% │  +1%│   0% │  0%│  0% ││
│ ││              │   $1.8M    ││ │Rebuild  │+12% │ +22%│ +18% │ +8%│+18% ││
│ │├──────────────┤  (+18%)    ││ └─────────────────────────────────────────┘
│ ││ Overhead     │            ││ [Red: >10% over] [Yellow: 5-10%]          │
│ ││  $0.6M       │            ││ [Green: Under budget]                     │
│ ││  (+2%)       │            ││                                            │
│ │└──────────────┴────────────┘│                                            │
│ │[Drill down to SKU level]    │                                            │
│ └────────────────────────────┘                                             │
├──────────────────────────────────────────────────────────────────────────┤
│ REWORK COST ANALYSIS - COST LEAKAGE TRACKING                             │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │Month│Total Cost│Rework $│Leakage %│YTD Leak│Root Cause (Top 3)        ││
│ ├─────┼──────────┼────────┼─────────┼────────┼──────────────────────────┤│
│ │Jan  │ $1,200K  │ $180K  │  15.0%  │ $180K  │QA Process, Parts Quality ││
│ │Feb  │ $1,100K  │ $132K  │  12.0%  │ $312K  │Parts Quality, Training   ││
│ │Mar  │ $1,050K  │ $105K  │  10.0%  │ $417K  │QA Process, Procedures    ││
│ │Apr  │ $1,150K  │ $138K  │  12.0%  │ $555K  │Parts Quality             ││
│ │May  │ $1,080K  │  $97K  │   9.0%  │ $652K  │Training                  ││
│ │Jun  │ $1,120K  │ $101K  │   9.0%  │ $753K  │Procedures                ││
│ │ ▼   │    ▼     │   ▼    │    ▼    │   ▼    │                          ││
│ │Total│$12,400K  │$1,488K │  12.0%  │$1,488K │ [View Details →]         ││
│ └────────────────────────────────────────────────────────────────────────┘
│ [Trend: ▼ Improving] [Target: <5%] [Action Plan: Link to initiatives]    │
├──────────────────────────────────────────────────────────────────────────┤
│ COST PER ASSET - TOP 10 (Horizontal Bar)                                 │
│ ┌────────────────────────────────────────────────────────────────────────┤
│ │ HD785-01  ████████████████████████████ $487K  (18 jobs)               │
│ │ CAT793-2  ████████████████████ $358K  (12 jobs)                        │
│ │ EX5600-4  ██████████████████ $342K  (9 jobs)                           │
│ │ HD1500-7  ████████████████ $298K  (14 jobs)                            │
│ │ 793F-AC   ██████████████ $276K  (8 jobs)                               │
│ │ 777D-01   ████████████ $245K  (11 jobs)                                │
│ │ PC8000-6  ██████████ $218K  (6 jobs)                                   │
│ │ D11T-CR5  ████████ $187K  (7 jobs)                                     │
│ │ 994K-L03  ██████ $156K  (5 jobs)                                       │
│ │ WA1200-6  ████ $134K  (4 jobs)                                         │
│ │ [Shows TCO over period] [Click to see job breakdown]                   │
│ └────────────────────────────────────────────────────────────────────────┘
└──────────────────────────────────────────────────────────────────────────┘
```

### VISUAL SPECIFICATIONS

#### Cost Waterfall
**Purpose**: Variance decomposition  
**Key Features**:
- Starting point: Budgeted cost
- Increases: Green bars going up
- Decreases: Red bars going down
- Connector lines between bars
- Annotations for major variances
- Ending point: Actual cost

**Interactivity**:
- Click bar → Drill to transaction detail
- Tooltip: Shows %, job count, primary drivers

#### Cost Treemap
**Hierarchy**: Category → Job Type → Component → SKU  
**Formatting**:
- Rectangle size: Proportional to $ amount
- Color intensity: Based on variance %
  - Green gradient: Under budget
  - Red gradient: Over budget

#### Variance Heatmap
**Purpose**: Multi-dimensional variance view  
**Layout**: Matrix visual  
**Conditional Formatting**:
- Red: >10% over budget
- Orange: 5-10% over
- Yellow: 0-5% over
- Light green: 0-5% under
- Green: >5% under

**Values**: Percentage variance, hover for $ amounts

#### Rework Analysis Table
**Purpose**: Track hidden costs  
**Features**:
- Monthly trend
- YTD accumulation
- Leakage % (rework/total)
- Root cause column with icons
- Link to corrective actions

**Alerts**:
- Email if monthly leakage >15%
- Dashboard alert if trending upward

#### Cost per Asset Bar Chart
**Purpose**: Identify high-maintenance assets  
**Data**:
- Top 10 assets by total cost
- Sorted descending
- Shows job count in label
- Cost per operating hour in tooltip

**Decisions Enabled**:
- Replace vs. repair analysis
- Asset retirement planning
- Fleet composition optimization

---

## CROSS-DASHBOARD FEATURES

### Global Features Applied to All Dashboards

#### 1. Filter Synchronization
- Date range filter: Syncs across all pages
- Machine category: Persistent selection
- Reset filters button: Top right corner

#### 2. Drill-Through Actions
- From any visual → Job Detail page
- From component → Component history page
- From cost → Transaction detail page
- From state → Job list for that state

#### 3. Bookmarks
- Predefined views:
  - "Last Month Performance"
  - "Critical Jobs Only"
  - "Cost Overruns"
  - "Quality Issues"
- User can save custom bookmarks

#### 4. Export Options
- Export to PowerPoint: Enabled on executive pages
- Export to Excel: Enabled on all tables
- Export to PDF: Full dashboard export
- Scheduled email: Daily/weekly/monthly subscriptions

#### 5. Mobile Optimization
- Responsive layouts for all pages
- Touch-friendly controls
- Simplified visuals for mobile view
- Native mobile app support

#### 6. Accessibility
- High contrast mode
- Screen reader support
- Keyboard navigation
- Alt text on all visuals
- WCAG 2.1 AA compliant

#### 7. Performance
- <3 second load time target
- Lazy loading for heavy visuals
- Cached datasets where possible
- Query reduction strategies

#### 8. Security
- Row-level security by bay/workshop
- Column-level security for cost data
- Audit trail of access
- Sensitivity labels on cost pages

---

## ADDITIONAL DRILL-THROUGH PAGES

### Job Detail Page
**Purpose**: Complete job lifecycle view  
**Triggered by**: Click any job ID  

**Content**:
- Job header (ID, asset, customer, dates)
- State transition timeline (visual)
- Cost breakdown table
- Labor hours log
- Parts consumed list
- SOP compliance checklist
- QA inspection results
- Photos/attachments gallery
- Comments/notes thread

### Component History Page
**Purpose**: Complete component lifecycle  
**Triggered by**: Click component in failure analysis  

**Content**:
- Component specifications
- All jobs involving this component
- Failure history timeline
- MTBF/MTTR trends
- Cost trends
- Vendor information
- Stock levels
- Recommended actions

### Bay Performance Page
**Purpose**: Deep dive into bay operations  
**Triggered by**: Click bay in utilization chart  

**Content**:
- Bay utilization over time
- Technician assignments
- Job throughput
- Quality metrics (rework %)
- Cost efficiency
- Equipment/tools inventory
- Capacity planning

---

## THEME & BRANDING

### Color Palette
- **Primary**: #0066CC (Professional Blue)
- **Success**: #4CAF50 (Green)
- **Warning**: #FFC107 (Amber)
- **Danger**: #F44336 (Red)
- **Neutral**: #9E9E9E (Gray)
- **Background**: #FFFFFF (White)
- **Card Background**: #F5F5F5 (Light Gray)

### Typography
- **Headers**: Segoe UI Bold, 18-24pt
- **Body**: Segoe UI Regular, 11pt
- **KPI Values**: Segoe UI Bold, 36-48pt
- **Labels**: Segoe UI Semibold, 10pt

### Icons
- ✓ Success/Complete
- ⚠ Warning/Attention
- ✗ Error/Failed
- ▲ Increase/Better
- ▼ Decrease/Improvement
- → Stable/No change
- 🔴 Critical priority
- 🟡 High priority
- 🟢 Normal priority

---

*End of Dashboard Wireframes Document*  
*Version 1.0 - February 2026*
