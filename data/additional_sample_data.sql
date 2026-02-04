-- ============================================================================
-- WORKSHOP CONTROL TOWER - ADDITIONAL SAMPLE DATA
-- Populates tables that were previously empty
-- Database: MySQL
-- Version: 1.0
-- Date: February 2026
-- ============================================================================

USE workshop;

-- ============================================================================
-- 1. JOB RECEIVED ITEMS (Initial checklist when machine arrives)
-- ============================================================================

INSERT IGNORE INTO job_received_item (item_id, job_id, item_sequence, item_name, serial_number, condition_description, quantity, photo_url, remarks, received_by, received_date) VALUES
-- Job 10001 - Dump Truck BH100-03
(1, 10001, 1, 'Engine Assembly', 'CUMMINS-EN-00125', 'Fair', 1, NULL, 'Visible coolant leak at head gasket area', 26, '2024-11-15 09:00:00'),
(2, 10001, 2, 'Radiator', 'RAD-BH100-125', 'Good', 1, NULL, 'Minor dust accumulation', 26, '2024-11-15 09:05:00'),
(3, 10001, 3, 'Turbocharger', 'TURBO-GT45-125', 'Good', 1, NULL, 'No visible damage', 26, '2024-11-15 09:10:00'),
(4, 10001, 4, 'Air Filter Housing', 'AFH-BH100-125', 'Good', 1, NULL, 'Filter requires replacement', 26, '2024-11-15 09:15:00'),
(5, 10001, 5, 'Operator Manual', NULL, 'Good', 1, NULL, 'Complete with service history', 26, '2024-11-15 09:20:00'),

-- Job 10010 - Emergency Breakdown
(6, 10010, 1, 'Fuel Injection Pump', 'FIP-QSK45-126', 'Poor', 1, NULL, 'Visible fuel leak, internal damage suspected', 27, '2025-01-10 11:00:00'),
(7, 10010, 2, 'Fuel Injectors (Set of 6)', 'INJ-SET-126', 'Fair', 6, NULL, 'May need cleaning or replacement', 27, '2025-01-10 11:10:00'),
(8, 10010, 3, 'Fuel Lines', 'FL-SET-126', 'Good', 1, NULL, 'No visible damage', 27, '2025-01-10 11:15:00'),

-- Job 10012 - Turbo Failure
(9, 10012, 1, 'Turbocharger Assembly', 'TURBO-GT45-2002', 'Damaged', 1, NULL, 'Compressor wheel damaged, bearing play excessive', 28, '2025-01-15 08:30:00'),
(10, 10012, 2, 'VGT Actuator', 'VGT-ACT-2002', 'Fair', 1, NULL, 'Suspected diaphragm failure', 28, '2025-01-15 08:35:00'),
(11, 10012, 3, 'Exhaust Manifold', 'EXM-EX1200-2002', 'Good', 1, NULL, 'Minor carbon buildup', 28, '2025-01-15 08:40:00'),

-- Job 10013 - PM Service
(12, 10013, 1, 'Filter Kit', NULL, 'N/A', 1, NULL, 'New filters to be installed during service', 30, '2025-01-18 09:30:00'),
(13, 10013, 2, 'Engine Oil Sample', NULL, 'N/A', 1, NULL, 'To be sent for analysis', 30, '2025-01-18 09:35:00'),

-- Job 10014 - Hydraulic Cylinder
(14, 10014, 1, 'Hoist Cylinder Assembly', 'HYD-CYL-WA600-3001', 'Poor', 1, NULL, 'Rod seal leaking, visible hydraulic fluid on cylinder', 22, '2025-01-20 11:30:00'),
(15, 10014, 2, 'Hydraulic Hoses', 'HH-SET-3001', 'Fair', 4, NULL, 'Surface cracking on outer cover', 22, '2025-01-20 11:35:00'),

-- Job 10015 - Pre-purchase Inspection
(16, 10015, 1, 'Complete Machine Documentation', NULL, 'Good', 1, NULL, 'Maintenance records, inspection certificates', 8, '2025-01-22 08:00:00'),

-- Job 10020 - Brake System
(17, 10020, 1, 'Front Brake Assembly', 'FBA-PC1250-1003', 'Poor', 2, NULL, 'Brake disc wear beyond service limit', 30, '2025-01-28 09:30:00'),
(18, 10020, 2, 'Brake Caliper', 'BC-KNOR-1003', 'Fair', 2, NULL, 'Piston seal requires inspection', 30, '2025-01-28 09:35:00'),
(19, 10020, 3, 'Brake Pads', 'BP-SET-1003', 'Poor', 4, NULL, 'Worn below 2mm thickness', 30, '2025-01-28 09:40:00');

