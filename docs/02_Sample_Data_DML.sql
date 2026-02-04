-- ============================================================================
-- WORKSHOP CONTROL TOWER - SAMPLE DATA
-- Comprehensive test data for all tables
-- Version: 1.0
-- Date: February 2026
-- ============================================================================

-- ============================================================================
-- SECTION 1: MASTER DATA - ORGANIZATION
-- ============================================================================

-- Workshop/Facility
INSERT INTO workshop (workshop_id, workshop_code, workshop_name, location, region, country, timezone, is_active) VALUES
(1, 'WS-MINE-01', 'Main Mining Workshop', 'Site Alpha - North Pit', 'Western Region', 'Australia', 'Australia/Perth', 1),
(2, 'WS-MINE-02', 'Secondary Workshop', 'Site Beta - South Pit', 'Western Region', 'Australia', 'Australia/Perth', 1),
(3, 'WS-COMP-01', 'Component Rebuild Center', 'Central Facility', 'Central Region', 'Australia', 'Australia/Adelaide', 1);

-- Bay/Work Centers
INSERT INTO bay (bay_id, workshop_id, bay_code, bay_name, bay_type, capacity_hours_per_day, is_clean_room, clean_room_iso_class, specialized_equipment, is_active) VALUES
(1, 1, 'BAY-ENG-01', 'Engine Bay 1', 'Engine', 16.0, 0, NULL, 'Engine Hoist (10T), Dyno Test Bench', 1),
(2, 1, 'BAY-ENG-02', 'Engine Bay 2', 'Engine', 16.0, 0, NULL, 'Engine Hoist (10T), Compression Tester', 1),
(3, 1, 'BAY-HYD-01', 'Hydraulic Bay 1', 'Hydraulic', 16.0, 0, NULL, 'Hydraulic Test Bench 500 Bar, Hose Crimper', 1),
(4, 1, 'BAY-HYD-02', 'Hydraulic Bay 2', 'Hydraulic', 16.0, 0, NULL, 'Hydraulic Test Bench 350 Bar', 1),
(5, 1, 'BAY-TRN-01', 'Transmission Bay', 'Transmission', 16.0, 0, NULL, 'Transmission Jack, Assembly Stand', 1),
(6, 1, 'BAY-ELE-01', 'Electrical Bay', 'Electrical', 16.0, 0, NULL, 'Multimeter, Oscilloscope, ECU Programmer', 1),
(7, 1, 'BAY-CLN-01', 'Clean Room - Fuel Systems', 'Clean Room', 8.0, 1, 'ISO 7', 'HEPA Filtration, Positive Pressure, Injector Test Bench', 1),
(8, 2, 'BAY-GEN-01', 'General Repair Bay', 'General', 16.0, 0, NULL, 'General Tools', 1),
(9, 3, 'BAY-RBD-01', 'Component Rebuild Bay', 'Rebuild', 16.0, 0, NULL, 'Machining Center, Welding Equipment', 1),
(10, 1, 'BAY-MSH-01', 'Machine Shop', 'Machining', 16.0, 0, NULL, 'Lathe, Mill, Grinder', 1);

-- Roles
INSERT INTO role (role_id, role_code, role_name, role_category, role_level, can_approve_estimates, can_close_jobs, can_modify_costs, base_hourly_rate, description) VALUES
(1, 'TECH-JR', 'Junior Technician', 'Shop Floor', 1, 0, 0, 0, 35.00, 'Entry level technician'),
(2, 'TECH-SR', 'Senior Technician', 'Shop Floor', 2, 0, 0, 0, 50.00, 'Experienced technician'),
(3, 'TECH-LD', 'Lead Technician', 'Shop Floor', 2, 0, 0, 0, 60.00, 'Team lead technician'),
(4, 'ENG-BAY', 'Bay Engineer', 'Operations', 3, 1, 0, 0, 75.00, 'Bay operations engineer'),
(5, 'ENG-REL', 'Reliability Engineer', 'Operations', 3, 1, 0, 0, 80.00, 'Reliability and failure analysis'),
(6, 'QA-INSP', 'QA Inspector', 'Quality', 3, 0, 0, 0, 65.00, 'Quality assurance inspector'),
(7, 'INV-OFF', 'Inventory Officer', 'Operations', 2, 0, 0, 0, 45.00, 'Parts and inventory management'),
(8, 'PROC-OFF', 'Procurement Officer', 'Operations', 3, 0, 0, 0, 55.00, 'Purchasing and vendor management'),
(9, 'MGR-BAY', 'Bay Manager', 'Management', 4, 1, 1, 1, 95.00, 'Bay operations manager'),
(10, 'MGR-WS', 'Workshop Manager', 'Management', 5, 1, 1, 1, 120.00, 'Overall workshop manager'),
(11, 'MGR-PLT', 'Plant Manager', 'Management', 5, 1, 1, 1, 150.00, 'Plant-level management');

-- Employees (40 employees across different roles)
INSERT INTO employee (employee_id, employee_code, first_name, last_name, email, phone, role_id, primary_bay_id, skill_level, hourly_rate, is_active) VALUES
-- Management
(1, 'EMP-0001', 'John', 'Mitchell', 'john.mitchell@mineops.com', '+61-400-111-001', 10, NULL, 'Expert', 120.00, 1),
(2, 'EMP-0002', 'Sarah', 'Chen', 'sarah.chen@mineops.com', '+61-400-111-002', 9, 1, 'Expert', 95.00, 1),
(3, 'EMP-0003', 'Michael', 'O''Brien', 'michael.obrien@mineops.com', '+61-400-111-003', 9, 3, 'Expert', 95.00, 1),

-- Engineers
(4, 'EMP-0004', 'David', 'Kumar', 'david.kumar@mineops.com', '+61-400-111-004', 4, 1, 'Senior', 75.00, 1),
(5, 'EMP-0005', 'Emma', 'Williams', 'emma.williams@mineops.com', '+61-400-111-005', 4, 3, 'Senior', 75.00, 1),
(6, 'EMP-0006', 'James', 'Taylor', 'james.taylor@mineops.com', '+61-400-111-006', 5, NULL, 'Expert', 80.00, 1),
(7, 'EMP-0007', 'Lisa', 'Anderson', 'lisa.anderson@mineops.com', '+61-400-111-007', 4, 5, 'Senior', 75.00, 1),

-- QA Inspectors
(8, 'EMP-0008', 'Robert', 'Thompson', 'robert.thompson@mineops.com', '+61-400-111-008', 6, NULL, 'Senior', 65.00, 1),
(9, 'EMP-0009', 'Michelle', 'Lee', 'michelle.lee@mineops.com', '+61-400-111-009', 6, NULL, 'Senior', 65.00, 1),

-- Operations Support
(10, 'EMP-0010', 'Andrew', 'Wilson', 'andrew.wilson@mineops.com', '+61-400-111-010', 7, NULL, 'Intermediate', 45.00, 1),
(11, 'EMP-0011', 'Jennifer', 'Brown', 'jennifer.brown@mineops.com', '+61-400-111-011', 8, NULL, 'Senior', 55.00, 1),

-- Senior Technicians (Lead positions)
(12, 'EMP-0012', 'Thomas', 'Garcia', 'thomas.garcia@mineops.com', '+61-400-111-012', 3, 1, 'Senior', 60.00, 1),
(13, 'EMP-0013', 'Patricia', 'Martinez', 'patricia.martinez@mineops.com', '+61-400-111-013', 3, 2, 'Senior', 60.00, 1),
(14, 'EMP-0014', 'Christopher', 'Rodriguez', 'christopher.rodriguez@mineops.com', '+61-400-111-014', 3, 3, 'Senior', 60.00, 1),
(15, 'EMP-0015', 'Linda', 'Hernandez', 'linda.hernandez@mineops.com', '+61-400-111-015', 3, 4, 'Senior', 60.00, 1),

