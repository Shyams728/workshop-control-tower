// Workshop Control Tower - DAX Measures Library
// Tabular Editor C# Script Format


// Rename tables to match DAX measures format
// Run this script to rename your tables to the expected names

Output("\n=== RENAMING TABLES TO MATCH DAX MEASURES FORMAT ===");

// Dictionary mapping current table names to desired names
var renameMap = new Dictionary<string, string>
{
    // Fact tables
    {"job_state_log", "Fact_JobStateLog"},
    {"job_cost", "Fact_JobCost"},
    {"failure_event", "Fact_FailureEvent"},
    {"inventory_movement", "Fact_Inventory"},
    {"estimate_line", "Fact_Estimate"},
    {"job_audit_log", "Fact_JobAudit"},
    {"system_log", "Fact_SystemLog"},
    {"sop_execution", "Fact_SOPExecution"},
    {"job_received_item", "Fact_JobReceivedItem"},
    {"job_task", "Fact_JobTask"},
    {"sop_step_execution", "Fact_SOPStepExecution"},
    {"component_failure_probability", "Fact_FailureProbability"},
    
    // Dimension tables
    {"job", "Dim_Job"},
    {"workshop_state", "Dim_WorkshopState"},
    {"dim_date", "Dim_Date"},
    {"asset", "Dim_Asset"},
    {"component", "Dim_Component"},
    {"employee", "Dim_Employee"},
    {"bay", "Dim_Bay"},
    {"sku", "Dim_SKU"},
    {"customer", "Dim_Customer"},
    {"vendor", "Dim_Vendor"},
    {"workshop", "Dim_Workshop"},
    {"role", "Dim_Role"},
    {"sop", "Dim_SOP"},
    {"sop_step", "Dim_SOPStep"},
    {"machine_model", "Dim_MachineModel"},
    {"machine_category", "Dim_MachineCategory"},
    {"assembly", "Dim_Assembly"},
    {"sub_assembly", "Dim_SubAssembly"},
    {"instrument", "Dim_Instrument"},
    
    // Bridge/Relationship tables
    {"dispatch", "Bridge_Dispatch"},
    {"estimate", "Bridge_Estimate"},
    {"inspection", "Bridge_Inspection"},
    {"inspection_failure_map", "Bridge_InspectionFailure"},
    {"qa_check", "Bridge_QACheck"},
    {"vendor_job", "Bridge_VendorJob"},
    {"workshop_state_transition", "Bridge_StateTransition"},
    {"calibration", "Bridge_Calibration"}
};

// Track renamed tables
var renamedCount = 0;
var notFoundCount = 0;

foreach(var mapping in renameMap)
{
    var currentName = mapping.Key;
    var newName = mapping.Value;
    
    var table = Model.Tables[currentName];
    if(table != null)
    {
        if(table.Name != newName)
        {
            var oldName = table.Name;
            table.Name = newName;
            Output("✓ Renamed: '" + oldName + "' → '" + newName + "'");
            renamedCount++;
        }
        else
        {
            Output("✓ Already correct: '" + currentName + "'");
        }
    }
    else
    {
        Output("WARNING: Table '" + currentName + "' not found (trying to rename to '" + newName + "')");
        notFoundCount++;
    }
}

// Also check for tables that might already have the right format but different case
Output("\n=== CHECKING FOR OTHER TABLES ===");
var remainingTables = Model.Tables.Where(t => !renameMap.ContainsKey(t.Name.ToLower())).ToList();
if(remainingTables.Any())
{
    Output("Tables not in rename map:");
    foreach(var table in remainingTables)
    {
        Output("  • " + table.Name);
    }
}

// Summary
Output("\n=== RENAME SUMMARY ===");
Output("Total tables in model: " + Model.Tables.Count);
Output("Tables renamed: " + renamedCount);
Output("Tables not found: " + notFoundCount);
Output("Tables unchanged: " + (Model.Tables.Count - renamedCount));






// ============================================
// JOB FLOW & VOLUME METRICS
// ============================================

// Total Jobs
Model.Tables["Fact_JobStateLog"].AddMeasure("Total Jobs", 
    "DISTINCTCOUNT(Dim_Job[job_id])");

// Active Jobs
Model.Tables["Fact_JobStateLog"].AddMeasure("Active Jobs", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Dim_Job[job_id]),\n" +
    "    Dim_Job[job_status] <> \"DISPATCHED\"\n" +
    ")");

// Jobs in Current State
Model.Tables["Fact_JobStateLog"].AddMeasure("Jobs in Current State", 
    "COUNTROWS(\n" +
    "    FILTER(\n" +
    "        Dim_Job,\n" +
    "        Dim_Job[current_state_id] = SELECTEDVALUE(Dim_WorkshopState[state_id])\n" +
    "    )\n" +
    ")");

// Daily Intake
Model.Tables["Fact_JobStateLog"].AddMeasure("Daily Intake", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Dim_Job[job_id]),\n" +
    "    Dim_Date[full_date] = TODAY()\n" +
    ")");

// Daily Dispatch
Model.Tables["Fact_JobStateLog"].AddMeasure("Daily Dispatch", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Dim_Job[job_id]),\n" +
    "    Dim_Job[actual_dispatch_date] = TODAY(),\n" +
    "    Dim_WorkshopState[state_name] = \"DISPATCH\"\n" +
    ")");

// WIP Count
Model.Tables["Fact_JobStateLog"].AddMeasure("WIP Count", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Dim_Job[job_id]),\n" +
    "    Dim_WorkshopState[state_category] = \"Execution\"\n" +
    ")");

// Intake vs Dispatch Delta
Model.Tables["Fact_JobStateLog"].AddMeasure("Intake vs Dispatch Delta", 
    "[Daily Intake] - [Daily Dispatch]");