-- ============================================================================
-- 2. JOB TASKS (Parallel activities within jobs)
-- ============================================================================

INSERT IGNORE INTO job_task (task_id, job_id, task_type, task_description, assigned_to, bay_id, task_status, planned_start_date, planned_end_date, actual_start_date, actual_end_date, estimated_hours, actual_hours, blocking_reason, created_by, created_date) VALUES
-- Job 10001 Tasks (Completed)
(1, 10001, 'Cleaning', 'Machine wash and degrease engine bay', 26, 13, 'Completed', '2024-11-15 10:00:00', '2024-11-15 12:00:00', '2024-11-15 10:00:00', '2024-11-15 11:30:00', 2.0, 1.5, NULL, 4, '2024-11-15 10:00:00'),
(2, 10001, 'Inspection', 'Initial engine inspection and diagnosis', 14, 1, 'Completed', '2024-11-15 13:00:00', '2024-11-15 17:00:00', '2024-11-15 13:00:00', '2024-11-15 17:30:00', 4.0, 4.5, NULL, 4, '2024-11-15 10:00:00'),
(3, 10001, 'Vendor Repair', 'Cylinder head machining at external vendor', NULL, NULL, 'Completed', '2024-11-18 08:00:00', '2024-11-20 17:00:00', '2024-11-18 10:00:00', '2024-11-20 10:00:00', 16.0, 18.0, NULL, 4, '2024-11-17 10:00:00'),
(4, 10001, 'Assembly', 'Engine reassembly after head gasket replacement', 18, 1, 'Completed', '2024-11-21 08:00:00', '2024-11-23 17:00:00', '2024-11-21 08:00:00', '2024-11-23 16:00:00', 24.0, 24.0, NULL, 4, '2024-11-20 10:00:00'),
(5, 10001, 'Testing', 'Engine dyno test and road test', 19, 1, 'Completed', '2024-11-24 08:00:00', '2024-11-24 17:00:00', '2024-11-24 08:00:00', '2024-11-24 15:00:00', 8.0, 7.0, NULL, 4, '2024-11-23 17:00:00'),

-- Job 10010 Tasks (In Progress)
(6, 10010, 'Cleaning', 'Machine wash and fuel system decontamination', 27, 13, 'Completed', '2025-01-10 11:00:00', '2025-01-10 14:00:00', '2025-01-10 11:30:00', '2025-01-10 14:30:00', 3.0, 3.0, NULL, 4, '2025-01-10 11:00:00'),
(7, 10010, 'Disassembly', 'Remove fuel injection pump and injectors', 18, 1, 'Completed', '2025-01-11 08:00:00', '2025-01-11 17:00:00', '2025-01-11 08:00:00', '2025-01-11 16:00:00', 8.0, 8.0, NULL, 4, '2025-01-10 15:00:00'),
(8, 10010, 'Repair', 'Install new fuel injection pump', 18, 1, 'In Progress', '2025-01-27 08:00:00', '2025-01-28 17:00:00', '2025-01-27 08:00:00', NULL, 16.0, 8.0, NULL, 4, '2025-01-26 17:00:00'),
(9, 10010, 'Testing', 'Fuel system pressure test and calibration', NULL, 7, 'Pending', '2025-01-29 08:00:00', '2025-01-29 17:00:00', NULL, NULL, 8.0, NULL, NULL, 4, '2025-01-27 08:00:00'),

-- Job 10012 Tasks (Rework in Progress)
(10, 10012, 'Cleaning', 'Turbo and intake system cleaning', 28, 13, 'Completed', '2025-01-15 10:00:00', '2025-01-15 12:00:00', '2025-01-15 10:00:00', '2025-01-15 11:30:00', 2.0, 1.5, NULL, 4, '2025-01-15 10:00:00'),
(11, 10012, 'Disassembly', 'Remove turbocharger assembly', 20, 2, 'Completed', '2025-01-19 11:00:00', '2025-01-19 17:00:00', '2025-01-19 11:00:00', '2025-01-19 16:00:00', 6.0, 5.0, NULL, 4, '2025-01-19 10:00:00'),
(12, 10012, 'Assembly', 'Install new turbocharger', 20, 2, 'Completed', '2025-01-21 08:00:00', '2025-01-22 14:00:00', '2025-01-21 08:00:00', '2025-01-22 14:00:00', 16.0, 16.0, NULL, 4, '2025-01-20 17:00:00'),
(13, 10012, 'Rework', 'Replace wastegate actuator (rework)', 20, 2, 'In Progress', '2025-01-26 09:00:00', '2025-01-27 17:00:00', '2025-01-26 09:00:00', NULL, 8.0, 4.0, NULL, 4, '2025-01-25 14:00:00'),