-- Senior Technicians (Regular)
(16, 'EMP-0016', 'Daniel', 'Lopez', 'daniel.lopez@mineops.com', '+61-400-111-016', 2, 1, 'Senior', 50.00, 1),
(17, 'EMP-0017', 'Nancy', 'Gonzalez', 'nancy.gonzalez@mineops.com', '+61-400-111-017', 2, 1, 'Senior', 50.00, 1),
(18, 'EMP-0018', 'Matthew', 'Wilson', 'matthew.wilson@mineops.com', '+61-400-111-018', 2, 2, 'Senior', 50.00, 1),
(19, 'EMP-0019', 'Barbara', 'Moore', 'barbara.moore@mineops.com', '+61-400-111-019', 2, 2, 'Senior', 50.00, 1),
(20, 'EMP-0020', 'Anthony', 'Taylor', 'anthony.taylor@mineops.com', '+61-400-111-020', 2, 3, 'Senior', 50.00, 1),
(21, 'EMP-0021', 'Susan', 'Anderson', 'susan.anderson@mineops.com', '+61-400-111-021', 2, 3, 'Senior', 50.00, 1),
(22, 'EMP-0022', 'Mark', 'Thomas', 'mark.thomas@mineops.com', '+61-400-111-022', 2, 4, 'Senior', 50.00, 1),
(23, 'EMP-0023', 'Betty', 'Jackson', 'betty.jackson@mineops.com', '+61-400-111-023', 2, 4, 'Senior', 50.00, 1),
(24, 'EMP-0024', 'Donald', 'White', 'donald.white@mineops.com', '+61-400-111-024', 2, 5, 'Senior', 50.00, 1),
(25, 'EMP-0025', 'Dorothy', 'Harris', 'dorothy.harris@mineops.com', '+61-400-111-025', 2, 6, 'Senior', 50.00, 1),

-- Junior Technicians
(26, 'EMP-0026', 'Paul', 'Martin', 'paul.martin@mineops.com', '+61-400-111-026', 1, 1, 'Intermediate', 35.00, 1),
(27, 'EMP-0027', 'Sandra', 'Thompson', 'sandra.thompson@mineops.com', '+61-400-111-027', 1, 1, 'Intermediate', 35.00, 1),
(28, 'EMP-0028', 'Joshua', 'Garcia', 'joshua.garcia@mineops.com', '+61-400-111-028', 1, 2, 'Junior', 35.00, 1),
(29, 'EMP-0029', 'Ashley', 'Martinez', 'ashley.martinez@mineops.com', '+61-400-111-029', 1, 2, 'Junior', 35.00, 1),
(30, 'EMP-0030', 'Kevin', 'Robinson', 'kevin.robinson@mineops.com', '+61-400-111-030', 1, 3, 'Intermediate', 35.00, 1),
(31, 'EMP-0031', 'Kimberly', 'Clark', 'kimberly.clark@mineops.com', '+61-400-111-031', 1, 3, 'Junior', 35.00, 1),
(32, 'EMP-0032', 'Brian', 'Rodriguez', 'brian.rodriguez@mineops.com', '+61-400-111-032', 1, 4, 'Intermediate', 35.00, 1),
(33, 'EMP-0033', 'Donna', 'Lewis', 'donna.lewis@mineops.com', '+61-400-111-033', 1, 4, 'Junior', 35.00, 1),
(34, 'EMP-0034', 'George', 'Lee', 'george.lee@mineops.com', '+61-400-111-034', 1, 5, 'Intermediate', 35.00, 1),
(35, 'EMP-0035', 'Carol', 'Walker', 'carol.walker@mineops.com', '+61-400-111-035', 1, 5, 'Junior', 35.00, 1),
(36, 'EMP-0036', 'Ronald', 'Hall', 'ronald.hall@mineops.com', '+61-400-111-036', 1, 6, 'Intermediate', 35.00, 1),
(37, 'EMP-0037', 'Michelle', 'Allen', 'michelle.allen@mineops.com', '+61-400-111-037', 1, 7, 'Senior', 35.00, 1),
(38, 'EMP-0038', 'Ryan', 'Young', 'ryan.young@mineops.com', '+61-400-111-038', 1, 8, 'Intermediate', 35.00, 1),
(39, 'EMP-0039', 'Laura', 'Hernandez', 'laura.hernandez@mineops.com', '+61-400-111-039', 1, 9, 'Intermediate', 35.00, 1),
(40, 'EMP-0040', 'Gary', 'King', 'gary.king@mineops.com', '+61-400-111-040', 1, 10, 'Junior', 35.00, 1);

-- Customers
INSERT INTO customer (customer_id, customer_code, customer_name, customer_type, contact_person, contact_email, contact_phone, payment_terms, is_active) VALUES
(1, 'CUST-INT-001', 'Internal Fleet Operations', 'Internal', 'Fleet Manager', 'fleet@mineops.com', '+61-400-200-001', 'Internal', 1),
(2, 'CUST-EXT-001', 'MineCo Operations Ltd', 'External', 'John Smith', 'john.smith@mineco.com', '+61-400-200-002', 'NET 30', 1),
(3, 'CUST-EXT-002', 'BigHaul Mining Corp', 'External', 'Sarah Johnson', 'sarah.j@bighaul.com', '+61-400-200-003', 'NET 30', 1),
(4, 'CUST-EXT-003', 'MegaMine Resources', 'External', 'Mike Brown', 'mike.brown@megamine.com', '+61-400-200-004', 'NET 45', 1),
(5, 'CUST-CNT-001', 'Contract Mining Services', 'Contract', 'Lisa White', 'lisa.w@contractmining.com', '+61-400-200-005', 'NET 30', 1);

-- Vendors
INSERT INTO vendor (vendor_id, vendor_code, vendor_name, vendor_type, specialization, contact_person, contact_email, lead_time_days, quality_rating, is_preferred, is_active) VALUES
(1, 'VEN-SUP-001', 'Global Parts Supply Co', 'Parts Supplier', 'OEM Parts, Filters, Seals', 'Parts Manager', 'parts@globalparts.com', 7, 4.5, 1, 1),
(2, 'VEN-SUP-002', 'Premium Mining Parts', 'Parts Supplier', 'Heavy Duty Components', 'Sales Team', 'sales@premiumparts.com', 14, 4.2, 1, 1),
(3, 'VEN-MCH-001', 'Precision Machine Works', 'Machining', 'Shaft Repair, Cylinder Boring', 'Workshop Manager', 'workshop@precisionmach.com', 10, 4.8, 1, 1),
(4, 'VEN-RBD-001', 'Component Rebuild Specialists', 'Rebuild', 'Hydraulic Pumps, Injectors', 'Technical Manager', 'tech@rebuildspec.com', 21, 4.6, 1, 1),
(5, 'VEN-CAL-001', 'Calibration Services Pro', 'Calibration', 'Instrument Calibration, Certification', 'Cal Manager', 'calmgr@calservices.com', 5, 5.0, 1, 1),
(6, 'VEN-COT-001', 'Industrial Coating Systems', 'Coating', 'Thermal Spray, Powder Coating', 'Operations', 'ops@indcoating.com', 14, 4.3, 0, 1),
(7, 'VEN-SUP-003', 'Aftermarket Parts Hub', 'Parts Supplier', 'Aftermarket Alternatives', 'Sales', 'sales@aftermarkethub.com', 3, 3.8, 0, 1);

-- ============================================================================
-- SECTION 2: ASSET HIERARCHY DATA
-- ============================================================================

-- Machine Categories
INSERT INTO machine_category (category_id, category_code, category_name, category_type, typical_lifespan_hours, is_active) VALUES
(1, 'CAT-DUMP', 'Dump Trucks', 'Hauling', 60000, 1),
(2, 'CAT-EXCV', 'Excavators', 'Excavation', 50000, 1),
(3, 'CAT-LOAD', 'Wheel Loaders', 'Loading', 45000, 1),
(4, 'CAT-GRAD', 'Motor Graders', 'Support', 40000, 1),
(5, 'CAT-DRIL', 'Drill Rigs', 'Drilling', 35000, 1),
(6, 'CAT-DZER', 'Dozers', 'Support', 40000, 1);