// Weekly Throughput
Model.Tables["Fact_JobStateLog"].AddMeasure("Weekly Throughput", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Dim_Job[job_id]),\n" +
    "    Dim_Job[actual_dispatch_date] >= TODAY() - 7,\n" +
    "    Dim_Job[actual_dispatch_date] <= TODAY()\n" +
    ")");

// High Priority Jobs
Model.Tables["Fact_JobStateLog"].AddMeasure("High Priority Jobs", 
    "CALCULATE(\n" +
    "    [Active Jobs],\n" +
    "    Dim_Job[priority] = \"High\"\n" +
    ")");

// Emergency Jobs
Model.Tables["Fact_JobStateLog"].AddMeasure("Emergency Jobs", 
    "CALCULATE(\n" +
    "    [Active Jobs],\n" +
    "    Dim_Job[priority] = \"Emergency\"\n" +
    ")");

// Jobs Past Due
Model.Tables["Fact_JobStateLog"].AddMeasure("Jobs Past Due", 
    "CALCULATE(\n" +
    "    [Active Jobs],\n" +
    "    Dim_Job[promised_date] < TODAY()\n" +
    ")");

// ============================================
// TIME & TAT METRICS
// ============================================

// Average Time per State
Model.Tables["Fact_JobStateLog"].AddMeasure("Avg Time per State", 
    "AVERAGE(Fact_JobStateLog[state_hours])");

// Total TAT
Model.Tables["Fact_JobStateLog"].AddMeasure("Total TAT", 
    "VAR JobStart = \n" +
    "    CALCULATE(\n" +
    "        MIN(Fact_JobStateLog[change_timestamp]),\n" +
    "        Dim_WorkshopState[state_code] = \"NOTIFIED\"\n" +
    "    )\n" +
    "VAR JobEnd = \n" +
    "    CALCULATE(\n" +
    "        MAX(Fact_JobStateLog[change_timestamp]),\n" +
    "        Dim_WorkshopState[state_code] = \"DISPATCH\"\n" +
    "    )\n" +
    "RETURN\n" +
    "DIVIDE(\n" +
    "    DATEDIFF(JobStart, JobEnd, HOUR),\n" +
    "    24,\n" +
    "    BLANK()\n" +
    ")");

// MTTR
Model.Tables["Fact_JobStateLog"].AddMeasure("MTTR", 
    "AVERAGEX(\n" +
    "    VALUES(Dim_Job[job_id]),\n" +
    "    [Total TAT]\n" +
    ")");

// Target TAT
Model.Tables["Fact_JobStateLog"].AddMeasure("Target TAT", 
    "SWITCH(\n" +
    "    SELECTEDVALUE(Dim_Job[job_type]),\n" +
    "    \"Minor Repair\", 48,\n" +
    "    \"Major Overhaul\", 168,\n" +
    "    \"Component Rebuild\", 120,\n" +
    "    \"Inspection\", 24,\n" +
    "    72  // Default\n" +
    ")");

// TAT Variance
Model.Tables["Fact_JobStateLog"].AddMeasure("TAT Variance", 
    "[Total TAT] - [Target TAT]");

// TAT Performance %
Model.Tables["Fact_JobStateLog"].AddMeasure("TAT Performance %", 
    "VAR MeetingSLA = \n" +
    "    CALCULATE(\n" +
    "        DISTINCTCOUNT(Dim_Job[job_id]),\n" +
    "        [Total TAT] <= [Target TAT]\n" +
    "    )\n" +
    "VAR TotalJobs = DISTINCTCOUNT(Dim_Job[job_id])\n" +
    "RETURN\n" +
    "DIVIDE(MeetingSLA, TotalJobs, 0)");

// SLA Breaches
Model.Tables["Fact_JobStateLog"].AddMeasure("SLA Breaches", 
    "CALCULATE(\n" +
    "    COUNT(Fact_JobStateLog[log_id]),\n" +
    "    Fact_JobStateLog[is_sla_breach] = TRUE()\n" +
    ")");

// SLA Breach Rate
Model.Tables["Fact_JobStateLog"].AddMeasure("SLA Breach Rate", 
    "DIVIDE(\n" +
    "    [SLA Breaches],\n" +
    "    COUNT(Fact_JobStateLog[log_id]),\n" +
    "    0\n" +
    ")");

// Time in Current State
Model.Tables["Fact_JobStateLog"].AddMeasure("Time in Current State", 
    "VAR LastChange = \n" +
    "    CALCULATE(\n" +
    "        MAX(Fact_JobStateLog[change_timestamp]),\n" +
    "        FILTER(\n" +
    "            ALL(Fact_JobStateLog),\n" +
    "            Fact_JobStateLog[job_id] = SELECTEDVALUE(Dim_Job[job_id])\n" +
    "        )\n" +
    "    )\n" +
    "RETURN\n" +
    "DIVIDE(\n" +
    "    DATEDIFF(LastChange, NOW(), HOUR),\n" +
    "    24,\n" +
    "    BLANK()\n" +
    ")");

// Avg Diagnostic Time
Model.Tables["Fact_JobStateLog"].AddMeasure("Avg Diagnostic Time", 
    "CALCULATE(\n" +
    "    [Avg Time per State],\n" +
    "    Dim_WorkshopState[state_code] = \"DIAGNOSIS\"\n" +
    ")");

// Avg Approval Time
Model.Tables["Fact_JobStateLog"].AddMeasure("Avg Approval Time", 
    "CALCULATE(\n" +
    "    [Avg Time per State],\n" +
    "    Dim_WorkshopState[state_code] = \"APPROVAL\"\n" +
    ")");

// Avg Parts Wait Time
Model.Tables["Fact_JobStateLog"].AddMeasure("Avg Parts Wait Time", 
    "CALCULATE(\n" +
    "    [Avg Time per State],\n" +
    "    Dim_WorkshopState[state_code] = \"PROCUREMENT\"\n" +
    ")");