-- Job 10013 Tasks (PM Service)
(14, 10013, 'Cleaning', 'Complete machine wash', 31, 13, 'Completed', '2025-01-18 10:00:00', '2025-01-18 12:00:00', '2025-01-18 10:00:00', '2025-01-18 11:30:00', 2.0, 1.5, NULL, 4, '2025-01-18 09:00:00'),
(15, 10013, 'Inspection', 'Pre-service inspection', 22, 1, 'Completed', '2025-01-18 13:00:00', '2025-01-18 17:00:00', '2025-01-18 13:00:00', '2025-01-18 16:30:00', 4.0, 3.5, NULL, 4, '2025-01-18 09:00:00'),
(16, 10013, 'Assembly', 'Replace filters and fluids', 22, 1, 'In Progress', '2025-01-19 08:00:00', '2025-01-19 17:00:00', '2025-01-19 08:00:00', NULL, 8.0, 4.0, NULL, 4, '2025-01-18 17:00:00'),

-- Job 10014 Tasks (Hydraulic Cylinder)
(17, 10014, 'Disassembly', 'Remove hoist cylinder', 23, 3, 'Completed', '2025-01-21 08:00:00', '2025-01-21 17:00:00', '2025-01-21 08:00:00', '2025-01-21 16:00:00', 8.0, 8.0, NULL, 5, '2025-01-20 11:00:00'),
(18, 10014, 'Assembly', 'Install cylinder seal kit and reassemble', 23, 3, 'In Progress', '2025-01-27 08:00:00', '2025-01-28 17:00:00', '2025-01-27 08:00:00', NULL, 12.0, 6.0, NULL, 5, '2025-01-26 17:00:00'),

-- Job 10020 Tasks (Brake System)
(19, 10020, 'Inspection', 'Brake system detailed inspection', 30, 10, 'Completed', '2025-01-28 10:00:00', '2025-01-28 14:00:00', '2025-01-28 10:00:00', '2025-01-28 13:30:00', 4.0, 3.5, NULL, 4, '2025-01-28 09:00:00'),
(20, 10020, 'Machining', 'Brake disc resurfacing (if possible)', NULL, 11, 'Pending', '2025-01-30 08:00:00', '2025-01-31 17:00:00', NULL, NULL, 12.0, NULL, 'Awaiting parts and scope approval', 4, '2025-01-28 14:00:00');

-- ============================================================================
-- 3. CALIBRATION RECORDS
-- ============================================================================

INSERT IGNORE INTO calibration (calibration_id, job_id, instrument_id, calibration_date, calibration_due_date, performed_by, calibration_standard, calibration_result, out_of_tolerance, adjustment_made, certificate_number, certificate_url, next_calibration_date, remarks) VALUES
-- Digital Torque Wrench Calibrations
(1, NULL, 1, '2024-06-15', '2025-06-14', 8, 'ISO 6789-1:2017', 'Pass', 0, 0, 'CAL-2024-TW-001', 'https://docs.minetech.com/calibration/CAL-2024-TW-001.pdf', '2025-06-14', 'Annual calibration completed successfully'),
(2, NULL, 1, '2023-06-10', '2024-06-09', 8, 'ISO 6789-1:2017', 'Pass', 0, 0, 'CAL-2023-TW-001', 'https://docs.minetech.com/calibration/CAL-2023-TW-001.pdf', '2024-06-09', 'Previous annual calibration'),

-- Cylinder Compression Tester Calibrations
(3, NULL, 2, '2024-10-20', '2025-04-19', 8, 'ASME B40.100', 'Pass', 0, 0, 'CAL-2024-CT-001', 'https://docs.minetech.com/calibration/CAL-2024-CT-001.pdf', '2025-04-19', 'Semi-annual calibration'),
(4, 10001, 2, '2024-04-15', '2024-10-14', 8, 'ASME B40.100', 'Pass', 1, 1, 'CAL-2024-CT-002', 'https://docs.minetech.com/calibration/CAL-2024-CT-002.pdf', '2024-10-14', 'Minor adjustment made to zero point'),