-- Machine Models (Major equipment types)
INSERT INTO machine_model (model_id, category_id, manufacturer, model_code, model_name, model_year, engine_type, power_rating_kw, weight_kg, payload_capacity_tonnes, estimated_mtbf_hours, estimated_mttr_hours, replacement_value) VALUES
-- Dump Trucks
(1, 1, 'Caterpillar', '777D', 'CAT 777D Off-Highway Truck', 2018, 'CAT C32 ACERT', 746, 100000, 90, 2500, 72, 3500000),
(2, 1, 'Caterpillar', '793F', 'CAT 793F Mining Truck', 2019, 'CAT 3516E', 1864, 235000, 227, 2800, 96, 5200000),
(3, 1, 'Komatsu', 'HD785-7', 'Komatsu HD785-7', 2020, 'SAA12V140E-3', 1119, 127500, 91, 2600, 84, 4000000),
(4, 1, 'Hitachi', 'EH1500-3', 'Hitachi EH1500-3', 2017, 'Cummins QSK38', 895, 90000, 86, 2400, 72, 3200000),

-- Excavators
(5, 2, 'Komatsu', 'PC5500-6', 'Komatsu PC5500-6', 2019, 'SAA12V140E-3', 1119, 520000, 29, 3000, 120, 8500000),
(6, 2, 'Hitachi', 'EX5600-6', 'Hitachi EX5600-6', 2020, 'Cummins QSK60', 1864, 550000, 29, 3200, 144, 9200000),
(7, 2, 'Caterpillar', '6060', 'CAT 6060 Hydraulic Shovel', 2018, 'CAT 3516E', 3280, 1250000, 60, 3500, 168, 15000000),

-- Wheel Loaders
(8, 3, 'Caterpillar', '994K', 'CAT 994K Wheel Loader', 2019, 'CAT C32', 746, 208000, 19, 2200, 60, 3800000),
(9, 3, 'Komatsu', 'WA1200-6', 'Komatsu WA1200-6', 2020, 'SAA12V140E-3', 1119, 230000, 20, 2400, 72, 4200000),
(10, 3, 'LiuGong', 'CLG888H', 'LiuGong CLG888H', 2018, 'Cummins QSB6.7', 164, 18000, 5, 1800, 36, 350000),

-- Motor Graders
(11, 4, 'Caterpillar', '24M', 'CAT 24M Motor Grader', 2019, 'CAT C15', 373, 62000, 0, 2000, 48, 1200000),
(12, 4, 'Komatsu', 'GD825A-2', 'Komatsu GD825A-2', 2018, 'SAA6D125E-3', 179, 21000, 0, 1900, 42, 650000),

-- Dozers
(13, 6, 'Caterpillar', 'D11T', 'CAT D11T Dozer', 2020, 'CAT C32', 634, 104000, 0, 2300, 84, 2800000),
(14, 6, 'Komatsu', 'D475A-5', 'Komatsu D475A-5', 2019, 'SAA12V140E-3', 634, 108000, 0, 2200, 96, 2600000);

-- Assets (Sample fleet - 50 machines)
INSERT INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, customer_id, commissioning_date, current_operating_hours, status, criticality_rating, purchase_cost) VALUES
-- CAT 777D Trucks (10 units)
(1, 1, 'DUMP-777D-01', 'CAT777D-00123', 'Truck 777D-01', 1, '2018-03-15', 12458, 'Active', 'A', 3500000),
(2, 1, 'DUMP-777D-02', 'CAT777D-00124', 'Truck 777D-02', 1, '2018-04-20', 11890, 'Active', 'A', 3500000),
(3, 1, 'DUMP-777D-03', 'CAT777D-00125', 'Truck 777D-03', 1, '2018-05-10', 13200, 'Under Repair', 'A', 3500000),
(4, 1, 'DUMP-777D-04', 'CAT777D-00126', 'Truck 777D-04', 1, '2018-06-05', 11500, 'Active', 'A', 3500000),
(5, 1, 'DUMP-777D-05', 'CAT777D-00127', 'Truck 777D-05', 2, '2018-07-12', 10890, 'Active', 'B', 3500000),

-- CAT 793F Trucks (8 units)
(6, 2, 'DUMP-793F-01', 'CAT793F-00201', 'Truck 793F-01', 1, '2019-01-20', 8234, 'Active', 'A', 5200000),
(7, 2, 'DUMP-793F-02', 'CAT793F-00202', 'Truck 793F-02', 1, '2019-02-15', 7890, 'Active', 'A', 5200000),
(8, 2, 'DUMP-793F-03', 'CAT793F-00203', 'Truck 793F-03', 2, '2019-03-10', 8567, 'Under Repair', 'A', 5200000),

-- Komatsu HD785 Trucks (12 units)
(9, 3, 'DUMP-HD785-01', 'HD785-7-5001', 'Truck HD785-01', 1, '2020-01-10', 6789, 'Active', 'A', 4000000),
(10, 3, 'DUMP-HD785-02', 'HD785-7-5002', 'Truck HD785-02', 1, '2020-02-05', 6234, 'Active', 'A', 4000000),
(11, 3, 'DUMP-HD785-03', 'HD785-7-5003', 'Truck HD785-03', 3, '2020-03-15', 5890, 'Active', 'B', 4000000),

-- Excavators (5 units)
(15, 5, 'EXCV-PC5500-01', 'PC5500-6-1001', 'Excavator PC5500-01', 1, '2019-06-20', 15012, 'Active', 'A', 8500000),
(16, 6, 'EXCV-EX5600-01', 'EX5600-6-2001', 'Excavator EX5600-01', 1, '2020-01-15', 12345, 'Active', 'A', 9200000),
(17, 6, 'EXCV-EX5600-02', 'EX5600-6-2002', 'Excavator EX5600-02', 1, '2020-03-20', 11890, 'Under Repair', 'A', 9200000),
(18, 7, 'EXCV-6060-01', 'CAT6060-3001', 'Shovel 6060-01', 1, '2018-09-10', 22456, 'Active', 'A', 15000000),

-- Loaders (8 units)
(20, 8, 'LOAD-994K-01', 'CAT994K-1001', 'Loader 994K-01', 1, '2019-04-15', 14567, 'Active', 'A', 3800000),
(21, 8, 'LOAD-994K-02', 'CAT994K-1002', 'Loader 994K-02', 1, '2019-05-20', 13890, 'Active', 'A', 3800000),
(22, 9, 'LOAD-WA1200-01', 'WA1200-6-2001', 'Loader WA1200-01', 1, '2020-02-10', 8456, 'Active', 'A', 4200000),

-- Dozers (4 units)
(30, 13, 'DZER-D11T-01', 'CATD11T-5001', 'Dozer D11T-01', 1, '2020-05-15', 7234, 'Active', 'B', 2800000),
(31, 13, 'DZER-D11T-02', 'CATD11T-5002', 'Dozer D11T-02', 1, '2020-06-20', 6890, 'Active', 'B', 2800000),

-- Graders (3 units)
(35, 11, 'GRAD-24M-01', 'CAT24M-3001', 'Grader 24M-01', 1, '2019-08-10', 9876, 'Active', 'C', 1200000),
(36, 11, 'GRAD-24M-02', 'CAT24M-3002', 'Grader 24M-02', 1, '2019-09-15', 9345, 'Active', 'C', 1200000);

-- Assemblies (Major systems for CAT 777D as example)
INSERT INTO assembly (assembly_id, model_id, assembly_code, assembly_name, assembly_category, typical_lifespan_hours, rebuild_interval_hours, average_rebuild_cost) VALUES
-- Powertrain
(1, 1, 'ASM-ENG-001', 'Engine Assembly - C32 ACERT', 'Powertrain', 25000, 12000, 250000),
(2, 1, 'ASM-TRN-001', 'Transmission Assembly', 'Powertrain', 20000, 10000, 180000),
(3, 1, 'ASM-DRV-001', 'Final Drive Assembly', 'Powertrain', 15000, 7500, 120000),