// Avg Repair Time
Model.Tables["Fact_JobStateLog"].AddMeasure("Avg Repair Time", 
    "CALCULATE(\n" +
    "    [Avg Time per State],\n" +
    "    Dim_WorkshopState[state_code] IN {\"DISASSEMBLY\", \"REPAIR\", \"ASSEMBLY\"}\n" +
    ")");

// Avg QA Time
Model.Tables["Fact_JobStateLog"].AddMeasure("Avg QA Time", 
    "CALCULATE(\n" +
    "    [Avg Time per State],\n" +
    "    Dim_WorkshopState[state_code] = \"QA_TEST\"\n" +
    ")");

// Longest Job TAT
Model.Tables["Fact_JobStateLog"].AddMeasure("Longest Job TAT", 
    "MAXX(\n" +
    "    VALUES(Dim_Job[job_id]),\n" +
    "    [Total TAT]\n" +
    ")");

// Shortest Job TAT
Model.Tables["Fact_JobStateLog"].AddMeasure("Shortest Job TAT", 
    "MINX(\n" +
    "    VALUES(Dim_Job[job_id]),\n" +
    "    [Total TAT]\n" +
    ")");

// Median TAT
Model.Tables["Fact_JobStateLog"].AddMeasure("Median TAT", 
    "MEDIAN(Fact_JobStateLog[state_hours])");

// TAT P90
Model.Tables["Fact_JobStateLog"].AddMeasure("TAT P90", 
    "PERCENTILE.INC(Fact_JobStateLog[state_hours], 0.90)");

// ============================================
// QUALITY & REWORK METRICS
// ============================================

// Rework Rate
Model.Tables["Fact_JobStateLog"].AddMeasure("Rework Rate", 
    "VAR ReworkJobs = \n" +
    "    CALCULATE(\n" +
    "        DISTINCTCOUNT(Fact_JobStateLog[job_id]),\n" +
    "        Dim_WorkshopState[is_rework_state] = TRUE()\n" +
    "    )\n" +
    "VAR TotalJobs = DISTINCTCOUNT(Fact_JobStateLog[job_id])\n" +
    "RETURN\n" +
    "DIVIDE(ReworkJobs, TotalJobs, 0)");

// First Time Right %
Model.Tables["Fact_JobStateLog"].AddMeasure("First Time Right %", 
    "1 - [Rework Rate]");

// QA Pass Rate
Model.Tables["Fact_JobStateLog"].AddMeasure("QA Pass Rate", 
    "VAR PassedQA = \n" +
    "    CALCULATE(\n" +
    "        DISTINCTCOUNT(Fact_JobStateLog[job_id]),\n" +
    "        Dim_WorkshopState[state_code] = \"QA_TEST\",\n" +
    "        CALCULATE(\n" +
    "            SELECTEDVALUE(Dim_WorkshopState[state_code]),\n" +
    "            NEXTROW(Fact_JobStateLog)\n" +
    "        ) = \"DISPATCH\"\n" +
    "    )\n" +
    "VAR TotalQA = \n" +
    "    CALCULATE(\n" +
    "        DISTINCTCOUNT(Fact_JobStateLog[job_id]),\n" +
    "        Dim_WorkshopState[state_code] = \"QA_TEST\"\n" +
    "    )\n" +
    "RETURN\n" +
    "DIVIDE(PassedQA, TotalQA, 0)");

// QA Failure Rate
Model.Tables["Fact_JobStateLog"].AddMeasure("QA Failure Rate", 
    "1 - [QA Pass Rate]");

// Repeat Failure Rate
Model.Tables["Fact_FailureEvent"].AddMeasure("Repeat Failure Rate", 
    "VAR RepeatFailures = \n" +
    "    CALCULATE(\n" +
    "        COUNT(Fact_FailureEvent[failure_id]),\n" +
    "        Fact_FailureEvent[is_repeat_failure] = TRUE()\n" +
    "    )\n" +
    "VAR TotalFailures = COUNT(Fact_FailureEvent[failure_id])\n" +
    "RETURN\n" +
    "DIVIDE(RepeatFailures, TotalFailures, 0)");

// Rework Jobs
Model.Tables["Fact_JobStateLog"].AddMeasure("Rework Jobs", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Fact_JobStateLog[job_id]),\n" +
    "    Dim_WorkshopState[is_rework_state] = TRUE()\n" +
    ")");

// Avg Rework Cycles
Model.Tables["Fact_JobStateLog"].AddMeasure("Avg Rework Cycles", 
    "AVERAGEX(\n" +
    "    VALUES(Dim_Job[job_id]),\n" +
    "    CALCULATE(\n" +
    "        COUNTROWS(Fact_JobStateLog),\n" +
    "        Dim_WorkshopState[is_rework_state] = TRUE()\n" +
    "    )\n" +
    ")");

// Jobs Multiple Reworks
Model.Tables["Fact_JobStateLog"].AddMeasure("Jobs Multiple Reworks", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Fact_JobStateLog[job_id]),\n" +
    "    CALCULATE(\n" +
    "        COUNTROWS(Fact_JobStateLog),\n" +
    "        Dim_WorkshopState[is_rework_state] = TRUE()\n" +
    "    ) > 1\n" +
    ")");

// Rework - Parts Quality
Model.Tables["Fact_JobStateLog"].AddMeasure("Rework - Parts Quality", 
    "CALCULATE(\n" +
    "    [Rework Jobs],\n" +
    "    Fact_JobStateLog[rework_reason] = \"Parts Quality\"\n" +
    ")");

// Scrap Rate
Model.Tables["Fact_Inventory"].AddMeasure("Scrap Rate", 
    "VAR ScrappedParts = \n" +
    "    CALCULATE(\n" +
    "        SUM(Fact_Inventory[quantity]),\n" +
    "        Fact_Inventory[movement_type] = \"Scrap\"\n" +
    "    )\n" +
    "VAR TotalParts = SUM(Fact_Inventory[quantity])\n" +
    "RETURN\n" +
    "DIVIDE(ScrappedParts, TotalParts, 0)");