-- Hydraulic Test Bench Calibrations
(5, NULL, 3, '2024-07-10', '2025-07-09', 9, 'ISO 17025:2017', 'Pass', 0, 0, 'CAL-2024-HTB-001', 'https://docs.minetech.com/calibration/CAL-2024-HTB-001.pdf', '2025-07-09', 'Annual certification by NABL accredited lab'),

-- Digital Micrometer Calibrations
(6, NULL, 4, '2024-11-15', '2025-05-14', 8, 'ISO 3611:2010', 'Pass', 0, 0, 'CAL-2024-MIC-001', 'https://docs.minetech.com/calibration/CAL-2024-MIC-001.pdf', '2025-05-14', 'Semi-annual calibration'),
(7, NULL, 4, '2024-05-10', '2024-11-09', 8, 'ISO 3611:2010', 'Pass', 0, 0, 'CAL-2024-MIC-002', 'https://docs.minetech.com/calibration/CAL-2024-MIC-002.pdf', '2024-11-09', 'Previous calibration cycle'),

-- Engine Diagnostic Scanner Calibrations
(8, NULL, 5, '2024-08-20', '2025-08-19', 9, 'Cummins Factory Standard', 'Pass', 0, 0, 'CAL-2024-EDS-001', 'https://docs.minetech.com/calibration/CAL-2024-EDS-001.pdf', '2025-08-19', 'Software updated, hardware verified');

-- ============================================================================
-- 4. COMPONENT FAILURE PROBABILITY (ML/Statistical Model Data)
-- ============================================================================

INSERT IGNORE INTO component_failure_probability (probability_id, component_id, failure_mode, probability_score, confidence_interval, mtbf_hours, mttr_hours, sample_size, last_updated_date, model_version) VALUES
-- Fuel System Components
(1, 1, 'Wear from contaminated fuel', 0.0850, 0.0120, 8000, 12.00, 156, '2025-01-15', 'v2.1'),
(2, 1, 'Plunger seizure', 0.0230, 0.0080, 15000, 16.00, 156, '2025-01-15', 'v2.1'),
(3, 2, 'Nozzle clogging', 0.0720, 0.0100, 9000, 8.00, 245, '2025-01-15', 'v2.1'),
(4, 2, 'Needle valve wear', 0.0350, 0.0090, 12000, 8.00, 245, '2025-01-15', 'v2.1'),
(5, 3, 'Clogging from Indian diesel', 0.8500, 0.0200, 500, 1.00, 1250, '2025-01-15', 'v2.1'),
(6, 4, 'Motor failure', 0.0650, 0.0110, 11000, 6.00, 178, '2025-01-15', 'v2.1'),

-- Cooling System Components
(7, 5, 'Corrosion from hard water', 0.0450, 0.0080, 14000, 16.00, 98, '2025-01-15', 'v2.1'),
(8, 6, 'Seal Failure', 0.0820, 0.0100, 7500, 8.00, 234, '2025-01-15', 'v2.1'),
(9, 6, 'Impeller erosion', 0.0280, 0.0070, 16000, 8.00, 234, '2025-01-15', 'v2.1'),
(10, 7, 'Stuck Closed in summer', 0.0680, 0.0090, 9000, 2.00, 312, '2025-01-15', 'v2.1'),
(11, 7, 'Stuck Open', 0.0420, 0.0080, 11000, 2.00, 312, '2025-01-15', 'v2.1'),

-- Turbocharger Components
(12, 8, 'Bearing Failure from dust', 0.0750, 0.0110, 8500, 16.00, 187, '2025-01-15', 'v2.1'),
(13, 8, 'Compressor wheel damage', 0.0350, 0.0080, 12000, 16.00, 187, '2025-01-15', 'v2.1'),
(14, 8, 'Oil seal leak', 0.0520, 0.0090, 10000, 8.00, 187, '2025-01-15', 'v2.1'),
(15, 9, 'Diaphragm Failure', 0.0580, 0.0100, 11000, 4.00, 145, '2025-01-15', 'v2.1'),