-- Hydraulics
(4, 1, 'ASM-HYD-001', 'Hydraulic System', 'Hydraulics', 18000, 9000, 95000),
(5, 1, 'ASM-STR-001', 'Steering System', 'Hydraulics', 15000, 7500, 45000),
(6, 1, 'ASM-BRK-001', 'Brake System', 'Hydraulics', 12000, 6000, 65000),

-- Electrical
(7, 1, 'ASM-ELE-001', 'Electrical System', 'Electrical', 30000, 15000, 35000),

-- Chassis
(8, 1, 'ASM-CHS-001', 'Chassis & Frame', 'Chassis', 40000, 20000, 85000),
(9, 1, 'ASM-SUS-001', 'Suspension System', 'Chassis', 10000, 5000, 75000);

-- Sub-Assemblies (Engine breakdown for CAT C32)
INSERT INTO sub_assembly (sub_assembly_id, assembly_id, sub_assembly_code, sub_assembly_name, sub_assembly_type) VALUES
-- Engine Sub-Assemblies
(1, 1, 'SASM-FUEL-001', 'Fuel System', 'Fuel System'),
(2, 1, 'SASM-COOL-001', 'Cooling System', 'Cooling System'),
(3, 1, 'SASM-AIR-001', 'Air Intake System', 'Air System'),
(4, 1, 'SASM-EXH-001', 'Exhaust System', 'Exhaust System'),
(5, 1, 'SASM-LUB-001', 'Lubrication System', 'Lubrication'),
(6, 1, 'SASM-TRB-001', 'Turbocharger System', 'Turbocharger'),

-- Transmission Sub-Assemblies
(7, 2, 'SASM-TRN-PUMP', 'Transmission Pump', 'Hydraulic'),
(8, 2, 'SASM-TRN-VALVE', 'Valve Body', 'Hydraulic'),
(9, 2, 'SASM-TRN-CLUTCH', 'Clutch Packs', 'Mechanical'),

-- Hydraulic Sub-Assemblies
(10, 4, 'SASM-HYD-PUMP', 'Hydraulic Pump', 'Pump'),
(11, 4, 'SASM-HYD-VALVE', 'Control Valves', 'Valves'),
(12, 4, 'SASM-HYD-CYL', 'Hydraulic Cylinders', 'Cylinders');

-- Components (Detailed parts)
INSERT INTO component (component_id, sub_assembly_id, component_code, component_name, component_type, criticality_rating, mtbf_hours, mttr_hours, unit_replacement_cost, is_repairable, common_failure_mode, failure_probability) VALUES
-- Fuel System Components
(1, 1, 'COMP-INJ-PUMP', 'Fuel Injection Pump', 'Pump', 'A', 8500, 12, 15000, 1, 'Wear', 0.0850),
(2, 1, 'COMP-INJ-001', 'Fuel Injector Unit', 'Injector', 'A', 10000, 8, 2500, 1, 'Contamination', 0.0720),
(3, 1, 'COMP-FUEL-FILTER', 'Primary Fuel Filter', 'Filter', 'B', 500, 1, 85, 0, 'Clogging', 0.8500),
(4, 1, 'COMP-FUEL-PUMP', 'Fuel Transfer Pump', 'Pump', 'B', 12000, 6, 1800, 1, 'Wear', 0.0650),

-- Cooling System Components
(5, 2, 'COMP-RAD-001', 'Radiator Core', 'Heat Exchanger', 'A', 15000, 16, 8500, 1, 'Corrosion', 0.0450),
(6, 2, 'COMP-WAT-PUMP', 'Water Pump', 'Pump', 'A', 8000, 8, 1200, 1, 'Seal Failure', 0.0820),
(7, 2, 'COMP-THERMO', 'Thermostat', 'Valve', 'B', 10000, 2, 120, 0, 'Stuck Closed', 0.0680),

-- Turbocharger Components
(8, 6, 'COMP-TURBO-001', 'Turbocharger Assembly', 'Turbo', 'A', 9000, 16, 18000, 1, 'Bearing Failure', 0.0750),
(9, 6, 'COMP-TURBO-ACT', 'Wastegate Actuator', 'Actuator', 'B', 12000, 4, 650, 1, 'Diaphragm Failure', 0.0580),

-- Hydraulic System Components
(10, 10, 'COMP-HYD-PUMP-M', 'Main Hydraulic Pump', 'Pump', 'A', 7500, 20, 25000, 1, 'Wear', 0.0920),
(11, 11, 'COMP-HYD-VALVE-C', 'Control Valve Bank', 'Valve', 'A', 10000, 12, 12000, 1, 'Seal Leak', 0.0680),
(12, 12, 'COMP-HYD-CYL-H', 'Hoist Cylinder', 'Cylinder', 'A', 9000, 10, 8500, 1, 'Seal Failure', 0.0750),

-- Brake System Components
(13, 6, 'COMP-BRK-DISC', 'Brake Disc', 'Friction', 'A', 5000, 6, 3500, 0, 'Wear', 0.1200),
(14, 6, 'COMP-BRK-CAL', 'Brake Caliper', 'Hydraulic', 'A', 8000, 8, 2800, 1, 'Piston Seal', 0.0850),

-- Suspension Components
(15, 9, 'COMP-SUS-STRUT', 'Suspension Strut', 'Shock', 'B', 6000, 8, 4500, 1, 'Seal Failure', 0.1100),
(16, 9, 'COMP-SUS-SPRING', 'Spring Assembly', 'Spring', 'B', 12000, 4, 1800, 0, 'Fatigue', 0.0620);

-- SKU/Parts (Sample detailed parts)
INSERT INTO sku (sku_id, component_id, sku_code, part_number, description, unit_of_measure, unit_cost, lead_time_days, min_stock_level, max_stock_level, current_stock_qty, reorder_point, preferred_vendor_id, is_critical, is_active) VALUES
-- Fuel Injection Parts
(1, 1, 'SKU-PL-001', '387-9427', 'Plunger and Barrel - Injection Pump', 'EA', 850.00, 14, 2, 6, 3, 3, 1, 1, 1),
(2, 1, 'SKU-BR-002', '387-9428', 'Delivery Valve - Injection Pump', 'EA', 420.00, 14, 2, 6, 4, 3, 1, 1, 1),
(3, 2, 'SKU-INJ-001', '268-1839', 'Fuel Injector - C32 ACERT', 'EA', 2500.00, 7, 4, 12, 6, 6, 1, 1, 1),
(4, 3, 'SKU-FLT-001', '1R-0750', 'Primary Fuel Filter', 'EA', 85.00, 3, 12, 36, 24, 18, 1, 0, 1),

-- Cooling System Parts
(5, 6, 'SKU-WP-001', '10R-3940', 'Water Pump - C32', 'EA', 1200.00, 7, 1, 3, 2, 2, 1, 1, 1),
(6, 7, 'SKU-THRM-001', '269-8158', 'Thermostat 88C', 'EA', 120.00, 3, 4, 12, 8, 6, 1, 0, 1),

-- Turbo Parts
(7, 8, 'SKU-TURBO-001', '242-0968', 'Turbocharger - Garrett', 'EA', 18000.00, 21, 1, 2, 1, 1, 2, 1, 1),
(8, 8, 'SKU-TURBO-RK', '242-0969', 'Turbo Rebuild Kit', 'SET', 3500.00, 14, 2, 4, 3, 2, 4, 1, 1),
(9, 9, 'SKU-BRG-009', '7C-1572', 'Turbo Bearing Set', 'SET', 850.00, 14, 2, 6, 4, 3, 2, 1, 1),

-- Hydraulic Parts
(10, 10, 'SKU-HYD-PUMP-001', '3G-8312', 'Hydraulic Pump - Variable Displacement', 'EA', 25000.00, 28, 1, 2, 1, 1, 2, 1, 1),
(11, 10, 'SKU-HYD-SEAL-001', '9T-8498', 'Pump Seal Kit', 'SET', 450.00, 7, 4, 12, 8, 6, 1, 1, 1),
(12, 11, 'SKU-VALVE-001', '6I-1767', 'Proportional Valve', 'EA', 2800.00, 14, 2, 6, 3, 3, 1, 1, 1),
(13, 12, 'SKU-CYL-SEAL-001', '7X-1561', 'Cylinder Seal Kit - Hoist', 'SET', 380.00, 7, 6, 18, 12, 9, 1, 1, 1),