// ============================================
// COST & FINANCIAL METRICS
// ============================================

// Total Maintenance Cost
Model.Tables["Fact_JobCost"].AddMeasure("Total Maintenance Cost", 
    "SUM(Fact_JobCost[actual_cost])");

// Budgeted Cost
Model.Tables["Fact_JobCost"].AddMeasure("Budgeted Cost", 
    "SUM(Fact_JobCost[budgeted_cost])");

// Cost Variance
Model.Tables["Fact_JobCost"].AddMeasure("Cost Variance", 
    "[Budgeted Cost] - [Total Maintenance Cost]");

// Cost Variance %
Model.Tables["Fact_JobCost"].AddMeasure("Cost Variance %", 
    "DIVIDE(\n" +
    "    [Cost Variance],\n" +
    "    [Budgeted Cost],\n" +
    "    0\n" +
    ")");

// Labor Cost
Model.Tables["Fact_JobCost"].AddMeasure("Labor Cost", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    Fact_JobCost[cost_category] = \"Labor\"\n" +
    ")");

// Material Cost
Model.Tables["Fact_JobCost"].AddMeasure("Material Cost", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    Fact_JobCost[cost_category] = \"Material\"\n" +
    ")");

// Vendor Cost
Model.Tables["Fact_JobCost"].AddMeasure("Vendor Cost", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    Fact_JobCost[cost_category] = \"Vendor\"\n" +
    ")");

// Overhead Cost
Model.Tables["Fact_JobCost"].AddMeasure("Overhead Cost", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    Fact_JobCost[cost_category] = \"Overhead\"\n" +
    ")");

// Cost per Job
Model.Tables["Fact_JobCost"].AddMeasure("Cost per Job", 
    "DIVIDE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    DISTINCTCOUNT(Fact_JobCost[job_id]),\n" +
    "    BLANK()\n" +
    ")");

// Cost per Operating Hour
Model.Tables["Fact_JobCost"].AddMeasure("Cost per Operating Hour", 
    "VAR TotalCost = [Total Maintenance Cost]\n" +
    "VAR TotalHours = SUM(Dim_Asset[current_operating_hours])\n" +
    "RETURN\n" +
    "DIVIDE(TotalCost, TotalHours, BLANK())");

// Rework Cost
Model.Tables["Fact_JobCost"].AddMeasure("Rework Cost", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    Dim_WorkshopState[is_rework_state] = TRUE()\n" +
    ")");

// Cost Leakage %
Model.Tables["Fact_JobCost"].AddMeasure("Cost Leakage %", 
    "DIVIDE(\n" +
    "    [Rework Cost],\n" +
    "    [Total Maintenance Cost],\n" +
    "    0\n" +
    ")");

// Emergency Parts Cost
Model.Tables["Fact_JobCost"].AddMeasure("Emergency Parts Cost", 
    "CALCULATE(\n" +
    "    [Material Cost],\n" +
    "    Fact_Inventory[movement_type] = \"Emergency\"\n" +
    ")");

// Expedited Shipping
Model.Tables["Fact_JobCost"].AddMeasure("Expedited Shipping", 
    "CALCULATE(\n" +
    "    SUM(Fact_JobCost[actual_cost]),\n" +
    "    Fact_JobCost[cost_type] = \"Expedited Shipping\"\n" +
    ")");

// Labor Variance
Model.Tables["Fact_JobCost"].AddMeasure("Labor Variance", 
    "VAR BudgetedLabor = \n" +
    "    CALCULATE(\n" +
    "        [Budgeted Cost],\n" +
    "        Fact_JobCost[cost_category] = \"Labor\"\n" +
    "    )\n" +
    "VAR ActualLabor = [Labor Cost]\n" +
    "RETURN\n" +
    "BudgetedLabor - ActualLabor");

// Material Variance
Model.Tables["Fact_JobCost"].AddMeasure("Material Variance", 
    "VAR BudgetedMaterial = \n" +
    "    CALCULATE(\n" +
    "        [Budgeted Cost],\n" +
    "        Fact_JobCost[cost_category] = \"Material\"\n" +
    "    )\n" +
    "VAR ActualMaterial = [Material Cost]\n" +
    "RETURN\n" +
    "BudgetedMaterial - ActualMaterial");

// Cost per State
Model.Tables["Fact_JobCost"].AddMeasure("Cost per State", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    USERELATIONSHIP(Fact_JobCost[state_id], Dim_WorkshopState[state_id])\n" +
    ")");

// Top Cost Component
Model.Tables["Fact_JobCost"].AddMeasure("Top Cost Component", 
    "TOPN(\n" +
    "    1,\n" +
    "    SUMMARIZE(\n" +
    "        Fact_JobCost,\n" +
    "        Dim_Component[component_name],\n" +
    "        \"Cost\", [Total Maintenance Cost]\n" +
    "    ),\n" +
    "    [Cost],\n" +
    "    DESC\n" +
    ")");

// Earned Value
Model.Tables["Fact_JobCost"].AddMeasure("Earned Value", 
    "VAR CompletedWork = \n" +
    "    CALCULATE(\n" +
    "        [Budgeted Cost],\n" +
    "        Dim_WorkshopState[is_terminal] = TRUE()\n" +
    "    )\n" +
    "RETURN\n" +
    "CompletedWork");

// SPI
Model.Tables["Fact_JobCost"].AddMeasure("SPI", 
    "DIVIDE(\n" +
    "    [Earned Value],\n" +
    "    [Budgeted Cost],\n" +
    "    BLANK()\n" +
    ")");