-- Hydraulic System Components
(16, 10, 'Wear from dust contamination', 0.0920, 0.0130, 7000, 20.00, 167, '2025-01-15', 'v2.1'),
(17, 10, 'Cavitation damage', 0.0380, 0.0090, 12000, 20.00, 167, '2025-01-15', 'v2.1'),
(18, 11, 'Seal Leak', 0.0680, 0.0100, 9000, 12.00, 198, '2025-01-15', 'v2.1'),
(19, 11, 'Spool wear', 0.0290, 0.0070, 14000, 12.00, 198, '2025-01-15', 'v2.1'),
(20, 12, 'Rod seal failure', 0.0750, 0.0110, 8500, 10.00, 256, '2025-01-15', 'v2.1'),
(21, 12, 'Piston seal failure', 0.0620, 0.0100, 9500, 10.00, 256, '2025-01-15', 'v2.1'),

-- Brake System Components
(22, 13, 'Wear from frequent braking', 0.1200, 0.0150, 4500, 6.00, 345, '2025-01-15', 'v2.1'),
(23, 13, 'Heat cracking', 0.0450, 0.0090, 10000, 6.00, 345, '2025-01-15', 'v2.1'),
(24, 14, 'Piston Seal failure', 0.0850, 0.0120, 7500, 8.00, 278, '2025-01-15', 'v2.1'),
(25, 14, 'Bleed valve failure', 0.0320, 0.0080, 13000, 4.00, 278, '2025-01-15', 'v2.1'),

-- Electrical Components
(26, 15, 'Bearing failure', 0.0620, 0.0100, 10000, 4.00, 189, '2025-01-15', 'v2.1'),
(27, 15, 'Brush wear', 0.0890, 0.0120, 8000, 3.00, 189, '2025-01-15', 'v2.1'),
(28, 16, 'Solenoid failure', 0.0750, 0.0110, 8000, 6.00, 223, '2025-01-15', 'v2.1'),
(29, 16, 'Pinion gear wear', 0.0480, 0.0090, 11000, 6.00, 223, '2025-01-15', 'v2.1');

-- ============================================================================
-- 5. SOP EXECUTION (Job-level SOP tracking)
-- ============================================================================

INSERT IGNORE INTO sop_execution (execution_id, job_id, sop_id, assigned_to, started_date, completed_date, completion_pct, is_completed, completed_by, verified_by, verified_date, remarks) VALUES
-- Job 10001 - Engine Overhaul SOP
(1, 10001, 1, 18, '2024-11-21 08:00:00', '2024-11-24 16:00:00', 100.00, 1, 18, 8, '2024-11-24 17:00:00', 'All steps completed as per SOP. QA verified.'),

-- Job 10012 - Turbocharger Replacement SOP
(2, 10012, 3, 20, '2025-01-19 11:00:00', NULL, 85.00, 0, NULL, NULL, NULL, 'In rework - wastegate actuator replacement in progress'),

-- Job 10014 - Hydraulic Pump Replacement SOP
(3, 10014, 2, 23, '2025-01-21 08:00:00', NULL, 70.00, 0, NULL, NULL, NULL, 'Cylinder seal kit installation in progress'),

-- Job 10013 - PM Service (uses custom checklist, no formal SOP)
(4, 10013, 1, 22, '2025-01-19 08:00:00', NULL, 50.00, 0, NULL, NULL, NULL, 'PM service in progress - filter replacement phase');

-- ============================================================================
-- 6. SOP STEP EXECUTION (Checklist completion tracking)
-- ============================================================================

INSERT IGNORE INTO sop_step_execution (step_execution_id, execution_id, step_id, is_completed, completed_by, completed_date, measurement_value, photo_url, remarks) VALUES
-- Job 10001 - Engine Overhaul SOP Steps (All completed)
(1, 1, 1, 1, 18, '2024-11-21 09:30:00', NULL, NULL, 'Drained 85L coolant, 35L engine oil'),
(2, 1, 2, 1, 18, '2024-11-21 11:00:00', NULL, NULL, 'All 24 bolts removed in correct sequence'),
(3, 1, 3, 1, 18, '2024-11-21 12:00:00', '0.15mm warpage', NULL, 'Warpage exceeded spec (0.05mm max) - sent for machining'),
(4, 1, 4, 1, 18, '2024-11-22 14:00:00', NULL, NULL, 'OEM gasket installed after machining'),
(5, 1, 5, 1, 18, '2024-11-23 16:00:00', 'Final torque: 180 Nm', NULL, '3-step torque sequence completed per spec'),