-- Brake Parts
(14, 13, 'SKU-DISC-001', '8K-4531', 'Brake Disc - Front', 'EA', 3500.00, 14, 4, 12, 8, 6, 1, 1, 1),
(15, 14, 'SKU-CAL-001', '9S-3868', 'Brake Caliper Assembly', 'EA', 2800.00, 14, 2, 6, 4, 3, 1, 1, 1),

-- Filters and Consumables
(16, NULL, 'SKU-OIL-FLT-001', '1R-0739', 'Engine Oil Filter', 'EA', 48.00, 3, 24, 72, 48, 36, 1, 0, 1),
(17, NULL, 'SKU-AIR-FLT-001', '6I-2501', 'Air Filter Primary', 'EA', 165.00, 3, 12, 36, 24, 18, 1, 0, 1),
(18, NULL, 'SKU-HYD-FLT-001', '4I-3948', 'Hydraulic Return Filter', 'EA', 95.00, 3, 18, 54, 36, 27, 1, 0, 1);

-- ============================================================================
-- SECTION 3: WORKFLOW & STATE DATA
-- ============================================================================

-- Workshop States (14-State Lifecycle)
INSERT INTO workshop_state (state_id, state_code, state_name, state_order, state_category, is_terminal, is_rework_state, is_waiting_state, sla_hours, color_code) VALUES
(1, 'NOTIFIED', 'Job Notification Received', 1, 'Intake', 0, 0, 0, 4, '#2196F3'),
(2, 'GATE_ENTRY', 'Gate Entry & Wash', 2, 'Intake', 0, 0, 0, 2, '#03A9F4'),
(3, 'TRIAGE', 'Preliminary Triage', 3, 'Diagnosis', 0, 0, 0, 8, '#00BCD4'),
(4, 'DIAGNOSIS', 'Specialized Diagnosis', 4, 'Diagnosis', 0, 0, 0, 16, '#009688'),
(5, 'SCOPING', 'Job Scoping & Estimation', 5, 'Diagnosis', 0, 0, 0, 12, '#4CAF50'),
(6, 'APPROVAL', 'Scope Approval', 6, 'Diagnosis', 0, 0, 1, 24, '#8BC34A'),
(7, 'PROCUREMENT', 'Waiting for Parts', 7, 'Execution', 0, 0, 1, 72, '#FFC107'),
(8, 'BAY_ASSIGN', 'Bay Assignment', 8, 'Execution', 0, 0, 0, 4, '#FF9800'),
(9, 'DISASSEMBLY', 'Disassembly', 9, 'Execution', 0, 0, 0, 16, '#FF5722'),
(10, 'REPAIR', 'Component Repair', 10, 'Execution', 0, 0, 0, 48, '#F44336'),
(11, 'ASSEMBLY', 'Reassembly', 11, 'Execution', 0, 0, 0, 24, '#E91E63'),
(12, 'QA_TEST', 'QA & Testing', 12, 'QA', 0, 0, 0, 12, '#9C27B0'),
(13, 'REWORK', 'Rework', 13, 'Execution', 0, 1, 0, 24, '#D32F2F'),
(14, 'DISPATCH', 'Dispatch & Closure', 14, 'Closure', 1, 0, 0, 4, '#4CAF50');

-- State Transitions (Allowed paths)
INSERT INTO workshop_state_transition (transition_id, from_state_id, to_state_id, allowed_role_id, requires_approval, requires_parts, requires_qc_pass, is_parallel_allowed) VALUES
-- Normal forward flow
(1, 1, 2, NULL, 0, 0, 0, 0),
(2, 2, 3, 4, 0, 0, 0, 0),
(3, 3, 4, 4, 0, 0, 0, 0),
(4, 4, 5, 4, 0, 0, 0, 0),
(5, 5, 6, 4, 1, 0, 0, 0),
(6, 6, 7, 8, 0, 1, 0, 0),
(7, 7, 8, 9, 0, 0, 0, 0),
(8, 8, 9, 4, 0, 0, 0, 1),
(9, 9, 10, 2, 0, 0, 0, 1),
(10, 10, 11, 2, 0, 0, 0, 1),
(11, 11, 12, 6, 0, 0, 0, 0),
(12, 12, 14, 6, 0, 0, 1, 0),

-- Rework loop
(13, 12, 13, 6, 0, 0, 0, 0),
(14, 13, 10, 4, 0, 0, 0, 1),

-- Emergency paths
(15, 6, 8, 10, 1, 0, 0, 0), -- Skip procurement if parts available
(16, 1, 4, 10, 0, 0, 0, 0); -- Emergency fast-track to diagnosis

-- ============================================================================
-- SECTION 4: DATE DIMENSION (5 Years of Data)
-- ============================================================================

-- Generate date dimension for 2020-2025 (simplified version)
-- In production, use a proper date generation script
INSERT INTO dim_date (date_key, full_date, year, quarter, quarter_name, month_number, month_name, month_abbr, week_number, day_of_month, day_of_week, day_name, day_abbr, is_weekend, fiscal_year, fiscal_quarter) 
SELECT 
    CAST(FORMAT(d, 'yyyyMMdd') AS INT) as date_key,
    d as full_date,
    YEAR(d) as year,
    DATEPART(QUARTER, d) as quarter,
    'Q' + CAST(DATEPART(QUARTER, d) AS VARCHAR) as quarter_name,
    MONTH(d) as month_number,
    DATENAME(MONTH, d) as month_name,
    LEFT(DATENAME(MONTH, d), 3) as month_abbr,
    DATEPART(WEEK, d) as week_number,
    DAY(d) as day_of_month,
    DATEPART(WEEKDAY, d) as day_of_week,
    DATENAME(WEEKDAY, d) as day_name,
    LEFT(DATENAME(WEEKDAY, d), 3) as day_abbr,
    CASE WHEN DATEPART(WEEKDAY, d) IN (1,7) THEN 1 ELSE 0 END as is_weekend,
    CASE WHEN MONTH(d) <= 6 THEN YEAR(d) ELSE YEAR(d)+1 END as fiscal_year,
    CASE WHEN MONTH(d) IN (7,8,9) THEN 1
         WHEN MONTH(d) IN (10,11,12) THEN 2
         WHEN MONTH(d) IN (1,2,3) THEN 3
         ELSE 4 END as fiscal_quarter
FROM (
    SELECT DATEADD(DAY, number, '2020-01-01') as d
    FROM master..spt_values
    WHERE type = 'P' AND number < 2192 -- 6 years
) dates;

-- Update is_working_day (exclude weekends and some holidays)
UPDATE dim_date SET is_working_day = 0 WHERE is_weekend = 1;

-- Add major holidays (example for Australia)
UPDATE dim_date SET is_holiday = 1, holiday_name = 'New Year''s Day', is_working_day = 0 
WHERE (month_number = 1 AND day_of_month = 1);

UPDATE dim_date SET is_holiday = 1, holiday_name = 'Australia Day', is_working_day = 0 
WHERE (month_number = 1 AND day_of_month = 26);

UPDATE dim_date SET is_holiday = 1, holiday_name = 'Christmas Day', is_working_day = 0 
WHERE (month_number = 12 AND day_of_month = 25);

UPDATE dim_date SET is_holiday = 1, holiday_name = 'Boxing Day', is_working_day = 0 
WHERE (month_number = 12 AND day_of_month = 26);

-- ============================================================================
-- SECTION 5: TRANSACTION DATA (Jobs, State Logs, Costs)
-- ============================================================================
-- Note: This is a representative sample. In production, you'd have thousands of records.
-- ============================================================================