// CPI
Model.Tables["Fact_JobCost"].AddMeasure("CPI", 
    "DIVIDE(\n" +
    "    [Earned Value],\n" +
    "    [Total Maintenance Cost],\n" +
    "    BLANK()\n" +
    ")");

// ============================================
// RELIABILITY & FAILURE METRICS
// ============================================

// MTBF
Model.Tables["Fact_FailureEvent"].AddMeasure("MTBF", 
    "VAR TotalOperatingHours = SUM(Dim_Asset[current_operating_hours])\n" +
    "VAR FailureCount = COUNT(Fact_FailureEvent[failure_id])\n" +
    "RETURN\n" +
    "DIVIDE(TotalOperatingHours, FailureCount, BLANK())");

// MTTF
Model.Tables["Fact_FailureEvent"].AddMeasure("MTTF", 
    "AVERAGE(Fact_FailureEvent[operating_hours_at_failure])");

// Failure Frequency
Model.Tables["Fact_FailureEvent"].AddMeasure("Failure Frequency", 
    "COUNT(Fact_FailureEvent[failure_id])");

// Failures per 1000 Hours
Model.Tables["Fact_FailureEvent"].AddMeasure("Failures per 1000 Hours", 
    "VAR Failures = [Failure Frequency]\n" +
    "VAR Hours = SUM(Dim_Asset[current_operating_hours])\n" +
    "RETURN\n" +
    "DIVIDE(Failures * 1000, Hours, BLANK())");

// Critical Failures
Model.Tables["Fact_FailureEvent"].AddMeasure("Critical Failures", 
    "CALCULATE(\n" +
    "    COUNT(Fact_FailureEvent[failure_id]),\n" +
    "    Fact_FailureEvent[severity] = \"Critical\"\n" +
    ")");

// Critical Failure %
Model.Tables["Fact_FailureEvent"].AddMeasure("Critical Failure %", 
    "DIVIDE(\n" +
    "    [Critical Failures],\n" +
    "    [Failure Frequency],\n" +
    "    0\n" +
    ")");

// Reliability Score
Model.Tables["Fact_FailureEvent"].AddMeasure("Reliability Score", 
    "VAR Score = \n" +
    "    100 * (1 - DIVIDE([Failure Frequency], \n" +
    "                      SUM(Dim_Asset[current_operating_hours]) / 1000, \n" +
    "                      0))\n" +
    "RETURN\n" +
    "MAX(0, MIN(100, Score))");

// Fleet Availability
Model.Tables["Fact_FailureEvent"].AddMeasure("Fleet Availability", 
    "VAR TotalAssets = DISTINCTCOUNT(Dim_Asset[asset_id])\n" +
    "VAR DownAssets = \n" +
    "    CALCULATE(\n" +
    "        DISTINCTCOUNT(Dim_Job[asset_id]),\n" +
    "        Dim_Job[job_status] <> \"DISPATCHED\"\n" +
    "    )\n" +
    "RETURN\n" +
    "DIVIDE(TotalAssets - DownAssets, TotalAssets, 0)");

// Unplanned Downtime
Model.Tables["Fact_JobStateLog"].AddMeasure("Unplanned Downtime", 
    "CALCULATE(\n" +
    "    SUM(Fact_JobStateLog[state_hours]),\n" +
    "    Dim_Job[job_type] = \"Breakdown\"\n" +
    ")");

// Planned Downtime
Model.Tables["Fact_JobStateLog"].AddMeasure("Planned Downtime", 
    "CALCULATE(\n" +
    "    SUM(Fact_JobStateLog[state_hours]),\n" +
    "    Dim_Job[job_type] IN {\"PM\", \"Inspection\", \"Overhaul\"}\n" +
    ")");

// Top Failing System
Model.Tables["Fact_FailureEvent"].AddMeasure("Top Failing System", 
    "TOPN(\n" +
    "    1,\n" +
    "    SUMMARIZE(\n" +
    "        Fact_FailureEvent,\n" +
    "        Dim_Component[assembly_name],\n" +
    "        \"Failures\", [Failure Frequency]\n" +
    "    ),\n" +
    "    [Failures],\n" +
    "    DESC\n" +
    ")");

// Infant Mortality
Model.Tables["Fact_FailureEvent"].AddMeasure("Infant Mortality", 
    "VAR EarlyFailures = \n" +
    "    CALCULATE(\n" +
    "        COUNT(Fact_FailureEvent[failure_id]),\n" +
    "        Fact_FailureEvent[operating_hours_at_failure] < 500\n" +
    "    )\n" +
    "RETURN\n" +
    "DIVIDE(EarlyFailures, [Failure Frequency], 0)");

// Wearout Failures
Model.Tables["Fact_FailureEvent"].AddMeasure("Wearout Failures", 
    "VAR LateFailures = \n" +
    "    CALCULATE(\n" +
    "        COUNT(Fact_FailureEvent[failure_id]),\n" +
    "        Fact_FailureEvent[operating_hours_at_failure] > 5000\n" +
    "    )\n" +
    "RETURN\n" +
    "DIVIDE(LateFailures, [Failure Frequency], 0)");

// Prediction Confidence
Model.Tables["Fact_FailureEvent"].AddMeasure("Prediction Confidence", 
    "AVERAGE(Fact_FailureEvent[predicted_failure_probability])");

// ============================================
// RESOURCE UTILIZATION METRICS
// ============================================

// Bay Utilization
Model.Tables["Fact_JobStateLog"].AddMeasure("Bay Utilization", 
    "VAR TotalCapacity = \n" +
    "    SUM(Dim_Bay[capacity_hours_per_day]) * \n" +
    "    COUNTROWS(FILTER(Dim_Date, Dim_Date[is_weekend] = FALSE()))\n" +
    "VAR UsedHours = SUM(Fact_JobStateLog[labor_hours_logged])\n" +
    "RETURN\n" +
    "DIVIDE(UsedHours, TotalCapacity, 0)");