-- Job 10012 - Turbocharger Replacement SOP Steps (Partially completed)
(6, 2, 6, 1, 20, '2025-01-19 11:15:00', NULL, NULL, 'System depressurized safely'),
(7, 2, 7, 1, 20, '2025-01-19 12:00:00', NULL, NULL, 'All lines capped with clean covers'),
(8, 2, 8, 1, 20, '2025-01-19 13:00:00', NULL, NULL, 'Support used during removal'),
(9, 2, 9, 1, 20, '2025-01-21 16:00:00', NULL, NULL, 'New turbo installed with fresh seals'),
(10, 2, 10, 0, NULL, NULL, NULL, NULL, 'Pending - system priming after actuator replacement'),

-- Job 10014 - Hydraulic Pump Replacement SOP Steps
(11, 3, 6, 1, 23, '2025-01-21 08:30:00', 'System at 0 bar', NULL, 'Pressure fully released'),
(12, 3, 7, 1, 23, '2025-01-21 09:30:00', NULL, NULL, 'All connections capped to prevent contamination'),
(13, 3, 8, 1, 23, '2025-01-21 14:00:00', NULL, NULL, 'Cylinder removed with hoist support'),
(14, 3, 9, 0, 23, NULL, NULL, NULL, 'In progress - installing new seal kit'),
(15, 3, 10, 0, NULL, NULL, NULL, NULL, 'Pending - priming after reassembly');

-- ============================================================================
-- 7. JOB AUDIT LOG (Change tracking for critical job fields)
-- ============================================================================

INSERT IGNORE INTO job_audit_log (audit_id, job_id, changed_field, old_value, new_value, change_reason, changed_by, changed_date) VALUES
-- Job 10001 Audit Trail
(1, 10001, 'priority', 'Normal', 'High', 'Customer requested expedited repair due to production impact', 2, '2024-11-15 14:00:00'),
(2, 10001, 'promised_date', '2024-11-28', '2024-11-25', 'Expedited based on customer request', 2, '2024-11-15 14:30:00'),
(3, 10001, 'bay_id', NULL, '1', 'Bay assigned after parts procurement complete', 2, '2024-11-20 10:00:00'),
(4, 10001, 'job_status', 'Active', 'Completed', 'All work completed and QA passed', 2, '2024-11-25 16:00:00'),

-- Job 10010 Audit Trail
(5, 10010, 'priority', 'High', 'Emergency', 'Critical production machine - upgraded to emergency', 1, '2025-01-10 12:00:00'),
(6, 10010, 'bay_id', NULL, '1', 'Emergency bay allocation', 2, '2025-01-10 15:00:00'),

-- Job 10012 Audit Trail
(7, 10012, 'current_state_id', '12', '13', 'QA test failed - boost pressure below spec, rework required', 8, '2025-01-25 14:00:00'),
(8, 10012, 'promised_date', '2025-01-25', '2025-01-28', 'Extended due to rework', 2, '2025-01-25 15:00:00'),

-- Job 10020 Audit Trail
(9, 10020, 'priority', 'Normal', 'High', 'Brake failure is safety critical', 13, '2025-01-28 10:00:00'),

-- Job 10030 Audit Trail
(10, 10030, 'promised_date', '2025-01-15', '2025-01-20', 'Parts delayed from supplier', 11, '2025-01-12 10:00:00'),
(11, 10030, 'promised_date', '2025-01-20', '2025-01-25', 'Further delay - special injector pump requires import', 11, '2025-01-18 14:00:00');

-- ============================================================================
-- 8. SYSTEM LOG (Application activity and error tracking)
-- ============================================================================

INSERT IGNORE INTO system_log (log_id, log_level, module, event_type, event_description, user_id, ip_address, session_id, execution_time_ms, error_message, stack_trace, created_date) VALUES
-- User Login Events
(1, 'INFO', 'AUTH', 'USER_LOGIN', 'User logged in successfully', 1, '192.168.1.10', 'session_abc123', 125, NULL, NULL, '2025-01-28 08:00:00'),
(2, 'INFO', 'AUTH', 'USER_LOGIN', 'User logged in successfully', 4, '192.168.1.15', 'session_def456', 98, NULL, NULL, '2025-01-28 08:05:00'),
(3, 'INFO', 'AUTH', 'USER_LOGIN', 'User logged in successfully', 8, '192.168.1.20', 'session_ghi789', 112, NULL, NULL, '2025-01-28 08:10:00'),
(4, 'WARNING', 'AUTH', 'LOGIN_FAILED', 'Failed login attempt - invalid password', 26, '192.168.1.25', NULL, 45, 'Invalid credentials', NULL, '2025-01-28 08:15:00'),
(5, 'INFO', 'AUTH', 'USER_LOGIN', 'User logged in successfully', 26, '192.168.1.25', 'session_jkl012', 89, NULL, NULL, '2025-01-28 08:16:00'),