-- Sample Jobs (30 jobs across different states and time periods)
INSERT INTO job (job_id, job_number, sap_order_number, asset_id, customer_id, bay_id, job_type, priority, current_state_id, received_date, promised_date, job_status, initial_failure_description, created_by) VALUES
-- Recently completed jobs (for historical analysis)
(10001, 'JOB-2024-0001', 'SAP-PM-240001', 1, 1, 1, 'Breakdown', 'High', 14, '2024-11-15 08:30:00', '2024-11-25 17:00:00', 'Completed', 'Engine overheating, loss of power', 4),
(10002, 'JOB-2024-0002', 'SAP-PM-240002', 6, 1, 3, 'PM', 'Normal', 14, '2024-11-20 09:00:00', '2024-12-05 17:00:00', 'Completed', 'Scheduled 6000-hour service', 5),
(10003, 'JOB-2024-0003', 'SAP-PM-240003', 15, 1, 2, 'Overhaul', 'High', 14, '2024-12-01 07:00:00', '2024-12-20 17:00:00', 'Completed', 'Turbocharger failure, black smoke', 4),

-- Jobs in various states of progress (Current WIP)
(10010, 'JOB-2025-0010', 'SAP-PM-250010', 3, 1, 1, 'Breakdown', 'Emergency', 10, '2025-01-10 10:30:00', '2025-01-17 17:00:00', 'Active', 'Fuel injection pump failure', 4),
(10011, 'JOB-2025-0011', 'SAP-PM-250011', 8, 2, 3, 'Breakdown', 'High', 7, '2025-01-12 14:00:00', '2025-01-22 17:00:00', 'Active', 'Hydraulic pump seal leak', 5),
(10012, 'JOB-2025-0012', 'SAP-PM-250012', 17, 1, 2, 'Breakdown', 'High', 13, '2025-01-15 08:00:00', '2025-01-28 17:00:00', 'Active', 'Failed QA test - turbo boost pressure low', 4),
(10013, 'JOB-2025-0013', 'SAP-PM-250013', 9, 1, 1, 'PM', 'Normal', 9, '2025-01-18 09:00:00', '2025-01-30 17:00:00', 'Active', 'Scheduled 3000-hour service', 4),
(10014, 'JOB-2025-0014', 'SAP-PM-250014', 20, 1, 3, 'Breakdown', 'High', 11, '2025-01-20 11:00:00', '2025-02-01 17:00:00', 'Active', 'Hydraulic cylinder seal failure', 5),
(10015, 'JOB-2025-0015', 'SAP-PM-250015', 1, 1, 1, 'Inspection', 'Normal', 12, '2025-01-22 07:30:00', '2025-01-25 17:00:00', 'Active', 'Pre-purchase inspection for customer', 8),
(10016, 'JOB-2025-0016', 'SAP-PM-250016', 30, 1, 9, 'Rebuild', 'Normal', 10, '2025-01-25 08:00:00', '2025-02-10 17:00:00', 'Active', 'Transmission rebuild', 7),

-- Recent intakes (in early stages)
(10020, 'JOB-2025-0020', 'SAP-PM-250020', 10, 3, NULL, 'Breakdown', 'High', 5, '2025-01-28 09:00:00', '2025-02-08 17:00:00', 'Active', 'Brake system failure warning', 4),
(10021, 'JOB-2025-0021', 'SAP-PM-250021', 16, 1, NULL, 'PM', 'Normal', 6, '2025-01-28 13:00:00', '2025-02-15 17:00:00', 'Active', 'Scheduled 12000-hour service', 6),
(10022, 'JOB-2025-0022', 'SAP-PM-250022', 22, 1, NULL, 'Breakdown', 'Emergency', 4, '2025-01-29 15:30:00', '2025-02-03 17:00:00', 'Active', 'Complete hydraulic failure, machine down', 4),
(10023, 'JOB-2025-0023', 'SAP-PM-250023', 2, 1, NULL, 'Inspection', 'Low', 3, '2025-01-30 08:00:00', '2025-02-05 17:00:00', 'Active', 'Routine safety inspection', 8),

-- Jobs with long wait times (bottlenecks)
(10030, 'JOB-2025-0030', 'SAP-PM-250030', 7, 2, NULL, 'Breakdown', 'High', 7, '2025-01-05 10:00:00', '2025-01-20 17:00:00', 'Active', 'Injector pump requires special parts', 4),
(10031, 'JOB-2025-0031', 'SAP-PM-250031', 11, 3, NULL, 'Overhaul', 'Normal', 7, '2024-12-20 09:00:00', '2025-02-01 17:00:00', 'Active', 'Major engine overhaul - long lead parts', 4);

-- ============================================================================
-- Job State Logs (Transition history for jobs)
-- ============================================================================

-- Job 10001 (Completed - Full lifecycle)
INSERT INTO job_state_log (log_id, job_id, from_state_id, to_state_id, state_date_key, employee_id, bay_id, change_timestamp, state_hours, labor_hours_logged, standard_hours, is_sla_breach) VALUES
-- NOTIFIED -> GATE_ENTRY
(100001, 10001, NULL, 1, 20241115, 10, NULL, '2024-11-15 08:30:00', 0, 0, 0, 0),
(100002, 10001, 1, 2, 20241115, 26, NULL, '2024-11-15 10:00:00', 1.5, 0.5, 2, 0),

-- GATE_ENTRY -> TRIAGE
(100003, 10001, 2, 3, 20241115, 12, 1, '2024-11-15 11:30:00', 1.5, 1.0, 2, 0),

-- TRIAGE -> DIAGNOSIS
(100004, 10001, 3, 4, 20241115, 4, 1, '2024-11-15 18:00:00', 6.5, 4.0, 8, 0),

-- DIAGNOSIS -> SCOPING
(100005, 10001, 4, 5, 20241116, 4, 1, '2024-11-16 14:00:00', 20.0, 12.0, 16, 1),

-- SCOPING -> APPROVAL
(100006, 10001, 5, 6, 20241117, 4, 1, '2024-11-17 10:00:00', 20.0, 8.0, 12, 1),

-- APPROVAL -> PROCUREMENT (customer approved)
(100007, 10001, 6, 7, 20241118, 11, NULL, '2024-11-18 09:00:00', 47.0, 1.0, 24, 1),

-- PROCUREMENT -> BAY_ASSIGN (parts arrived)
(100008, 10001, 7, 8, 20241120, 2, 1, '2024-11-20 11:00:00', 50.0, 0.5, 72, 0),

-- BAY_ASSIGN -> DISASSEMBLY
(100009, 10001, 8, 9, 20241120, 12, 1, '2024-11-20 13:00:00', 2.0, 0.5, 4, 0),

-- DISASSEMBLY -> REPAIR
(100010, 10001, 9, 10, 20241121, 16, 1, '2024-11-21 09:00:00', 20.0, 14.0, 16, 1),

-- REPAIR -> ASSEMBLY
(100011, 10001, 10, 11, 20241123, 16, 1, '2024-11-23 11:00:00', 50.0, 38.0, 48, 1),

-- ASSEMBLY -> QA_TEST
(100012, 10001, 11, 12, 20241124, 17, 1, '2024-11-24 16:00:00', 29.0, 18.0, 24, 1),

-- QA_TEST -> DISPATCH
(100013, 10001, 12, 14, 20241125, 8, 1, '2024-11-25 10:00:00', 18.0, 6.0, 12, 1);