// Technician Utilization
Model.Tables["Fact_JobStateLog"].AddMeasure("Technician Utilization", 
    "VAR AvailableHours = \n" +
    "    COUNTROWS(FILTER(Dim_Employee, Dim_Employee[is_active] = TRUE())) * \n" +
    "    8 * \n" +
    "    COUNTROWS(FILTER(Dim_Date, Dim_Date[is_weekend] = FALSE()))\n" +
    "VAR WorkedHours = SUM(Fact_JobStateLog[labor_hours_logged])\n" +
    "RETURN\n" +
    "DIVIDE(WorkedHours, AvailableHours, 0)");

// Idle Bay Hours
Model.Tables["Fact_JobStateLog"].AddMeasure("Idle Bay Hours", 
    "VAR Capacity = \n" +
    "    SUM(Dim_Bay[capacity_hours_per_day]) * \n" +
    "    COUNTROWS(FILTER(Dim_Date, Dim_Date[is_weekend] = FALSE()))\n" +
    "VAR Used = SUM(Fact_JobStateLog[labor_hours_logged])\n" +
    "RETURN\n" +
    "Capacity - Used");

// Avg Technicians per Job
Model.Tables["Fact_JobStateLog"].AddMeasure("Avg Technicians per Job", 
    "AVERAGEX(\n" +
    "    VALUES(Dim_Job[job_id]),\n" +
    "    CALCULATE(DISTINCTCOUNT(Fact_JobStateLog[employee_id]))\n" +
    ")");

// Labor Hours
Model.Tables["Fact_JobStateLog"].AddMeasure("Labor Hours", 
    "SUM(Fact_JobStateLog[labor_hours_logged])");

// Labor Variance Hours
Model.Tables["Fact_JobStateLog"].AddMeasure("Labor Variance Hours", 
    "VAR Actual = [Labor Hours]\n" +
    "VAR Standard = SUM(Fact_JobStateLog[standard_hours])\n" +
    "RETURN\n" +
    "Actual - Standard");

// Overtime Hours
Model.Tables["Fact_JobStateLog"].AddMeasure("Overtime Hours", 
    "CALCULATE(\n" +
    "    [Labor Hours],\n" +
    "    Fact_JobStateLog[is_overtime] = TRUE()\n" +
    ")");

// Overtime %
Model.Tables["Fact_JobStateLog"].AddMeasure("Overtime %", 
    "DIVIDE(\n" +
    "    [Overtime Hours],\n" +
    "    [Labor Hours],\n" +
    "    0\n" +
    ")");

// Weekend Hours
Model.Tables["Fact_JobStateLog"].AddMeasure("Weekend Hours", 
    "CALCULATE(\n" +
    "    [Labor Hours],\n" +
    "    Dim_Date[is_weekend] = TRUE()\n" +
    ")");

// Top Bay
Model.Tables["Fact_JobStateLog"].AddMeasure("Top Bay", 
    "TOPN(\n" +
    "    1,\n" +
    "    SUMMARIZE(\n" +
    "        Fact_JobStateLog,\n" +
    "        Dim_Bay[bay_name],\n" +
    "        \"Utilization\", [Bay Utilization]\n" +
    "    ),\n" +
    "    [Utilization],\n" +
    "    DESC\n" +
    ")");

// Under-Utilized Bays
Model.Tables["Fact_JobStateLog"].AddMeasure("Under-Utilized Bays", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Dim_Bay[bay_id]),\n" +
    "    [Bay Utilization] < 0.60\n" +
    ")");

// ============================================
// INVENTORY & PARTS METRICS
// ============================================

// Parts Wait Time
Model.Tables["Fact_JobStateLog"].AddMeasure("Parts Wait Time", 
    "CALCULATE(\n" +
    "    [Avg Time per State],\n" +
    "    Dim_WorkshopState[state_code] = \"PROCUREMENT\"\n" +
    ")");

// Stock Value
Model.Tables["Fact_Inventory"].AddMeasure("Stock Value", 
    "SUMX(\n" +
    "    Dim_SKU,\n" +
    "    Dim_SKU[current_stock_qty] * Dim_SKU[unit_cost]\n" +
    ")");

// Stock Turnover
Model.Tables["Fact_Inventory"].AddMeasure("Stock Turnover", 
    "DIVIDE(\n" +
    "    [Material Cost],\n" +
    "    [Stock Value],\n" +
    "    BLANK()\n" +
    ")");

// Parts Availability
Model.Tables["Fact_Inventory"].AddMeasure("Parts Availability", 
    "VAR RequestedParts = \n" +
    "    CALCULATE(\n" +
    "        COUNT(Fact_Inventory[transaction_id]),\n" +
    "        Fact_Inventory[movement_type] = \"Request\"\n" +
    "    )\n" +
    "VAR IssuedParts = \n" +
    "    CALCULATE(\n" +
    "        COUNT(Fact_Inventory[transaction_id]),\n" +
    "        Fact_Inventory[movement_type] = \"Issue\"\n" +
    "    )\n" +
    "RETURN\n" +
    "DIVIDE(IssuedParts, RequestedParts, 0)");

// Stockouts
Model.Tables["Fact_Inventory"].AddMeasure("Stockouts", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Fact_Inventory[sku_id]),\n" +
    "    Dim_SKU[current_stock_qty] = 0,\n" +
    "    Dim_SKU[min_stock_level] > 0\n" +
    ")");

// Below Min Stock
Model.Tables["Fact_Inventory"].AddMeasure("Below Min Stock", 
    "CALCULATE(\n" +
    "    DISTINCTCOUNT(Dim_SKU[sku_id]),\n" +
    "    Dim_SKU[current_stock_qty] < Dim_SKU[min_stock_level]\n" +
    ")");