-- Job State Changes
(6, 'INFO', 'JOB', 'STATE_CHANGE', 'Job 10012 moved from QA_TEST to REWORK', 8, '192.168.1.20', 'session_ghi789', 234, NULL, NULL, '2025-01-25 14:00:00'),
(7, 'INFO', 'JOB', 'STATE_CHANGE', 'Job 10013 moved from BAY_ASSIGN to DISASSEMBLY', 4, '192.168.1.15', 'session_def456', 189, NULL, NULL, '2025-01-19 08:00:00'),
(8, 'INFO', 'JOB', 'PRIORITY_CHANGE', 'Job 10020 priority changed from Normal to High', 13, '192.168.1.30', 'session_mno345', 156, NULL, NULL, '2025-01-28 10:00:00'),

-- Inventory Events
(9, 'INFO', 'INVENTORY', 'PARTS_ISSUED', 'Parts issued for Job 10012 - Turbocharger', 10, '192.168.1.35', 'session_pqr678', 312, NULL, NULL, '2025-01-19 09:00:00'),
(10, 'WARNING', 'INVENTORY', 'LOW_STOCK', 'SKU-TURBO-001 stock below reorder point', NULL, '192.168.1.1', 'system_batch', 45, 'Stock level: 0, Reorder point: 1', NULL, '2025-01-19 09:05:00'),
(11, 'INFO', 'INVENTORY', 'EMERGENCY_ISSUE', 'Emergency parts issue for Job 10012 - VGT Actuator', 10, '192.168.1.35', 'session_pqr678', 278, NULL, NULL, '2025-01-26 09:00:00'),

-- Cost Tracking Events
(12, 'INFO', 'COST', 'COST_POSTED', 'Labor cost posted for Job 10001', 12, '192.168.1.40', 'session_stu901', 423, NULL, NULL, '2024-11-25 16:30:00'),
(13, 'INFO', 'COST', 'ESTIMATE_APPROVED', 'Estimate EST-2024-0001 approved by Bay Manager', 2, '192.168.1.10', 'session_vwx234', 345, NULL, NULL, '2024-11-17 10:00:00'),

-- Report Generation
(14, 'INFO', 'REPORT', 'REPORT_GENERATED', 'Executive Dashboard Report generated', 1, '192.168.1.10', 'session_yza567', 2345, NULL, NULL, '2025-01-28 09:00:00'),
(15, 'INFO', 'REPORT', 'EXPORT_COMPLETED', 'Monthly Cost Report exported to Excel', 12, '192.168.1.40', 'session_bcd890', 1567, NULL, NULL, '2025-01-28 09:15:00'),

-- System Errors (for debugging/monitoring)
(16, 'ERROR', 'DATABASE', 'CONNECTION_TIMEOUT', 'Database connection timeout during peak load', NULL, '192.168.1.1', 'system_monitor', 30005, 'Connection timeout after 30 seconds', 'java.sql.SQLException: Connection timeout\n    at com.mysql.jdbc.ConnectionImpl...', '2025-01-27 10:30:00'),
(17, 'CRITICAL', 'BACKUP', 'BACKUP_FAILED', 'Scheduled backup failed - disk space low', NULL, '192.168.1.2', 'system_backup', 12345, 'Insufficient disk space on backup drive', NULL, '2025-01-27 02:00:00'),
(18, 'INFO', 'BACKUP', 'BACKUP_COMPLETED', 'Daily backup completed successfully', NULL, '192.168.1.2', 'system_backup', 345678, NULL, NULL, '2025-01-28 02:00:00'),

-- SOP Tracking Events
(19, 'INFO', 'SOP', 'SOP_STARTED', 'SOP-ENG-001 started for Job 10001', 18, '192.168.1.45', 'session_efg123', 156, NULL, NULL, '2024-11-21 08:00:00'),
(20, 'INFO', 'SOP', 'SOP_COMPLETED', 'SOP-ENG-001 completed and verified for Job 10001', 8, '192.168.1.20', 'session_ghi789', 234, NULL, NULL, '2024-11-24 17:00:00'),

