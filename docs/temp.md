// Health Score
Model.AddCalculatedMeasure("Health Score", 
    "VAR MTBF_Score = MIN([MTBF] / 3000, 1) * 40\n" +
    "VAR TAT_Score = MIN([Target TAT] / [MTTR], 1) * 30\n" +
    "VAR Cost_Score = MIN([Budgeted Cost] / [Total Maintenance Cost], 1) * 30\n" +
    "RETURN\n" +
    "(MTBF_Score + TAT_Score + Cost_Score)");

// Health Color
Model.AddCalculatedMeasure("Health Color", 
    "VAR Score = [Health Score]\n" +
    "RETURN\n" +
    "SWITCH(\n" +
    "    TRUE(),\n" +
    "    Score >= 80, \"#4CAF50\",\n" +
    "    Score >= 60, \"#FFC107\",\n" +
    "    \"#F44336\"\n" +
    ")");


// Cost Efficiency
Model.AddCalculatedMeasure("Cost Efficiency", 
    "VAR CostPerDay = \n" +
    "    DIVIDE(\n" +
    "        [Total Maintenance Cost],\n" +
    "        [Total TAT],\n" +
    "        BLANK()\n" +
    "    )\n" +
    "VAR IndustryBenchmark = 5000  // Example benchmark\n" +
    "RETURN\n" +
    "DIVIDE(IndustryBenchmark, CostPerDay, BLANK())");



// Workload Balance
Model.AddCalculatedMeasure("Workload Balance", 
    "VAR AvgUtilization = \n" +
    "    AVERAGEX(\n" +
    "        VALUES(Dim_Bay[bay_id]),\n" +
    "        [Bay Utilization]\n" +
    "    )\n" +
    "VAR StdDevUtilization = \n" +
    "    STDEVX.P(\n" +
    "        VALUES(Dim_Bay[bay_id]),\n" +
    "        [Bay Utilization]\n" +
    "    )\n" +
    "RETURN\n" +
    "1 - DIVIDE(StdDevUtilization, AvgUtilization, 0)");