// Excess Stock Value
Model.Tables["Fact_Inventory"].AddMeasure("Excess Stock Value", 
    "SUMX(\n" +
    "    FILTER(\n" +
    "        Dim_SKU,\n" +
    "        Dim_SKU[current_stock_qty] > Dim_SKU[max_stock_level]\n" +
    "    ),\n" +
    "    (Dim_SKU[current_stock_qty] - Dim_SKU[max_stock_level]) * \n" +
    "    Dim_SKU[unit_cost]\n" +
    ")");

// Dead Stock
Model.Tables["Fact_Inventory"].AddMeasure("Dead Stock", 
    "CALCULATE(\n" +
    "    [Stock Value],\n" +
    "    Fact_Inventory[last_movement_date] < TODAY() - 365\n" +
    ")");

// Inventory Days
Model.Tables["Fact_Inventory"].AddMeasure("Inventory Days", 
    "DIVIDE(\n" +
    "    365,\n" +
    "    [Stock Turnover],\n" +
    "    BLANK()\n" +
    ")");

// Parts per Job
Model.Tables["Fact_Inventory"].AddMeasure("Parts per Job", 
    "DIVIDE(\n" +
    "    SUM(Fact_Inventory[quantity]),\n" +
    "    DISTINCTCOUNT(Fact_Inventory[job_id]),\n" +
    "    BLANK()\n" +
    ")");

// Avg Vendor Lead Time
Model.Tables["Fact_Inventory"].AddMeasure("Avg Vendor Lead Time", 
    "AVERAGE(Dim_SKU[lead_time_days])");

// ============================================
// TIME INTELLIGENCE MEASURES
// ============================================

// MTD Maintenance Cost
Model.Tables["Fact_JobCost"].AddMeasure("MTD Maintenance Cost", 
    "TOTALMTD(\n" +
    "    [Total Maintenance Cost],\n" +
    "    Dim_Date[full_date]\n" +
    ")");

// YTD Maintenance Cost
Model.Tables["Fact_JobCost"].AddMeasure("YTD Maintenance Cost", 
    "TOTALYTD(\n" +
    "    [Total Maintenance Cost],\n" +
    "    Dim_Date[full_date]\n" +
    ")");

// PM Maintenance Cost
Model.Tables["Fact_JobCost"].AddMeasure("PM Maintenance Cost", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    DATEADD(Dim_Date[full_date], -1, MONTH)\n" +
    ")");

// PY Maintenance Cost
Model.Tables["Fact_JobCost"].AddMeasure("PY Maintenance Cost", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    SAMEPERIODLASTYEAR(Dim_Date[full_date])\n" +
    ")");

// MoM Growth
Model.Tables["Fact_JobCost"].AddMeasure("MoM Growth", 
    "VAR CurrentMonth = [Total Maintenance Cost]\n" +
    "VAR PreviousMonth = [PM Maintenance Cost]\n" +
    "RETURN\n" +
    "DIVIDE(\n" +
    "    CurrentMonth - PreviousMonth,\n" +
    "    PreviousMonth,\n" +
    "    BLANK()\n" +
    ")");

// YoY Growth
Model.Tables["Fact_JobCost"].AddMeasure("YoY Growth", 
    "VAR CurrentYear = [Total Maintenance Cost]\n" +
    "VAR PreviousYear = [PY Maintenance Cost]\n" +
    "RETURN\n" +
    "DIVIDE(\n" +
    "    CurrentYear - PreviousYear,\n" +
    "    PreviousYear,\n" +
    "    BLANK()\n" +
    ")");

