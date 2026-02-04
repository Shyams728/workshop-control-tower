-- ============================================================================
-- WORKSHOP CONTROL TOWER - ASSET EXPANSION (FIXED)
-- Adds 40 additional assets using discrete INSERTs
-- ============================================================================

USE workshop;

-- Dump Trucks
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (101, 1, 'DT-101', 'KOM-930E-2001', 'Dump Truck 101', 'Mine Pit A', 'Jharkhand Iron Ore', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (102, 1, 'DT-102', 'KOM-930E-2002', 'Dump Truck 102', 'Mine Pit A', 'Jharkhand Iron Ore', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (103, 1, 'DT-103', 'KOM-930E-2003', 'Dump Truck 103', 'Mine Pit B', 'Jharkhand Iron Ore', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (104, 1, 'DT-104', 'KOM-930E-2004', 'Dump Truck 104', 'Mine Pit B', 'Jharkhand Iron Ore', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (105, 1, 'DT-105', 'KOM-930E-2005', 'Dump Truck 105', 'Mine Pit C', 'Odisha Mines', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (106, 1, 'DT-106', 'KOM-930E-2006', 'Dump Truck 106', 'Mine Pit C', 'Odisha Mines', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (107, 1, 'DT-107', 'KOM-930E-2007', 'Dump Truck 107', 'Haul Road', 'Odisha Mines', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (108, 1, 'DT-108', 'KOM-930E-2008', 'Dump Truck 108', 'Haul Road', 'Odisha Mines', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (109, 1, 'DT-109', 'KOM-930E-2009', 'Dump Truck 109', 'Workshop Yard', 'Jharkhand Iron Ore', 'Active', 'A', 4500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (110, 1, 'DT-110', 'KOM-930E-2010', 'Dump Truck 110', 'Workshop Yard', 'Jharkhand Iron Ore', 'Active', 'A', 4500000.00, 1);

-- Excavators
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (201, 2, 'EX-201', 'HIT-EX1200-3001', 'Excavator 201', 'Mine Pit A', 'Jharkhand Iron Ore', 'Active', 'A', 3500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (202, 2, 'EX-202', 'HIT-EX1200-3002', 'Excavator 202', 'Mine Pit B', 'Jharkhand Iron Ore', 'Active', 'A', 3500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (203, 2, 'EX-203', 'HIT-EX1200-3003', 'Excavator 203', 'Mine Pit C', 'Odisha Mines', 'Active', 'A', 3500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (204, 2, 'EX-204', 'HIT-EX1200-3004', 'Excavator 204', 'Mine Pit D', 'Odisha Mines', 'Active', 'A', 3500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (205, 2, 'EX-205', 'HIT-EX1200-3005', 'Excavator 205', 'Stockpile', 'Jharkhand Iron Ore', 'Active', 'A', 3500000.00, 1);

-- Dozers
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (301, 3, 'DZ-301', 'CAT-D10T-4001', 'Dozer 301', 'Waste Dump', 'Jharkhand Iron Ore', 'Active', 'B', 2200000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (302, 3, 'DZ-302', 'CAT-D10T-4002', 'Dozer 302', 'Waste Dump', 'Jharkhand Iron Ore', 'Active', 'B', 2200000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (303, 3, 'DZ-303', 'CAT-D10T-4003', 'Dozer 303', 'Clean Up', 'Odisha Mines', 'Active', 'B', 2200000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (304, 3, 'DZ-304', 'CAT-D10T-4004', 'Dozer 304', 'Clean Up', 'Odisha Mines', 'Active', 'B', 2200000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (305, 3, 'DZ-305', 'CAT-D10T-4005', 'Dozer 305', 'Road Maint', 'Jharkhand Iron Ore', 'Active', 'B', 2200000.00, 1);

-- Loaders
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (401, 4, 'WL-401', 'CAT-992K-5001', 'Loader 401', 'Crusher', 'Jharkhand Iron Ore', 'Active', 'B', 2800000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (402, 4, 'WL-402', 'CAT-992K-5002', 'Loader 402', 'Crusher', 'Odisha Mines', 'Active', 'B', 2800000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (403, 4, 'WL-403', 'CAT-992K-5003', 'Loader 403', 'Stockpile', 'Jharkhand Iron Ore', 'Active', 'B', 2800000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (404, 4, 'WL-404', 'CAT-992K-5004', 'Loader 404', 'Stockpile', 'Odisha Mines', 'Active', 'B', 2800000.00, 1);

-- Graders
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (501, 5, 'GR-501', 'CAT-16M-6001', 'Grader 501', 'Haul Road', 'Jharkhand Iron Ore', 'Active', 'C', 1500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (502, 5, 'GR-502', 'CAT-16M-6002', 'Grader 502', 'Haul Road', 'Odisha Mines', 'Active', 'C', 1500000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (503, 5, 'GR-503', 'CAT-16M-6003', 'Grader 503', 'Haul Road', 'Chhattisgarh', 'Active', 'C', 1500000.00, 1);

-- Drills
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (601, 6, 'DR-601', 'AC-PV271-7001', 'Drill 601', 'Bench 1', 'Jharkhand Iron Ore', 'Active', 'B', 3200000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (602, 6, 'DR-602', 'AC-PV271-7002', 'Drill 602', 'Bench 2', 'Odisha Mines', 'Active', 'B', 3200000.00, 1);

-- Utility
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (701, 7, 'UV-701', 'UV-GEN-8001', 'Service Truck 01', 'Mobile', 'Jharkhand Iron Ore', 'Active', 'C', 100000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (702, 7, 'UV-702', 'UV-GEN-8002', 'Service Truck 02', 'Mobile', 'Odisha Mines', 'Active', 'C', 100000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (703, 7, 'UV-703', 'UV-GEN-8003', 'Lube Truck', 'Mobile', 'Jharkhand Iron Ore', 'Active', 'C', 150000.00, 1);
INSERT IGNORE INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, location, mine_site, status, criticality_rating, purchase_cost, is_active) VALUES (704, 7, 'UV-704', 'UV-GEN-8004', 'Fuel Truck', 'Mobile', 'Odisha Mines', 'Active', 'C', 180000.00, 1);

SELECT COUNT(*) as new_asset_count FROM asset WHERE status='Active';