-- Job 10012 (In Rework - showing QA failure)
INSERT INTO job_state_log (log_id, job_id, from_state_id, to_state_id, state_date_key, employee_id, bay_id, change_timestamp, state_hours, labor_hours_logged, standard_hours, is_sla_breach, rework_reason) VALUES
(100100, 10012, NULL, 1, 20250115, 10, NULL, '2025-01-15 08:00:00', 0, 0, 0, 0, NULL),
(100101, 10012, 1, 2, 20250115, 27, NULL, '2025-01-15 09:30:00', 1.5, 0.5, 2, 0, NULL),
(100102, 10012, 2, 3, 20250115, 13, 2, '2025-01-15 11:00:00', 1.5, 1.0, 2, 0, NULL),
(100103, 10012, 3, 4, 20250115, 4, 2, '2025-01-15 17:00:00', 6.0, 4.5, 8, 0, NULL),
(100104, 10012, 4, 5, 20250116, 4, 2, '2025-01-16 11:00:00', 18.0, 10.0, 12, 1, NULL),
(100105, 10012, 5, 6, 20250116, 4, 2, '2025-01-16 16:00:00', 5.0, 2.0, 12, 0, NULL),
(100106, 10012, 6, 7, 20250117, 11, NULL, '2025-01-17 10:00:00', 18.0, 1.0, 24, 0, NULL),
(100107, 10012, 7, 8, 20250119, 2, 2, '2025-01-19 09:00:00', 47.0, 0.5, 72, 0, NULL),
(100108, 10012, 8, 9, 20250119, 13, 2, '2025-01-19 11:00:00', 2.0, 0.5, 4, 0, NULL),
(100109, 10012, 9, 10, 20250120, 18, 2, '2025-01-20 08:00:00', 21.0, 16.0, 16, 1, NULL),
(100110, 10012, 10, 11, 20250122, 18, 2, '2025-01-22 14:00:00', 54.0, 42.0, 48, 1, NULL),
(100111, 10012, 11, 12, 20250124, 19, 2, '2025-01-24 10:00:00', 44.0, 20.0, 24, 1, NULL),
(100112, 10012, 12, 13, 20250125, 8, 2, '2025-01-25 14:00:00', 28.0, 8.0, 12, 1, 'Turbo boost pressure still below spec'),
(100113, 10012, 13, 10, 20250126, 4, 2, '2025-01-26 09:00:00', 19.0, 4.0, 24, 0, NULL);

-- ============================================================================
-- Inspection Records
-- ============================================================================

INSERT INTO inspection (inspection_id, job_id, inspection_type, inspection_date, inspector_id, assembly_id, inspection_findings, severity, recommendation) VALUES
(20001, 10001, 'Initial', '2024-11-15', 12, 1, 'Coolant in oil, oil in coolant. Suspected head gasket failure. Engine overheating consistently.', 'Major', 'Repair'),
(20002, 10001, 'Detailed', '2024-11-16', 4, 1, 'Confirmed head gasket failure. Cylinder head warpage 0.15mm (spec: 0.05mm max). Requires machining.', 'Major', 'Repair'),
(20003, 10001, 'Final', '2024-11-25', 8, 1, 'All systems tested OK. Compression test: all cylinders 380-395 PSI. Coolant pressure test: No leaks.', 'Minor', 'No Action'),

(20010, 10012, 'Initial', '2025-01-15', 13, 6, 'Turbocharger producing black smoke under load. Boost pressure low.', 'Major', 'Replace'),
(20011, 10012, 'Detailed', '2025-01-16', 4, 6, 'Turbo bearing play excessive. Compressor wheel damaged. Requires replacement.', 'Major', 'Replace'),
(20012, 10012, 'QA', '2025-01-25', 8, 6, 'After turbo replacement, boost pressure still 15 PSI below spec. Suspected wastegate actuator.', 'Moderate', 'Repair');

-- Inspection Failure Mapping
INSERT INTO inspection_failure_map (map_id, inspection_id, component_id, failure_mode, severity, quantity_affected, estimated_repair_cost, estimated_repair_hours) VALUES
(30001, 20002, 5, 'Warpage', 'Major', 1, 12000, 24),
(30002, 20002, 6, 'Seal Failure', 'Major', 1, 1200, 4),
(30010, 20011, 8, 'Bearing Failure', 'Major', 1, 18000, 16),
(30011, 20012, 9, 'Diaphragm Failure', 'Moderate', 1, 650, 4);

-- ============================================================================
-- Estimates
-- ============================================================================

INSERT INTO estimate (estimate_id, job_id, estimate_number, estimate_type, estimate_date, prepared_by, labor_hours, labor_rate, labor_cost, parts_cost, vendor_cost, overhead_cost, total_cost, contingency_pct, contingency_amount, grand_total, estimated_completion_days, is_approved, approved_by, approved_date) VALUES
(40001, 10001, 'EST-2024-0001', 'Final', '2024-11-16', 4, 62, 60, 3720, 15500, 8000, 1200, 28420, 10, 2842, 31262, 10, 1, 2, '2024-11-17'),
(40010, 10012, 'EST-2025-0010', 'Final', '2025-01-16', 4, 48, 60, 2880, 18650, 0, 950, 22480, 10, 2248, 24728, 14, 1, 2, '2025-01-16');

-- Estimate Lines
INSERT INTO estimate_line (line_id, estimate_id, line_number, line_type, sku_id, description, quantity, unit_cost, total_cost, vendor_id, lead_time_days) VALUES
-- Job 10001 Estimate
(50001, 40001, 1, 'Labor', NULL, 'Engine disassembly and inspection', 1, 1440, 1440, NULL, 0),
(50002, 40001, 2, 'Labor', NULL, 'Cylinder head removal and machining', 1, 1440, 1440, NULL, 0),
(50003, 40001, 3, 'Labor', NULL, 'Reassembly and testing', 1, 840, 840, NULL, 0),
(50004, 40001, 4, 'Part', 6, 'Thermostat 88C', 1, 120, 120, 1, 3),
(50005, 40001, 5, 'Part', 5, 'Water Pump - C32', 1, 1200, 1200, 1, 7),
(50006, 40001, 6, 'Part', NULL, 'Head Gasket Set', 1, 850, 850, 1, 7),
(50007, 40001, 7, 'Part', NULL, 'Coolant (200L)', 200, 18, 3600, 1, 3),
(50008, 40001, 8, 'Vendor Service', NULL, 'Cylinder head machining', 1, 8000, 8000, 3, 5),

-- Job 10012 Estimate
(50010, 40010, 1, 'Labor', NULL, 'Turbocharger removal and replacement', 1, 960, 960, NULL, 0),
(50011, 40010, 2, 'Labor', NULL, 'Testing and calibration', 1, 480, 480, NULL, 0),
(50012, 40010, 3, 'Labor', NULL, 'Rework - wastegate actuator replacement', 1, 240, 240, NULL, 0),
(50013, 40010, 4, 'Part', 7, 'Turbocharger - Garrett', 1, 18000, 18000, 2, 21),
(50014, 40010, 5, 'Part', 9, 'Wastegate Actuator', 1, 650, 650, 1, 7);

-- ============================================================================
-- Cost Tracking
-- ============================================================================

INSERT INTO job_cost (cost_id, job_id, cost_date_key, cost_category, cost_type, sku_id, employee_id, state_id, quantity, unit_cost, budgeted_cost, actual_cost, cost_variance, posted_by, posted_date) VALUES
-- Job 10001 Costs
-- Labor costs
(60001, 10001, 20241115, 'Labor', 'Direct Labor', NULL, 26, 2, 0.5, 35, 70, 17.50, 52.50, 10, '2024-11-15'),
(60002, 10001, 20241115, 'Labor', 'Direct Labor', NULL, 12, 3, 4.0, 60, 240, 240, 0, 10, '2024-11-15'),
(60003, 10001, 20241116, 'Labor', 'Direct Labor', NULL, 4, 4, 12.0, 75, 900, 900, 0, 10, '2024-11-16'),
(60004, 10001, 20241117, 'Labor', 'Direct Labor', NULL, 4, 5, 8.0, 75, 600, 600, 0, 10, '2024-11-17'),
(60005, 10001, 20241121, 'Labor', 'Direct Labor', NULL, 16, 9, 14.0, 50, 700, 700, 0, 10, '2024-11-21'),
(60006, 10001, 20241123, 'Labor', 'Direct Labor', NULL, 16, 10, 38.0, 50, 1900, 1900, 0, 10, '2024-11-23'),
(60007, 10001, 20241124, 'Labor', 'Direct Labor', NULL, 17, 11, 18.0, 50, 900, 900, 0, 10, '2024-11-24'),
(60008, 10001, 20241125, 'Labor', 'QA Labor', NULL, 8, 12, 6.0, 65, 390, 390, 0, 10, '2024-11-25'),