-- Calibration Events
(21, 'INFO', 'CALIBRATION', 'CALIBRATION_DUE', 'Instrument INST-002 calibration due in 90 days', NULL, '192.168.1.1', 'system_scheduler', 45, NULL, NULL, '2025-01-20 06:00:00'),
(22, 'WARNING', 'CALIBRATION', 'CALIBRATION_OVERDUE', 'No instruments overdue for calibration', NULL, '192.168.1.1', 'system_scheduler', 78, NULL, NULL, '2025-01-28 06:00:00');

-- ============================================================================
-- UPDATE RELATED DATA
-- ============================================================================

-- Update dim_date to ensure we have dates for 2024-2025 (MySQL compatible)
-- Note: dim_date should already have data from original sample_data.sql
-- This adds any missing recent dates

INSERT IGNORE INTO dim_date (date_key, full_date, year, quarter, quarter_name, month_number, month_name, month_abbr, week_number, day_of_month, day_of_week, day_name, day_abbr, is_weekend, is_holiday, holiday_name, fiscal_year, fiscal_quarter, fiscal_month, is_working_day)
SELECT 
    CAST(DATE_FORMAT(d.date_val, '%Y%m%d') AS UNSIGNED) as date_key,
    d.date_val as full_date,
    YEAR(d.date_val) as year,
    QUARTER(d.date_val) as quarter,
    CONCAT('Q', QUARTER(d.date_val)) as quarter_name,
    MONTH(d.date_val) as month_number,
    MONTHNAME(d.date_val) as month_name,
    LEFT(MONTHNAME(d.date_val), 3) as month_abbr,
    WEEK(d.date_val) as week_number,
    DAY(d.date_val) as day_of_month,
    DAYOFWEEK(d.date_val) as day_of_week,
    DAYNAME(d.date_val) as day_name,
    LEFT(DAYNAME(d.date_val), 3) as day_abbr,
    CASE WHEN DAYOFWEEK(d.date_val) IN (1,7) THEN 1 ELSE 0 END as is_weekend,
    0 as is_holiday,
    NULL as holiday_name,
    CASE WHEN MONTH(d.date_val) <= 3 THEN YEAR(d.date_val)-1 ELSE YEAR(d.date_val) END as fiscal_year,
    CASE WHEN MONTH(d.date_val) IN (4,5,6) THEN 1
         WHEN MONTH(d.date_val) IN (7,8,9) THEN 2
         WHEN MONTH(d.date_val) IN (10,11,12) THEN 3
         ELSE 4 END as fiscal_quarter,
    CASE WHEN MONTH(d.date_val) <= 3 THEN MONTH(d.date_val)+9 ELSE MONTH(d.date_val)-3 END as fiscal_month,
    CASE WHEN DAYOFWEEK(d.date_val) IN (1,7) THEN 0 ELSE 1 END as is_working_day
FROM (
    SELECT DATE_ADD('2024-01-01', INTERVAL seq DAY) as date_val
    FROM (
        SELECT @row := @row + 1 as seq
        FROM (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t1,
             (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t2,
             (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t3,
             (SELECT @row := -1) r
        LIMIT 800
    ) numbers
    WHERE DATE_ADD('2024-01-01', INTERVAL seq DAY) <= '2026-02-28'
) d;

-- ============================================================================
-- VERIFICATION QUERIES
-- ============================================================================

-- Verify data was inserted correctly
SELECT 'job_received_item' as table_name, COUNT(*) as record_count FROM job_received_item
UNION ALL SELECT 'job_task', COUNT(*) FROM job_task
UNION ALL SELECT 'calibration', COUNT(*) FROM calibration
UNION ALL SELECT 'component_failure_probability', COUNT(*) FROM component_failure_probability
UNION ALL SELECT 'sop_execution', COUNT(*) FROM sop_execution
UNION ALL SELECT 'sop_step_execution', COUNT(*) FROM sop_step_execution
UNION ALL SELECT 'job_audit_log', COUNT(*) FROM job_audit_log
UNION ALL SELECT 'system_log', COUNT(*) FROM system_log;

-- ============================================================================
-- END OF ADDITIONAL SAMPLE DATA
-- ============================================================================