// Rolling 3M Avg
Model.Tables["Fact_JobCost"].AddMeasure("Rolling 3M Avg", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    DATESINPERIOD(\n" +
    "        Dim_Date[full_date],\n" +
    "        LASTDATE(Dim_Date[full_date]),\n" +
    "        -3,\n" +
    "        MONTH\n" +
    "    )\n" +
    ") / 3");

// Rolling 12M Total
Model.Tables["Fact_JobCost"].AddMeasure("Rolling 12M Total", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    DATESINPERIOD(\n" +
    "        Dim_Date[full_date],\n" +
    "        LASTDATE(Dim_Date[full_date]),\n" +
    "        -12,\n" +
    "        MONTH\n" +
    "    )\n" +
    ")");

// QTD Maintenance Cost
Model.Tables["Fact_JobCost"].AddMeasure("QTD Maintenance Cost", 
    "TOTALQTD(\n" +
    "    [Total Maintenance Cost],\n" +
    "    Dim_Date[full_date]\n" +
    ")");

// Fiscal YTD Cost
Model.Tables["Fact_JobCost"].AddMeasure("Fiscal YTD Cost", 
    "CALCULATE(\n" +
    "    [Total Maintenance Cost],\n" +
    "    DATESYTD(Dim_Date[full_date], \"6/30\")  // If fiscal year ends June 30\n" +
    ")");

// ============================================
// CONDITIONAL FORMATTING HELPERS
// ============================================

// State Color
Model.Tables["Fact_JobStateLog"].AddMeasure("State Color", 
    "VAR DaysInState = [Time in Current State]\n" +
    "RETURN\n" +
    "SWITCH(\n" +
    "    TRUE(),\n" +
    "    DaysInState > 3, \"#D32F2F\",      // Red - Critical\n" +
    "    DaysInState > 2, \"#F57C00\",      // Orange - Warning\n" +
    "    DaysInState > 1, \"#FBC02D\",      // Yellow - Attention\n" +
    "    \"#388E3C\"                         // Green - Normal\n" +
    ")");

// TAT Status
Model.Tables["Fact_JobStateLog"].AddMeasure("TAT Status", 
    "VAR ActualTAT = [Total TAT]\n" +
    "VAR TargetTAT = [Target TAT]\n" +
    "RETURN\n" +
    "SWITCH(\n" +
    "    TRUE(),\n" +
    "    ActualTAT <= TargetTAT, \"✓\",                    // On time\n" +
    "    ActualTAT <= TargetTAT * 1.1, \"⚠\",             // Slightly late\n" +
    "    \"✗\"                                             // Significantly late\n" +
    ")");

// Cost Status Color
Model.Tables["Fact_JobCost"].AddMeasure("Cost Status Color", 
    "VAR Variance = [Cost Variance %]\n" +
    "RETURN\n" +
    "SWITCH(\n" +
    "    TRUE(),\n" +
    "    Variance >= 0, \"#4CAF50\",            // Green - Under budget\n" +
    "    Variance >= -0.1, \"#FFC107\",         // Amber - Slightly over\n" +
    "    \"#F44336\"                             // Red - Significantly over\n" +
    ")");

// Priority Color
Model.Tables["Dim_Job"].AddMeasure("Priority Color", 
    "SWITCH(\n" +
    "    SELECTEDVALUE(Dim_Job[priority]),\n" +
    "    \"Emergency\", \"#D32F2F\",\n" +
    "    \"High\", \"#F57C00\",\n" +
    "    \"Normal\", \"#388E3C\",\n" +
    "    \"#9E9E9E\"\n" +
    ")");

// Trend Arrow
Model.Tables["Fact_JobCost"].AddMeasure("Trend Arrow", 
    "VAR CurrentValue = [Total Maintenance Cost]\n" +
    "VAR PreviousValue = [PM Maintenance Cost]\n" +
    "VAR Change = CurrentValue - PreviousValue\n" +
    "RETURN\n" +
    "SWITCH(\n" +
    "    TRUE(),\n" +
    "    Change > 0, \"▲\",\n" +
    "    Change < 0, \"▼\",\n" +
    "    \"→\"\n" +
    ")");


// ============================================
// ADVANCED ANALYTICS MEASURES
// ============================================

// Failure Risk Score
Model.Tables["Fact_FailureEvent"].AddMeasure("Failure Risk Score", 
    "VAR HoursScore = \n" +
    "    DIVIDE(\n" +
    "        SELECTEDVALUE(Dim_Asset[current_operating_hours]),\n" +
    "        SELECTEDVALUE(Dim_Component[mtbf_hours]),\n" +
    "        0\n" +
    "    )\n" +
    "VAR FailureHistoryScore = \n" +
    "    DIVIDE(\n" +
    "        CALCULATE(\n" +
    "            COUNT(Fact_FailureEvent[failure_id]),\n" +
    "            Fact_FailureEvent[is_repeat_failure] = TRUE()\n" +
    "        ),\n" +
    "        10,\n" +
    "        0\n" +
    "    )\n" +
    "VAR EnvironmentScore = \n" +
    "    SWITCH(\n" +
    "        SELECTEDVALUE(Fact_FailureEvent[environmental_condition]),\n" +
    "        \"Harsh\", 0.3,\n" +
    "        \"Moderate\", 0.1,\n" +
    "        0\n" +
    "    )\n" +
    "RETURN\n" +
    "MIN(1, HoursScore + FailureHistoryScore + EnvironmentScore)");

// Capacity Forecast
Model.Tables["Fact_JobStateLog"].AddMeasure("Capacity Forecast", 
    "VAR HistoricalAvg = \n" +
    "    CALCULATE(\n" +
    "        AVERAGE(Fact_JobStateLog[state_hours]),\n" +
    "        DATESINPERIOD(\n" +
    "            Dim_Date[full_date],\n" +
    "            TODAY(),\n" +
    "            -90,\n" +
    "            DAY\n" +
    "        )\n" +
    "    )\n" +
    "VAR TrendFactor = 1.05  // 5% growth assumption\n" +
    "RETURN\n" +
    "HistoricalAvg * TrendFactor");

// Bottleneck Score
Model.Tables["Fact_JobStateLog"].AddMeasure("Bottleneck Score", 
    "VAR StateHours = [Avg Time per State]\n" +
    "VAR SLAHours = SELECTEDVALUE(Dim_WorkshopState[sla_hours])\n" +
    "VAR JobCount = [Jobs in Current State]\n" +
    "RETURN\n" +
    "(StateHours / SLAHours) * LOG(JobCount + 1)");


// Pareto Cumulative %
Model.Tables["Dim_Component"].AddMeasure("Pareto Cumulative %", 
    "VAR CurrentRow = \n" +
    "    SUMX(\n" +
    "        FILTER(\n" +
    "            ALL(Dim_Component),\n" +
    "            [Failure Frequency] >= \n" +
    "            EARLIER([Failure Frequency])\n" +
    "        ),\n" +
    "        [Failure Frequency]\n" +
    "    )\n" +
    "VAR TotalFailures = \n" +
    "    CALCULATE(\n" +
    "        [Failure Frequency],\n" +
    "        ALL(Dim_Component)\n" +
    "    )\n" +
    "RETURN\n" +
    "DIVIDE(CurrentRow, TotalFailures, 0)");

// Upper Control Limit
Model.Tables["Fact_JobStateLog"].AddMeasure("Upper Control Limit", 
    "VAR Avg = [Avg Time per State]\n" +
    "VAR StdDev = \n" +
    "    STDEV.P(Fact_JobStateLog[state_hours])\n" +
    "RETURN\n" +
    "Avg + (3 * StdDev)");

// Lower Control Limit
Model.Tables["Fact_JobStateLog"].AddMeasure("Lower Control Limit", 
    "VAR Avg = [Avg Time per State]\n" +
    "VAR StdDev = \n" +
    "    STDEV.P(Fact_JobStateLog[state_hours])\n" +
    "RETURN\n" +
    "MAX(0, Avg - (3 * StdDev))");

// ============================================
// ORGANIZE MEASURES INTO DISPLAY FOLDERS
// ============================================