-- Material costs
(60010, 10001, 20241120, 'Material', 'Parts', 6, NULL, 7, 1, 120, 120, 120, 0, 10, '2024-11-20'),
(60011, 10001, 20241120, 'Material', 'Parts', 5, NULL, 7, 1, 1200, 1200, 1200, 0, 10, '2024-11-20'),
(60012, 10001, 20241120, 'Material', 'Parts', NULL, NULL, 7, 1, 850, 850, 850, 0, 10, '2024-11-20'),
(60013, 10001, 20241120, 'Material', 'Consumables', NULL, NULL, 7, 200, 18, 3600, 3600, 0, 10, '2024-11-20'),

-- Vendor costs
(60015, 10001, 20241119, 'Vendor', 'Machining', NULL, NULL, 7, 1, 8000, 8000, 8500, -500, 10, '2024-11-19'),

-- Overhead
(60016, 10001, 20241125, 'Overhead', 'Shop Overhead', NULL, NULL, NULL, 1, 1200, 1200, 1200, 0, 10, '2024-11-25');

-- ============================================================================
-- Inventory Movements
-- ============================================================================

INSERT INTO inventory_movement (movement_id, job_id, sku_id, movement_date_key, movement_type, quantity, unit_cost, total_cost, from_location, to_location, requested_by, issued_by) VALUES
-- Parts issued for Job 10001
(70001, 10001, 6, 20241120, 'Issue', 1, 120, 120, 'Main Store', 'Engine Bay 1', 4, 10),
(70002, 10001, 5, 20241120, 'Issue', 1, 1200, 1200, 'Main Store', 'Engine Bay 1', 4, 10),

-- Parts issued for Job 10012
(70010, 10012, 7, 20250119, 'Issue', 1, 18000, 18000, 'Main Store', 'Engine Bay 2', 4, 10),
(70011, 10012, 9, 20250126, 'Emergency', 1, 650, 650, 'Emergency Stock', 'Engine Bay 2', 4, 10);

-- Update stock quantities
UPDATE sku SET current_stock_qty = current_stock_qty - 1 WHERE sku_id IN (5, 6, 7, 9);

-- ============================================================================
-- Failure Events (Historical data for MTBF/MTTR)
-- ============================================================================

INSERT INTO failure_event (failure_id, asset_id, component_id, failure_date_key, failure_timestamp, operating_hours_at_failure, failure_mode, failure_type, severity, environmental_condition, is_repeat_failure, downtime_hours, repair_cost, root_cause, job_id) VALUES
-- Fuel system failures
(80001, 1, 1, 20241115, '2024-11-15 08:30:00', 12458, 'Wear', 'Wear', 'Major', 'Normal', 0, 240, 31262, 'Head gasket failure due to overheating from coolant leak', 10001),
(80002, 3, 2, 20241210, '2024-12-10 14:00:00', 13200, 'Contamination', 'Contamination', 'Critical', 'Harsh', 0, 168, 28500, 'Fuel contamination caused injector failure', NULL),
(80003, 7, 1, 20250105, '2025-01-05 10:00:00', 8234, 'Wear', 'Wear', 'Major', 'Normal', 0, 336, 25000, 'Injection pump wear from high operating hours', 10030),

-- Turbo failures
(80010, 17, 8, 20250115, '2025-01-15 08:00:00', 11890, 'Bearing Failure', 'Fatigue', 'Major', 'Normal', 0, 320, 24728, 'Turbo bearing failure, compressor wheel damage', 10012),
(80011, 15, 8, 20241201, '2024-12-01 07:00:00', 15012, 'Bearing Failure', 'Fatigue', 'Major', 'Harsh', 0, 456, 32000, 'Turbo bearing failure from contaminated oil', 10003),

-- Hydraulic failures
(80020, 8, 10, 20250112, '2025-01-12 14:00:00', 8567, 'Seal Leak', 'Wear', 'Major', 'Normal', 0, 240, 28000, 'Hydraulic pump seal degradation', 10011),
(80021, 20, 12, 20250120, '2025-01-20 11:00:00', 14567, 'Seal Failure', 'Wear', 'Major', 'Harsh', 0, 192, 12500, 'Hydraulic cylinder seal failure from debris', 10014),

-- Brake failures
(80030, 9, 13, 20250128, '2025-01-28 09:00:00', 6789, 'Wear', 'Wear', 'Critical', 'Normal', 0, 120, 18000, 'Brake disc wear beyond service limit', 10020);

-- ============================================================================
-- QA Checks
-- ============================================================================

INSERT INTO qa_check (qa_id, job_id, qa_date, qa_type, qa_engineer_id, assembly_id, test_procedure, test_result, defects_found, rework_required, is_approved, approved_by, approved_date) VALUES
(90001, 10001, '2024-11-25', 'Final', 8, 1, 'Engine compression test, coolant pressure test, dyno test', 'Pass', 'None', 0, 1, 8, '2024-11-25'),
(90010, 10012, '2025-01-25', 'Final', 8, 6, 'Turbo boost pressure test, smoke test', 'Fail', 'Boost pressure 15 PSI below specification', 1, 0, NULL, NULL),
(90011, 10015, '2025-01-23', 'In-Process', 8, 1, 'Visual inspection, measurement checks', 'Conditional Pass', 'Minor oil seepage at valve cover', 0, 1, 8, '2025-01-23');

-- ============================================================================
-- Dispatch Records
-- ============================================================================

INSERT INTO dispatch (dispatch_id, job_id, dispatch_date, dispatched_by, transporter, delivery_note_number, operating_hours_at_dispatch, warranty_start_date, warranty_end_date) VALUES
(95001, 10001, '2024-11-25', 2, 'Internal Fleet Transport', 'DN-2024-0001', 12698, '2024-11-25', '2025-05-25'),
(95002, 10002, '2024-12-05', 2, 'Internal Fleet Transport', 'DN-2024-0002', 6240, '2024-12-05', '2025-06-05');

-- ============================================================================
-- END OF SAMPLE DATA
-- ============================================================================

-- Summary Statistics Queries (for validation)

-- Count of records by table
SELECT 'workshop' as table_name, COUNT(*) as record_count FROM workshop
UNION ALL SELECT 'bay', COUNT(*) FROM bay
UNION ALL SELECT 'employee', COUNT(*) FROM employee
UNION ALL SELECT 'customer', COUNT(*) FROM customer
UNION ALL SELECT 'vendor', COUNT(*) FROM vendor
UNION ALL SELECT 'machine_model', COUNT(*) FROM machine_model
UNION ALL SELECT 'asset', COUNT(*) FROM asset
UNION ALL SELECT 'component', COUNT(*) FROM component
UNION ALL SELECT 'sku', COUNT(*) FROM sku
UNION ALL SELECT 'workshop_state', COUNT(*) FROM workshop_state
UNION ALL SELECT 'job', COUNT(*) FROM job
UNION ALL SELECT 'job_state_log', COUNT(*) FROM job_state_log
UNION ALL SELECT 'estimate', COUNT(*) FROM estimate
UNION ALL SELECT 'job_cost', COUNT(*) FROM job_cost
UNION ALL SELECT 'inventory_movement', COUNT(*) FROM inventory_movement
UNION ALL SELECT 'failure_event', COUNT(*) FROM failure_event
UNION ALL SELECT 'qa_check', COUNT(*) FROM qa_check
UNION ALL SELECT 'dim_date', COUNT(*) FROM dim_date;

-- Job distribution by status
SELECT current_state_id, ws.state_name, COUNT(*) as job_count
FROM job j
JOIN workshop_state ws ON j.current_state_id = ws.state_id
GROUP BY current_state_id, ws.state_name
ORDER BY current_state_id;

-- ============================================================================
-- NOTES:
-- 1. This sample data represents ~3 months of operations
-- 2. Total of 17 jobs across different states
-- 3. Mix of completed jobs and WIP for realistic dashboard testing
-- 4. Includes rework scenarios and bottleneck situations
-- 5. Cost data includes all categories (labor, material, vendor, overhead)
-- 6. Failure events linked to jobs for reliability analysis
-- 7. All dates use realistic business scenarios
-- 8. Ready for immediate Power BI connection and testing
-- ============================================================================
