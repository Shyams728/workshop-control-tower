-- ============================================================================
-- WORKSHOP CONTROL TOWER - INDIAN CONTEXT SAMPLE DATA
-- Comprehensive test data for all tables - Adapted for Indian Mining Industry
-- Version: 2.0
-- Date: February 2026
-- ============================================================================

-- ============================================================================
-- SECTION 1: MASTER DATA - ORGANIZATION
-- ============================================================================

-- Workshop/Facility (Indian Locations)
INSERT INTO workshop (workshop_id, workshop_code, workshop_name, location, city, state, country, pincode, timezone, gst_number, is_active) VALUES
(1, 'WS-CHH-001', 'Chhattisgarh Main Workshop', 'Korba Mining Area', 'Korba', 'Chhattisgarh', 'India', '495450', 'Asia/Kolkata', '22AAAAA0000A1Z5', 1),
(2, 'WS-ODI-001', 'Odisha Iron Ore Workshop', 'Barbil Mining Complex', 'Barbil', 'Odisha', 'India', '758035', 'Asia/Kolkata', '21BBBBB0000B1Z5', 1),
(3, 'WS-JHA-001', 'Jharkhand Coal Workshop', 'Dhanbad Coal Belt', 'Dhanbad', 'Jharkhand', 'India', '826001', 'Asia/Kolkata', '20CCCCC0000C1Z5', 1),
(4, 'WS-MUM-001', 'Mumbai Component Rebuild Center', 'Navi Mumbai Industrial Area', 'Navi Mumbai', 'Maharashtra', 'India', '400706', 'Asia/Kolkata', '27DDDDD0000D1Z5', 1),
(5, 'WS-GOA-001', 'Goa Bauxite Workshop', 'Sanguem Mining Area', 'Sanguem', 'Goa', 'India', '403704', 'Asia/Kolkata', '30EEEEE0000E1Z5', 1);

-- Bay/Work Centers
INSERT INTO bay (bay_id, workshop_id, bay_code, bay_name, bay_type, capacity_hours_per_day, is_clean_room, clean_room_iso_class, specialized_equipment, is_active) VALUES
(1, 1, 'BAY-ENG-01', 'Engine Bay 1', 'Engine', 16.0, 0, NULL, 'Engine Hoist (15T), Dyno Test Bench', 1),
(2, 1, 'BAY-ENG-02', 'Engine Bay 2', 'Engine', 16.0, 0, NULL, 'Engine Hoist (15T), Compression Tester', 1),
(3, 1, 'BAY-HYD-01', 'Hydraulic Bay 1', 'Hydraulic', 16.0, 0, NULL, 'Hydraulic Test Bench 500 Bar, Hose Crimper', 1),
(4, 1, 'BAY-HYD-02', 'Hydraulic Bay 2', 'Hydraulic', 16.0, 0, NULL, 'Hydraulic Test Bench 350 Bar', 1),
(5, 1, 'BAY-TRN-01', 'Transmission Bay', 'Transmission', 16.0, 0, NULL, 'Transmission Jack (10T), Assembly Stand', 1),
(6, 1, 'BAY-ELE-01', 'Electrical Bay', 'Electrical', 16.0, 0, NULL, 'Multimeter, Oscilloscope, ECU Programmer', 1),
(7, 1, 'BAY-CLN-01', 'Clean Room - Fuel Systems', 'Clean Room', 8.0, 1, 'ISO 7', 'HEPA Filtration, Positive Pressure, Injector Test Bench', 1),
(8, 2, 'BAY-GEN-01', 'General Repair Bay', 'General', 16.0, 0, NULL, 'General Tools, Welding Machine', 1),
(9, 2, 'BAY-TYRE-01', 'Tyre Bay', 'Tyre', 16.0, 0, NULL, 'Tyre Handler, Balancing Machine', 1),
(10, 3, 'BAY-UND-01', 'Undercarriage Bay', 'Undercarriage', 16.0, 0, NULL, 'Track Press, Undercarriage Stand', 1),
(11, 4, 'BAY-MSH-01', 'Machine Shop', 'Machining', 16.0, 0, NULL, 'CNC Lathe, Vertical Mill, Surface Grinder', 1),
(12, 4, 'BAY-RBD-01', 'Component Rebuild Bay', 'Rebuild', 16.0, 0, NULL, 'Cylinder Boring Machine, Honing Machine', 1),
(13, 5, 'BAY-WSH-01', 'Wash Bay', 'Washing', 8.0, 0, NULL, 'High Pressure Washer, Degreaser', 1);

-- Roles (Indian Context)
INSERT INTO role (role_id, role_code, role_name, role_category, role_level, can_approve_estimates, can_close_jobs, can_modify_costs, base_hourly_rate, description) VALUES
(1, 'TECH-JR', 'Junior Technician', 'Shop Floor', 1, 0, 0, 0, 250.00, 'Entry level technician'),
(2, 'TECH-SR', 'Senior Technician', 'Shop Floor', 2, 0, 0, 0, 400.00, 'Experienced technician'),
(3, 'TECH-LD', 'Lead Technician', 'Shop Floor', 2, 0, 0, 0, 500.00, 'Team lead technician'),
(4, 'ENG-BAY', 'Bay Engineer', 'Operations', 3, 1, 0, 0, 650.00, 'Bay operations engineer'),
(5, 'ENG-REL', 'Reliability Engineer', 'Operations', 3, 1, 0, 0, 750.00, 'Reliability and failure analysis'),
(6, 'QA-INSP', 'QA Inspector', 'Quality', 3, 0, 0, 0, 550.00, 'Quality assurance inspector'),
(7, 'INV-OFF', 'Inventory Officer', 'Operations', 2, 0, 0, 0, 350.00, 'Parts and inventory management'),
(8, 'PROC-OFF', 'Procurement Officer', 'Operations', 3, 0, 0, 0, 450.00, 'Purchasing and vendor management'),
(9, 'MGR-BAY', 'Bay Manager', 'Management', 4, 1, 1, 1, 850.00, 'Bay operations manager'),
(10, 'MGR-WS', 'Workshop Manager', 'Management', 5, 1, 1, 1, 1100.00, 'Overall workshop manager'),
(11, 'MGR-PLT', 'Plant Manager', 'Management', 5, 1, 1, 1, 1500.00, 'Plant-level management'),
(12, 'ACC-OFF', 'Accounts Officer', 'Finance', 3, 0, 0, 1, 400.00, 'Cost tracking and invoicing'),
(13, 'SAFETY-ENG', 'Safety Engineer', 'Safety', 3, 0, 0, 0, 600.00, 'Workshop safety compliance');

-- Employees (Indian Names and Details)
INSERT INTO employee (employee_id, employee_code, first_name, last_name, email, phone, aadhar_number, role_id, primary_bay_id, skill_level, hourly_rate, pf_number, esic_number, is_active) VALUES
-- Management
(1, 'EMP-0001', 'Rajesh', 'Sharma', 'rajesh.sharma@minetech.com', '+91-98765-43210', '1234-5678-9012', 10, NULL, 'Expert', 1100.00, 'MH/12345/0001', '11001234560001', 1),
(2, 'EMP-0002', 'Priya', 'Patel', 'priya.patel@minetech.com', '+91-98765-43211', '1234-5678-9013', 9, 1, 'Expert', 850.00, 'CG/12345/0002', '22001234560002', 1),
(3, 'EMP-0003', 'Vikram', 'Singh', 'vikram.singh@minetech.com', '+91-98765-43212', '1234-5678-9014', 9, 3, 'Expert', 850.00, 'OD/12345/0003', '21001234560003', 1),

-- Engineers
(4, 'EMP-0004', 'Arun', 'Kumar', 'arun.kumar@minetech.com', '+91-98765-43213', '1234-5678-9015', 4, 1, 'Senior', 650.00, 'JH/12345/0004', '20001234560004', 1),
(5, 'EMP-0005', 'Anjali', 'Desai', 'anjali.desai@minetech.com', '+91-98765-43214', '1234-5678-9016', 4, 3, 'Senior', 650.00, 'MH/12345/0005', '27001234560005', 1),
(6, 'EMP-0006', 'Sanjay', 'Reddy', 'sanjay.reddy@minetech.com', '+91-98765-43215', '1234-5678-9017', 5, NULL, 'Expert', 750.00, 'TG/12345/0006', '36001234560006', 1),
(7, 'EMP-0007', 'Meera', 'Iyengar', 'meera.iyengar@minetech.com', '+91-98765-43216', '1234-5678-9018', 4, 5, 'Senior', 650.00, 'TN/12345/0007', '33001234560007', 1),

-- QA Inspectors
(8, 'EMP-0008', 'Rahul', 'Verma', 'rahul.verma@minetech.com', '+91-98765-43217', '1234-5678-9019', 6, NULL, 'Senior', 550.00, 'UP/12345/0008', '90001234560008', 1),
(9, 'EMP-0009', 'Neha', 'Joshi', 'neha.joshi@minetech.com', '+91-98765-43218', '1234-5678-9020', 6, NULL, 'Senior', 550.00, 'MH/12345/0009', '27001234560009', 1),

-- Operations Support
(10, 'EMP-0010', 'Amit', 'Yadav', 'amit.yadav@minetech.com', '+91-98765-43219', '1234-5678-9021', 7, NULL, 'Intermediate', 350.00, 'BR/12345/0010', '10001234560010', 1),
(11, 'EMP-0011', 'Pooja', 'Gupta', 'pooja.gupta@minetech.com', '+91-98765-43220', '1234-5678-9022', 8, NULL, 'Senior', 450.00, 'DL/12345/0011', '70001234560011', 1),
(12, 'EMP-0012', 'Deepak', 'Mishra', 'deepak.mishra@minetech.com', '+91-98765-43221', '1234-5678-9023', 12, NULL, 'Intermediate', 400.00, 'MP/12345/0012', '23001234560012', 1),

-- Safety Engineer
(13, 'EMP-0013', 'Kavita', 'Nair', 'kavita.nair@minetech.com', '+91-98765-43222', '1234-5678-9024', 13, NULL, 'Senior', 600.00, 'KL/12345/0013', '32001234560013', 1),

-- Senior Technicians (Lead positions)
(14, 'EMP-0014', 'Manoj', 'Shinde', 'manoj.shinde@minetech.com', '+91-98765-43223', '1234-5678-9025', 3, 1, 'Senior', 500.00, 'MH/12345/0014', '27001234560014', 1),
(15, 'EMP-0015', 'Suresh', 'Naik', 'suresh.naik@minetech.com', '+91-98765-43224', '1234-5678-9026', 3, 2, 'Senior', 500.00, 'GA/12345/0015', '30001234560015', 1),
(16, 'EMP-0016', 'Ramesh', 'Pujari', 'ramesh.pujari@minetech.com', '+91-98765-43225', '1234-5678-9027', 3, 3, 'Senior', 500.00, 'OD/12345/0016', '21001234560016', 1),
(17, 'EMP-0017', 'Laxmi', 'Gowda', 'laxmi.gowda@minetech.com', '+91-98765-43226', '1234-5678-9028', 3, 4, 'Senior', 500.00, 'KA/12345/0017', '29001234560017', 1),

-- Senior Technicians (Regular)
(18, 'EMP-0018', 'Dinesh', 'Chavan', 'dinesh.chavan@minetech.com', '+91-98765-43227', '1234-5678-9029', 2, 1, 'Senior', 400.00, 'MH/12345/0018', '27001234560018', 1),
(19, 'EMP-0019', 'Ganesh', 'Patil', 'ganesh.patil@minetech.com', '+91-98765-43228', '1234-5678-9030', 2, 1, 'Senior', 400.00, 'MH/12345/0019', '27001234560019', 1),
(20, 'EMP-0020', 'Harish', 'More', 'harish.more@minetech.com', '+91-98765-43229', '1234-5678-9031', 2, 2, 'Senior', 400.00, 'MH/12345/0020', '27001234560020', 1),
(21, 'EMP-0021', 'Isha', 'Kamble', 'isha.kamble@minetech.com', '+91-98765-43230', '1234-5678-9032', 2, 2, 'Senior', 400.00, 'MH/12345/0021', '27001234560021', 1),
(22, 'EMP-0022', 'Jayesh', 'Jadhav', 'jayesh.jadhav@minetech.com', '+91-98765-43231', '1234-5678-9033', 2, 3, 'Senior', 400.00, 'MH/12345/0022', '27001234560022', 1),
(23, 'EMP-0023', 'Kiran', 'Salvi', 'kiran.salvi@minetech.com', '+91-98765-43232', '1234-5678-9034', 2, 3, 'Senior', 400.00, 'MH/12345/0023', '27001234560023', 1),
(24, 'EMP-0024', 'Lalit', 'Bhosale', 'lalit.bhosale@minetech.com', '+91-98765-43233', '1234-5678-9035', 2, 4, 'Senior', 400.00, 'MH/12345/0024', '27001234560024', 1),
(25, 'EMP-0025', 'Mohan', 'Gaikwad', 'mohan.gaikwad@minetech.com', '+91-98765-43234', '1234-5678-9036', 2, 5, 'Senior', 400.00, 'MH/12345/0025', '27001234560025', 1),

-- Junior Technicians
(26, 'EMP-0026', 'Nitin', 'Sawant', 'nitin.sawant@minetech.com', '+91-98765-43235', '1234-5678-9037', 1, 1, 'Intermediate', 250.00, 'MH/12345/0026', '27001234560026', 1),
(27, 'EMP-0027', 'Omkar', 'Thakur', 'omkar.thakur@minetech.com', '+91-98765-43236', '1234-5678-9038', 1, 1, 'Intermediate', 250.00, 'MP/12345/0027', '23001234560027', 1),
(28, 'EMP-0028', 'Prakash', 'Rathod', 'prakash.rathod@minetech.com', '+91-98765-43237', '1234-5678-9039', 1, 2, 'Junior', 250.00, 'GJ/12345/0028', '24001234560028', 1),
(29, 'EMP-0029', 'Qasim', 'Shaikh', 'qasim.shaikh@minetech.com', '+91-98765-43238', '1234-5678-9040', 1, 2, 'Junior', 250.00, 'MH/12345/0029', '27001234560029', 1),
(30, 'EMP-0030', 'Ravi', 'Yadav', 'ravi.yadav@minetech.com', '+91-98765-43239', '1234-5678-9041', 1, 3, 'Intermediate', 250.00, 'UP/12345/0030', '90001234560030', 1),
(31, 'EMP-0031', 'Sachin', 'Pawar', 'sachin.pawar@minetech.com', '+91-98765-43240', '1234-5678-9042', 1, 3, 'Junior', 250.00, 'MH/12345/0031', '27001234560031', 1),
(32, 'EMP-0032', 'Tanmay', 'Kulkarni', 'tanmay.kulkarni@minetech.com', '+91-98765-43241', '1234-5678-9043', 1, 4, 'Intermediate', 250.00, 'KA/12345/0032', '29001234560032', 1),
(33, 'EMP-0033', 'Uday', 'Deshpande', 'uday.deshpande@minetech.com', '+91-98765-43242', '1234-5678-9044', 1, 4, 'Junior', 250.00, 'MH/12345/0033', '27001234560033', 1),
(34, 'EMP-0034', 'Vishal', 'Rane', 'vishal.rane@minetech.com', '+91-98765-43243', '1234-5678-9045', 1, 5, 'Intermediate', 250.00, 'MH/12345/0034', '27001234560034', 1),
(35, 'EMP-0035', 'Yogesh', 'Mhatre', 'yogesh.mhatre@minetech.com', '+91-98765-43244', '1234-5678-9046', 1, 5, 'Junior', 250.00, 'MH/12345/0035', '27001234560035', 1),
(36, 'EMP-0036', 'Zubair', 'Ansari', 'zubair.ansari@minetech.com', '+91-98765-43245', '1234-5678-9047', 1, 6, 'Intermediate', 250.00, 'UP/12345/0036', '90001234560036', 1),
(37, 'EMP-0037', 'Abhishek', 'Nayak', 'abhishek.nayak@minetech.com', '+91-98765-43246', '1234-5678-9048', 1, 7, 'Senior', 250.00, 'OR/12345/0037', '21001234560037', 1),
(38, 'EMP-0038', 'Bharat', 'Behera', 'bharat.behera@minetech.com', '+91-98765-43247', '1234-5678-9049', 1, 8, 'Intermediate', 250.00, 'OR/12345/0038', '21001234560038', 1),
(39, 'EMP-0039', 'Chandu', 'Mohanty', 'chandu.mohanty@minetech.com', '+91-98765-43248', '1234-5678-9050', 1, 9, 'Intermediate', 250.00, 'OR/12345/0039', '21001234560039', 1),
(40, 'EMP-0040', 'Devendra', 'Sahoo', 'devendra.sahoo@minetech.com', '+91-98765-43249', '1234-5678-9051', 1, 10, 'Junior', 250.00, 'OR/12345/0040', '21001234560040', 1);

-- Customers (Major Indian Mining Companies)
INSERT INTO customer (customer_id, customer_code, customer_name, customer_type, contact_person, contact_email, contact_phone, address, city, state, gst_number, pan_number, payment_terms, credit_limit, is_active) VALUES
(1, 'CUST-INT-001', 'Internal Fleet Operations', 'Internal', 'Fleet Manager', 'fleet@minetech.com', '+91-98765-00001', 'Korba Mining Area', 'Korba', 'Chhattisgarh', '22AAAAA0000A1Z5', 'AAAAA1234A', 'Internal', 5000000.00, 1),
(2, 'CUST-EXT-001', 'Coal India Limited', 'External', 'Mr. R.K. Singh', 'rk.singh@coalindia.in', '+91-98765-10001', 'Coal Bhavan, Kolkata', 'Kolkata', 'West Bengal', '19AAAAA0000B1Z5', 'BBBBB1234B', 'NET 45', 10000000.00, 1),
(3, 'CUST-EXT-002', 'NMDC Limited', 'External', 'Ms. Priya Reddy', 'priya.reddy@nmdc.co.in', '+91-98765-10002', 'Khanij Bhavan, Hyderabad', 'Hyderabad', 'Telangana', '36AAAAA0000C1Z5', 'CCCCC1234C', 'NET 30', 7500000.00, 1),
(4, 'CUST-EXT-003', 'Hindustan Zinc Limited', 'External', 'Mr. Amit Jain', 'amit.jain@hzlindia.com', '+91-98765-10003', 'Yashad Bhavan, Udaipur', 'Udaipur', 'Rajasthan', '08AAAAA0000D1Z5', 'DDDDD1234D', 'NET 60', 6000000.00, 1),
(5, 'CUST-EXT-004', 'SAIL - Bokaro Steel Plant', 'External', 'Mr. Sanjay Kumar', 'sanjay.kumar@sail.co.in', '+91-98765-10004', 'Bokaro Steel City', 'Bokaro', 'Jharkhand', '20AAAAA0000E1Z5', 'EEEEE1234E', 'NET 30', 8000000.00, 1),
(6, 'CUST-EXT-005', 'JSW Steel Limited', 'External', 'Ms. Neha Sharma', 'neha.sharma@jsw.in', '+91-98765-10005', 'JSW Centre, Mumbai', 'Mumbai', 'Maharashtra', '27AAAAA0000F1Z5', 'FFFFF1234F', 'NET 45', 12000000.00, 1),
(7, 'CUST-CNT-001', 'Contract Mining Services Ltd', 'Contract', 'Mr. Rajiv Mehta', 'rajiv.mehta@cmsl.com', '+91-98765-10006', 'Gurgaon Sector 44', 'Gurgaon', 'Haryana', '06AAAAA0000G1Z5', 'GGGGG1234G', 'NET 30', 3000000.00, 1);

-- Vendors (Indian Vendors and Distributors)
INSERT INTO vendor (vendor_id, vendor_code, vendor_name, vendor_type, specialization, contact_person, contact_email, contact_phone, address, city, state, gst_number, pan_number, lead_time_days, quality_rating, is_preferred, is_active) VALUES
(1, 'VEN-SUP-001', 'Tata Cummins Ltd', 'Parts Supplier', 'Cummins Engine Parts, Filters', 'Mr. Rajesh Nair', 'rajesh.nair@tata.com', '+91-98765-20001', 'Cummins India Office, Pune', 'Pune', 'Maharashtra', '27BBBBB0000H1Z5', 'HHHHH1234H', 7, 4.7, 1, 1),
(2, 'VEN-SUP-002', 'L&T Komatsu', 'Parts Supplier', 'Komatsu Genuine Parts', 'Ms. Priya Deshmukh', 'priya.deshmukh@ltkomatsu.com', '+91-98765-20002', 'Komatsu Division, Chennai', 'Chennai', 'Tamil Nadu', '33BBBBB0000I1Z5', 'IIIII1234I', 10, 4.5, 1, 1),
(3, 'VEN-SUP-003', 'BEML Spares Division', 'Parts Supplier', 'BEML Equipment Parts', 'Mr. Vikram Singh', 'vikram.singh@beml.co.in', '+91-98765-20003', 'BEML Nagar, Bangalore', 'Bangalore', 'Karnataka', '29BBBBB0000J1Z5', 'JJJJJ1234J', 14, 4.3, 1, 1),
(4, 'VEN-MCH-001', 'Precision Machine Works', 'Machining', 'Shaft Repair, Cylinder Boring', 'Mr. Mahesh Patel', 'mahesh@precisionmach.com', '+91-98765-20004', 'MIDC, Chinchwad', 'Pune', 'Maharashtra', '27CCCCC0000K1Z5', 'KKKKK1234K', 10, 4.8, 1, 1),
(5, 'VEN-RBD-001', 'Hydraulic Rebuild Specialists', 'Rebuild', 'Hydraulic Pumps, Cylinders', 'Mr. Sunil Kumar', 'sunil.kumar@hrsindia.com', '+91-98765-20005', 'Industrial Estate, Faridabad', 'Faridabad', 'Haryana', '06CCCCC0000L1Z5', 'LLLLL1234L', 21, 4.6, 1, 1),
(6, 'VEN-CAL-001', 'Standard Calibration Services', 'Calibration', 'Instrument Calibration, NABL Certified', 'Mr. Anand Rao', 'anand.rao@scalibration.com', '+91-98765-20006', 'Peenya Industrial Area', 'Bangalore', 'Karnataka', '29CCCCC0000M1Z5', 'MMMMM1234M', 5, 5.0, 1, 1),
(7, 'VEN-SUP-004', 'Auto Parts Distributors', 'Parts Supplier', 'Aftermarket Parts, Filters', 'Mr. Ramesh Gupta', 'ramesh@autopartsdist.com', '+91-98765-20007', 'Kirti Nagar, Delhi', 'Delhi', 'Delhi', '07DDDDD0000N1Z5', 'NNNNN1234N', 3, 3.9, 0, 1),
(8, 'VEN-COT-001', 'Industrial Coating Systems', 'Coating', 'Thermal Spray, Hard Chrome', 'Mr. Deepak Sharma', 'deepak@indcoating.com', '+91-98765-20008', 'Ambattur Industrial Estate', 'Chennai', 'Tamil Nadu', '33DDDDD0000O1Z5', 'OOOOO1234O', 14, 4.2, 0, 1),
(9, 'VEN-TYRE-001', 'MRF Tyre Works', 'Parts Supplier', 'OTR Tyres, Tyre Repair', 'Mr. Suresh Nair', 'suresh.nair@mrf.com', '+91-98765-20009', 'MRF Factory, Chennai', 'Chennai', 'Tamil Nadu', '33EEEEE0000P1Z5', 'PPPPP1234P', 7, 4.4, 1, 1);

-- ============================================================================
-- SECTION 2: ASSET HIERARCHY DATA - INDIAN CONTEXT
-- ============================================================================

-- Machine Categories
INSERT INTO machine_category (category_id, category_code, category_name, category_type, typical_lifespan_hours, is_active) VALUES
(1, 'CAT-DUMP', 'Dump Trucks', 'Hauling', 50000, 1),
(2, 'CAT-EXCV', 'Excavators', 'Excavation', 45000, 1),
(3, 'CAT-LOAD', 'Wheel Loaders', 'Loading', 40000, 1),
(4, 'CAT-GRAD', 'Motor Graders', 'Support', 35000, 1),
(5, 'CAT-DRIL', 'Drill Rigs', 'Drilling', 30000, 1),
(6, 'CAT-DZER', 'Dozers', 'Support', 40000, 1),
(7, 'CAT-CRAN', 'Cranes', 'Lifting', 30000, 1);

-- Machine Models (Common in Indian Mining)
INSERT INTO machine_model (model_id, category_id, manufacturer, model_code, model_name, model_year, engine_type, power_rating_kw, weight_kg, payload_capacity_tonnes, estimated_mtbf_hours, estimated_mttr_hours, replacement_value) VALUES
-- Dump Trucks (Common in Indian mines)
(1, 1, 'BEML', 'BH100', 'BEML BH100 100T Dump Truck', 2018, 'Cummins QSK45', 895, 85000, 100, 2200, 72, 25000000),
(2, 1, 'Caterpillar', '777D', 'CAT 777D Off-Highway Truck', 2019, 'CAT C32 ACERT', 746, 100000, 90, 2500, 72, 30000000),
(3, 1, 'Komatsu', 'HD785-7', 'Komatsu HD785-7', 2020, 'Komatsu SAA12V140', 1119, 127500, 91, 2600, 84, 28000000),
(4, 1, 'Tata Hitachi', 'THD101', 'Tata Hitachi 101T Dump Truck', 2021, 'Cummins QSK38', 895, 90000, 101, 2400, 72, 22000000),

-- Excavators
(5, 2, 'L&T Komatsu', 'PC1250-8', 'Komatsu PC1250-8', 2019, 'Komatsu SAA6D140E', 522, 125000, 8, 2800, 96, 35000000),
(6, 2, 'Tata Hitachi', 'EX1200', 'Tata Hitachi EX1200', 2020, 'Cummins QSK45', 597, 115000, 10, 2700, 84, 32000000),
(7, 2, 'JCB', 'JS460', 'JCB JS460 LC', 2021, 'JCB Dieselmax', 287, 46000, 2.5, 2500, 60, 15000000),

-- Wheel Loaders
(8, 3, 'L&T Komatsu', 'WA600-8', 'Komatsu WA600-8 Wheel Loader', 2019, 'Komatsu SAA6D140E', 395, 58000, 10.5, 2000, 48, 18000000),
(9, 3, 'Caterpillar', '994K', 'CAT 994K Wheel Loader', 2020, 'CAT C32', 746, 208000, 19, 2200, 60, 35000000),
(10, 3, 'Tata Hitachi', 'TL340', 'Tata Hitachi TL340', 2021, 'Cummins QSB6.7', 164, 18000, 5, 1800, 36, 5000000),

-- Dozers
(11, 6, 'Caterpillar', 'D11T', 'CAT D11T Dozer', 2020, 'CAT C32', 634, 104000, 0, 2300, 84, 25000000),
(12, 6, 'Komatsu', 'D475A-5', 'Komatsu D475A-5 Dozer', 2019, 'Komatsu SAA12V140', 634, 108000, 0, 2200, 96, 24000000),
(13, 6, 'BEML', 'BD80', 'BEML BD80 Dozer', 2020, 'Cummins QSK19', 597, 80000, 0, 2100, 72, 18000000),

-- Motor Graders
(14, 4, 'Caterpillar', '140M', 'CAT 140M Motor Grader', 2019, 'CAT C7.1', 186, 18500, 0, 1800, 36, 8000000),
(15, 4, 'Komatsu', 'GD825A-2', 'Komatsu GD825A-2', 2020, 'Komatsu SAA6D125E', 179, 21000, 0, 1900, 42, 7500000);

-- Assets (Sample fleet - Indian Registration Numbers)
INSERT INTO asset (asset_id, model_id, asset_code, serial_number, asset_name, registration_number, chassis_number, engine_number, customer_id, commissioning_date, current_operating_hours, location, mine_site, status, criticality_rating, purchase_cost, insurance_policy_number, insurance_valid_upto) VALUES
-- BEML BH100 Trucks (Internal Fleet)
(1, 1, 'DUMP-BH100-01', 'BEMLBH100-00123', 'Dump Truck BH100-01', 'CG-04-MH-1234', 'BH100-CH-00123', 'CUMMINS-EN-00123', 1, '2018-03-15', 22458, 'Korba Coal Mine', 'Korba Mine Site 1', 'Active', 'A', 25000000, 'INS-2024-001', '2025-03-14'),
(2, 1, 'DUMP-BH100-02', 'BEMLBH100-00124', 'Dump Truck BH100-02', 'CG-04-MH-1235', 'BH100-CH-00124', 'CUMMINS-EN-00124', 1, '2018-04-20', 21890, 'Korba Coal Mine', 'Korba Mine Site 1', 'Active', 'A', 25000000, 'INS-2024-002', '2025-04-19'),
(3, 1, 'DUMP-BH100-03', 'BEMLBH100-00125', 'Dump Truck BH100-03', 'CG-04-MH-1236', 'BH100-CH-00125', 'CUMMINS-EN-00125', 1, '2018-05-10', 23200, 'Korba Coal Mine', 'Korba Mine Site 1', 'Under Repair', 'A', 25000000, 'INS-2024-003', '2025-05-09'),
(4, 1, 'DUMP-BH100-04', 'BEMLBH100-00126', 'Dump Truck BH100-04', 'CG-04-MH-1237', 'BH100-CH-00126', 'CUMMINS-EN-00126', 1, '2018-06-05', 21500, 'Korba Coal Mine', 'Korba Mine Site 2', 'Active', 'A', 25000000, 'INS-2024-004', '2025-06-04'),

-- Tata Hitachi Dump Trucks (NMDC Customer)
(5, 4, 'DUMP-THD101-01', 'THD101-5001', 'Dump Truck THD101-01', 'TS-09-MH-1001', 'THD101-CH-5001', 'CUMMINS-EN-5001', 3, '2021-01-20', 8234, 'Bailadila Iron Mine', 'Bailadila Mine 14', 'Active', 'A', 22000000, 'INS-2024-101', '2025-01-19'),
(6, 4, 'DUMP-THD101-02', 'THD101-5002', 'Dump Truck THD101-02', 'TS-09-MH-1002', 'THD101-CH-5002', 'CUMMINS-EN-5002', 3, '2021-02-15', 7890, 'Bailadila Iron Mine', 'Bailadila Mine 14', 'Active', 'A', 22000000, 'INS-2024-102', '2025-02-14'),
(7, 4, 'DUMP-THD101-03', 'THD101-5003', 'Dump Truck THD101-03', 'TS-09-MH-1003', 'THD101-CH-5003', 'CUMMINS-EN-5003', 3, '2021-03-10', 8567, 'Bailadila Iron Mine', 'Bailadila Mine 14', 'Under Repair', 'A', 22000000, 'INS-2024-103', '2025-03-09'),

-- Komatsu Excavators (Coal India)
(8, 5, 'EXCV-PC1250-01', 'PC1250-8-1001', 'Excavator PC1250-01', 'WB-02-MH-2001', 'PC1250-CH-1001', 'KOMATSU-EN-1001', 2, '2019-06-20', 18012, 'Raniganj Coal Mine', 'Raniganj Sector 5', 'Active', 'A', 35000000, 'INS-2024-201', '2025-06-19'),
(9, 5, 'EXCV-PC1250-02', 'PC1250-8-1002', 'Excavator PC1250-02', 'WB-02-MH-2002', 'PC1250-CH-1002', 'KOMATSU-EN-1002', 2, '2019-07-15', 17345, 'Raniganj Coal Mine', 'Raniganj Sector 5', 'Active', 'A', 35000000, 'INS-2024-202', '2025-07-14'),
(10, 5, 'EXCV-PC1250-03', 'PC1250-8-1003', 'Excavator PC1250-03', 'WB-02-MH-2003', 'PC1250-CH-1003', 'KOMATSU-EN-1003', 2, '2019-08-10', 16890, 'Raniganj Coal Mine', 'Raniganj Sector 6', 'Under Repair', 'A', 35000000, 'INS-2024-203', '2025-08-09'),

-- Tata Hitachi Excavators (HZL)
(11, 6, 'EXCV-EX1200-01', 'EX1200-2001', 'Excavator EX1200-01', 'RJ-08-MH-3001', 'EX1200-CH-2001', 'CUMMINS-EN-2001', 4, '2020-01-15', 12345, 'Rampura Agucha Mine', 'Rampura Agucha', 'Active', 'A', 32000000, 'INS-2024-301', '2025-01-14'),
(12, 6, 'EXCV-EX1200-02', 'EX1200-2002', 'Excavator EX1200-02', 'RJ-08-MH-3002', 'EX1200-CH-2002', 'CUMMINS-EN-2002', 4, '2020-03-20', 11890, 'Rampura Agucha Mine', 'Rampura Agucha', 'Under Repair', 'A', 32000000, 'INS-2024-302', '2025-03-19'),

-- Wheel Loaders (SAIL)
(13, 8, 'LOAD-WA600-01', 'WA600-8-3001', 'Loader WA600-01', 'JH-20-MH-4001', 'WA600-CH-3001', 'KOMATSU-EN-3001', 5, '2019-04-15', 15567, 'Bokaro Steel Plant', 'Bokaro Raw Material Yard', 'Active', 'A', 18000000, 'INS-2024-401', '2025-04-14'),
(14, 8, 'LOAD-WA600-02', 'WA600-8-3002', 'Loader WA600-02', 'JH-20-MH-4002', 'WA600-CH-3002', 'KOMATSU-EN-3002', 5, '2019-05-20', 14890, 'Bokaro Steel Plant', 'Bokaro Raw Material Yard', 'Active', 'A', 18000000, 'INS-2024-402', '2025-05-19'),

-- Dozers (JSW Steel)
(15, 11, 'DZER-D11T-01', 'CATD11T-5001', 'Dozer D11T-01', 'MH-27-MH-5001', 'D11T-CH-5001', 'CAT-EN-5001', 6, '2020-05-15', 9234, 'Vijayanagar Works', 'JSW Vijayanagar', 'Active', 'B', 25000000, 'INS-2024-501', '2025-05-14'),
(16, 11, 'DZER-D11T-02', 'CATD11T-5002', 'Dozer D11T-02', 'MH-27-MH-5002', 'D11T-CH-5002', 'CAT-EN-5002', 6, '2020-06-20', 8890, 'Vijayanagar Works', 'JSW Vijayanagar', 'Active', 'B', 25000000, 'INS-2024-502', '2025-06-19'),

-- Motor Graders (Contract Mining)
(17, 14, 'GRAD-140M-01', 'CAT140M-6001', 'Grader 140M-01', 'HR-06-MH-6001', '140M-CH-6001', 'CAT-EN-6001', 7, '2019-08-10', 11876, 'Various Sites', 'Mobile Equipment', 'Active', 'C', 8000000, 'INS-2024-601', '2025-08-09'),
(18, 14, 'GRAD-140M-02', 'CAT140M-6002', 'Grader 140M-02', 'HR-06-MH-6002', '140M-CH-6002', 'CAT-EN-6002', 7, '2019-09-15', 11345, 'Various Sites', 'Mobile Equipment', 'Active', 'C', 8000000, 'INS-2024-602', '2025-09-14');

-- Assemblies (Major systems for BEML BH100)
INSERT INTO assembly (assembly_id, model_id, assembly_code, assembly_name, assembly_category, typical_lifespan_hours, rebuild_interval_hours, average_rebuild_cost) VALUES
-- Powertrain
(1, 1, 'ASM-ENG-001', 'Engine Assembly - Cummins QSK45', 'Powertrain', 20000, 10000, 2500000),
(2, 1, 'ASM-TRN-001', 'Allison Transmission Assembly', 'Powertrain', 18000, 9000, 1800000),
(3, 1, 'ASM-DRV-001', 'Final Drive Assembly', 'Powertrain', 15000, 7500, 1200000),

-- Hydraulics
(4, 1, 'ASM-HYD-001', 'Hydraulic Steering System', 'Hydraulics', 16000, 8000, 850000),
(5, 1, 'ASM-BRK-001', 'Brake System - Air over Hydraulic', 'Hydraulics', 12000, 6000, 650000),

-- Electrical
(6, 1, 'ASM-ELE-001', 'Electrical System - 24V', 'Electrical', 25000, 12500, 350000),

-- Chassis
(7, 1, 'ASM-CHS-001', 'Chassis & Frame', 'Chassis', 35000, 17500, 850000),
(8, 1, 'ASM-SUS-001', 'Suspension System - Hydraulic', 'Chassis', 10000, 5000, 750000),

-- Body
(9, 1, 'ASM-BDY-001', 'Dump Body & Hoist', 'Body', 15000, 7500, 1200000);

-- Sub-Assemblies (Engine breakdown for Cummins QSK45)
INSERT INTO sub_assembly (sub_assembly_id, assembly_id, sub_assembly_code, sub_assembly_name, sub_assembly_type) VALUES
-- Engine Sub-Assemblies
(1, 1, 'SASM-FUEL-001', 'Fuel System - Common Rail', 'Fuel System'),
(2, 1, 'SASM-COOL-001', 'Cooling System - Radiator & Fan', 'Cooling System'),
(3, 1, 'SASM-AIR-001', 'Air Intake & Turbo System', 'Air System'),
(4, 1, 'SASM-EXH-001', 'Exhaust Aftertreatment System', 'Exhaust System'),
(5, 1, 'SASM-LUB-001', 'Lubrication System', 'Lubrication'),
(6, 1, 'SASM-EGR-001', 'EGR System', 'Emission Control'),

-- Transmission Sub-Assemblies
(7, 2, 'SASM-TRN-PUMP', 'Transmission Hydraulic Pump', 'Hydraulic'),
(8, 2, 'SASM-TRN-VALVE', 'Valve Body & Control Module', 'Hydraulic'),
(9, 2, 'SASM-TRN-CLUTCH', 'Clutch Packs & Planetary Gears', 'Mechanical'),

-- Hydraulic Sub-Assemblies
(10, 4, 'SASM-HYD-PUMP', 'Steering Hydraulic Pump', 'Pump'),
(11, 4, 'SASM-HYD-VALVE', 'Steering Control Valves', 'Valves'),
(12, 4, 'SASM-HYD-CYL', 'Steering Cylinders', 'Cylinders'),

-- Brake Sub-Assemblies
(13, 5, 'SASM-BRK-COMP', 'Air Compressor', 'Air System'),
(14, 5, 'SASM-BRK-CHAM', 'Brake Chambers', 'Actuation'),
(15, 5, 'SASM-BRK-DISC', 'Brake Discs & Pads', 'Friction');

-- Components (Detailed parts for Indian conditions)
INSERT INTO component (component_id, sub_assembly_id, component_code, component_name, component_type, criticality_rating, mtbf_hours, mttr_hours, unit_replacement_cost, is_repairable, common_failure_mode, failure_probability) VALUES
-- Fuel System Components
(1, 1, 'COMP-INJ-PUMP', 'High Pressure Fuel Pump', 'Pump', 'A', 8000, 12, 250000, 1, 'Wear from contaminated fuel', 0.0850),
(2, 1, 'COMP-INJ-001', 'Common Rail Injector', 'Injector', 'A', 9000, 8, 45000, 1, 'Nozzle clogging', 0.0720),
(3, 1, 'COMP-FUEL-FILTER', 'Primary Fuel Filter', 'Filter', 'B', 500, 1, 2500, 0, 'Clogging from Indian diesel', 0.8500),
(4, 1, 'COMP-FUEL-PUMP', 'Fuel Lift Pump', 'Pump', 'B', 11000, 6, 18000, 1, 'Motor failure', 0.0650),

-- Cooling System Components
(5, 2, 'COMP-RAD-001', 'Radiator Core', 'Heat Exchanger', 'A', 14000, 16, 125000, 1, 'Corrosion from hard water', 0.0450),
(6, 2, 'COMP-WAT-PUMP', 'Water Pump', 'Pump', 'A', 7500, 8, 35000, 1, 'Seal Failure', 0.0820),
(7, 2, 'COMP-THERMO', 'Thermostat 88C', 'Valve', 'B', 9000, 2, 2500, 0, 'Stuck Closed in summer', 0.0680),

-- Turbocharger Components
(8, 3, 'COMP-TURBO-001', 'Turbocharger Assembly', 'Turbo', 'A', 8500, 16, 280000, 1, 'Bearing Failure from dust', 0.0750),
(9, 3, 'COMP-TURBO-ACT', 'VGT Actuator', 'Actuator', 'B', 11000, 4, 25000, 1, 'Diaphragm Failure', 0.0580),

-- Hydraulic System Components
(10, 10, 'COMP-HYD-PUMP-M', 'Main Hydraulic Pump', 'Pump', 'A', 7000, 20, 350000, 1, 'Wear from dust contamination', 0.0920),
(11, 11, 'COMP-HYD-VALVE-C', 'Control Valve Bank', 'Valve', 'A', 9000, 12, 180000, 1, 'Seal Leak', 0.0680),
(12, 12, 'COMP-HYD-CYL-H', 'Hoist Cylinder', 'Cylinder', 'A', 8500, 10, 125000, 1, 'Rod seal failure', 0.0750),

-- Brake System Components
(13, 15, 'COMP-BRK-DISC', 'Brake Disc', 'Friction', 'A', 4500, 6, 75000, 0, 'Wear from frequent braking', 0.1200),
(14, 14, 'COMP-BRK-CAL', 'Brake Caliper', 'Hydraulic', 'A', 7500, 8, 45000, 1, 'Piston Seal failure', 0.0850),

-- Electrical Components
(15, 6, 'COMP-ALT-001', 'Alternator 24V 150A', 'Electrical', 'B', 10000, 4, 45000, 1, 'Bearing failure', 0.0620),
(16, 6, 'COMP-STARTER', 'Starter Motor', 'Electrical', 'A', 8000, 6, 35000, 1, 'Solenoid failure', 0.0750);

-- SKU/Parts (Indian prices with GST)
INSERT INTO sku (sku_id, component_id, sku_code, part_number, description, unit_of_measure, unit_cost, gst_rate, lead_time_days, min_stock_level, max_stock_level, current_stock_qty, reorder_point, hsn_code, preferred_vendor_id, is_critical, is_active) VALUES
-- Fuel Injection Parts
(1, 1, 'SKU-PL-001', '387-9427-CUMM', 'Plunger and Barrel - HP Fuel Pump', 'EA', 185000.00, 18.00, 14, 2, 4, 3, 2, '8413', 1, 1, 1),
(2, 1, 'SKU-BR-002', '387-9428-CUMM', 'Delivery Valve - HP Pump', 'EA', 42000.00, 18.00, 14, 2, 6, 4, 3, '8413', 1, 1, 1),
(3, 2, 'SKU-INJ-001', 'CRI-4500-CUMM', 'Common Rail Injector - QSK45', 'EA', 45000.00, 18.00, 7, 4, 8, 6, 5, '8413', 1, 1, 1),
(4, 3, 'SKU-FLT-001', 'FF-1000-CUMM', 'Primary Fuel Filter', 'EA', 2500.00, 18.00, 3, 12, 24, 24, 15, '8421', 1, 0, 1),

-- Cooling System Parts
(5, 6, 'SKU-WP-001', 'WP-QSK45-01', 'Water Pump - QSK45', 'EA', 35000.00, 18.00, 7, 2, 4, 3, 2, '8413', 1, 1, 1),
(6, 7, 'SKU-THRM-001', 'TS-88C-CUMM', 'Thermostat 88C', 'EA', 2500.00, 18.00, 3, 4, 8, 8, 6, '8481', 1, 0, 1),

-- Turbo Parts
(7, 8, 'SKU-TURBO-001', 'TURBO-GT45', 'Turbocharger - Garrett GT45', 'EA', 280000.00, 18.00, 21, 1, 2, 1, 1, '8414', 2, 1, 1),
(8, 8, 'SKU-TURBO-RK', 'TURBO-RK-45', 'Turbo Rebuild Kit - GT45', 'SET', 55000.00, 18.00, 14, 2, 4, 3, 2, '8414', 4, 1, 1),
(9, 9, 'SKU-BRG-009', 'BRG-TURBO-45', 'Turbo Bearing Set', 'SET', 18500.00, 18.00, 14, 2, 6, 4, 3, '8482', 2, 1, 1),

-- Hydraulic Parts
(10, 10, 'SKU-HYD-PUMP-001', 'HP-350-KAW', 'Hydraulic Pump - Kawasaki 350cc', 'EA', 350000.00, 18.00, 28, 1, 2, 1, 1, '8413', 3, 1, 1),
(11, 10, 'SKU-HYD-SEAL-001', 'SEAL-KIT-350', 'Pump Seal Kit - Kawasaki 350', 'SET', 8500.00, 18.00, 7, 4, 8, 8, 6, '8484', 1, 1, 1),
(12, 11, 'SKU-VALVE-001', 'PV-450-PARK', 'Proportional Valve - Parker', 'EA', 85000.00, 18.00, 14, 2, 4, 3, 2, '8481', 1, 1, 1),
(13, 12, 'SKU-CYL-SEAL-001', 'CYL-SEAL-150', 'Cylinder Seal Kit - 150mm', 'SET', 9500.00, 18.00, 7, 6, 12, 12, 8, '8484', 1, 1, 1),

-- Brake Parts
(14, 13, 'SKU-DISC-001', 'BD-450-KNOR', 'Brake Disc - Knorr 450mm', 'EA', 75000.00, 18.00, 14, 4, 8, 8, 6, '8708', 1, 1, 1),
(15, 14, 'SKU-CAL-001', 'CAL-450-KN', 'Brake Caliper Assembly', 'EA', 45000.00, 18.00, 14, 2, 4, 4, 3, '8708', 1, 1, 1),

-- Filters and Consumables
(16, NULL, 'SKU-OIL-FLT-001', 'OF-1000-CUMM', 'Engine Oil Filter', 'EA', 1800.00, 18.00, 3, 24, 48, 48, 30, '8421', 1, 0, 1),
(17, NULL, 'SKU-AIR-FLT-001', 'AF-4500-DON', 'Air Filter Primary', 'EA', 8500.00, 18.00, 3, 12, 24, 24, 15, '8421', 1, 0, 1),
(18, NULL, 'SKU-HYD-FLT-001', 'HF-2500-PALL', 'Hydraulic Return Filter', 'EA', 3500.00, 18.00, 3, 18, 36, 36, 24, '8421', 1, 0, 1),
(19, NULL, 'SKU-ENG-OIL-001', 'EO-15W40-200', 'Engine Oil 15W40 (200L Drum)', 'DRUM', 48000.00, 18.00, 7, 4, 8, 8, 5, '2710', 1, 0, 1),

-- Tyres (Critical for Indian mines)
(20, NULL, 'SKU-TYRE-001', 'TYRE-36.00R51', 'OTR Tyre 36.00R51 (100T Truck)', 'EA', 1250000.00, 18.00, 30, 2, 4, 3, 2, '4011', 9, 1, 1),
(21, NULL, 'SKU-TYRE-002', 'TYRE-26.5R25', 'Loader Tyre 26.5R25', 'EA', 350000.00, 18.00, 21, 4, 8, 6, 5, '4011', 9, 1, 1);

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
-- SECTION 4: DATE DIMENSION (Indian Calendar 2023-2025)
-- ============================================================================

-- Generate date dimension for 2023-2025 with Indian holidays
-- Note: This is a simplified version. In production, use proper date generation.
INSERT INTO dim_date (date_key, full_date, year, quarter, quarter_name, month_number, month_name, month_abbr, week_number, day_of_month, day_of_week, day_name, day_abbr, is_weekend, is_holiday, holiday_name, fiscal_year, fiscal_quarter, fiscal_month, is_working_day) 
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
    0 as is_holiday,
    NULL as holiday_name,
    CASE WHEN MONTH(d) <= 3 THEN YEAR(d)-1 ELSE YEAR(d) END as fiscal_year,
    CASE WHEN MONTH(d) IN (4,5,6) THEN 1
         WHEN MONTH(d) IN (7,8,9) THEN 2
         WHEN MONTH(d) IN (10,11,12) THEN 3
         ELSE 4 END as fiscal_quarter,
    CASE WHEN MONTH(d) <= 3 THEN MONTH(d)+9 ELSE MONTH(d)-3 END as fiscal_month,
    1 as is_working_day
FROM (
    SELECT DATEADD(DAY, number, '2023-01-01') as d
    FROM master..spt_values
    WHERE type = 'P' AND number < 1096 -- 3 years
) dates;

-- Update is_working_day (exclude weekends initially)
UPDATE dim_date SET is_working_day = 0 WHERE is_weekend = 1;

-- Add major Indian holidays (example for 2023-2025)
-- Republic Day
UPDATE dim_date SET is_holiday = 1, holiday_name = 'Republic Day', is_working_day = 0 
WHERE (month_number = 1 AND day_of_month = 26 AND year IN (2023,2024,2025));

-- Independence Day
UPDATE dim_date SET is_holiday = 1, holiday_name = 'Independence Day', is_working_day = 0 
WHERE (month_number = 8 AND day_of_month = 15 AND year IN (2023,2024,2025));

-- Gandhi Jayanti
UPDATE dim_date SET is_holiday = 1, holiday_name = 'Gandhi Jayanti', is_working_day = 0 
WHERE (month_number = 10 AND day_of_month = 2 AND year IN (2023,2024,2025));

-- Diwali (example dates - actual dates vary)
UPDATE dim_date SET is_holiday = 1, holiday_name = 'Diwali', is_working_day = 0 
WHERE (full_date IN ('2023-11-12', '2024-11-01', '2025-10-21'));

-- Holi (example dates)
UPDATE dim_date SET is_holiday = 1, holiday_name = 'Holi', is_working_day = 0 
WHERE (full_date IN ('2023-03-08', '2024-03-25', '2025-03-14'));

-- Eid (example dates)
UPDATE dim_date SET is_holiday = 1, holiday_name = 'Eid al-Fitr', is_working_day = 0 
WHERE (full_date IN ('2023-04-22', '2024-04-11', '2025-03-31'));

-- Christmas
UPDATE dim_date SET is_holiday = 1, holiday_name = 'Christmas', is_working_day = 0 
WHERE (month_number = 12 AND day_of_month = 25 AND year IN (2023,2024,2025));

-- ============================================================================
-- SECTION 5: TRANSACTION DATA (Jobs, State Logs, Costs)
-- ============================================================================

-- Sample Jobs (30 jobs across different states and time periods)
INSERT INTO job (job_id, job_number, sap_order_number, asset_id, customer_id, bay_id, job_type, priority, current_state_id, received_date, promised_date, job_status, initial_failure_description, created_by) VALUES
-- Completed jobs (for historical analysis)
(10001, 'JOB-2024-0001', 'SAP-PM-240001', 1, 1, 1, 'Breakdown', 'High', 14, '2024-11-15 08:30:00', '2024-11-25 17:00:00', 'Completed', 'Engine overheating, loss of power', 4),
(10002, 'JOB-2024-0002', 'SAP-PM-240002', 8, 2, 3, 'PM', 'Normal', 14, '2024-11-20 09:00:00', '2024-12-05 17:00:00', 'Completed', 'Scheduled 6000-hour service', 5),
(10003, 'JOB-2024-0003', 'SAP-PM-240003', 11, 4, 2, 'Overhaul', 'High', 14, '2024-12-01 07:00:00', '2024-12-20 17:00:00', 'Completed', 'Turbocharger failure, black smoke', 4),

-- Jobs in various states of progress (Current WIP)
(10010, 'JOB-2025-0010', 'SAP-PM-250010', 3, 1, 1, 'Breakdown', 'Emergency', 10, '2025-01-10 10:30:00', '2025-01-17 17:00:00', 'Active', 'Fuel injection pump failure', 4),
(10011, 'JOB-2025-0011', 'SAP-PM-250011', 7, 3, 3, 'Breakdown', 'High', 7, '2025-01-12 14:00:00', '2025-01-22 17:00:00', 'Active', 'Hydraulic pump seal leak', 5),
(10012, 'JOB-2025-0012', 'SAP-PM-250012', 12, 4, 2, 'Breakdown', 'High', 13, '2025-01-15 08:00:00', '2025-01-28 17:00:00', 'Active', 'Failed QA test - turbo boost pressure low', 4),
(10013, 'JOB-2025-0013', 'SAP-PM-250013', 5, 3, 1, 'PM', 'Normal', 9, '2025-01-18 09:00:00', '2025-01-30 17:00:00', 'Active', 'Scheduled 3000-hour service', 4),
(10014, 'JOB-2025-0014', 'SAP-PM-250014', 13, 5, 3, 'Breakdown', 'High', 11, '2025-01-20 11:00:00', '2025-02-01 17:00:00', 'Active', 'Hydraulic cylinder seal failure', 5),
(10015, 'JOB-2025-0015', 'SAP-PM-250015', 1, 1, 1, 'Inspection', 'Normal', 12, '2025-01-22 07:30:00', '2025-01-25 17:00:00', 'Active', 'Pre-purchase inspection for customer', 8),
(10016, 'JOB-2025-0016', 'SAP-PM-250016', 15, 6, 9, 'Rebuild', 'Normal', 10, '2025-01-25 08:00:00', '2025-02-10 17:00:00', 'Active', 'Transmission rebuild', 7),

-- Recent intakes (in early stages)
(10020, 'JOB-2025-0020', 'SAP-PM-250020', 10, 2, NULL, 'Breakdown', 'High', 5, '2025-01-28 09:00:00', '2025-02-08 17:00:00', 'Active', 'Brake system failure warning', 4),
(10021, 'JOB-2025-0021', 'SAP-PM-250021', 16, 6, NULL, 'PM', 'Normal', 6, '2025-01-28 13:00:00', '2025-02-15 17:00:00', 'Active', 'Scheduled 12000-hour service', 6),
(10022, 'JOB-2025-0022', 'SAP-PM-250022', 18, 7, NULL, 'Breakdown', 'Emergency', 4, '2025-01-29 15:30:00', '2025-02-03 17:00:00', 'Active', 'Complete hydraulic failure, machine down', 4),
(10023, 'JOB-2025-0023', 'SAP-PM-250023', 2, 1, NULL, 'Inspection', 'Low', 3, '2025-01-30 08:00:00', '2025-02-05 17:00:00', 'Active', 'Routine safety inspection', 8),

-- Jobs with long wait times (bottlenecks)
(10030, 'JOB-2025-0030', 'SAP-PM-250030', 6, 3, NULL, 'Breakdown', 'High', 7, '2025-01-05 10:00:00', '2025-01-20 17:00:00', 'Active', 'Injector pump requires special parts', 4),
(10031, 'JOB-2025-0031', 'SAP-PM-250031', 9, 2, NULL, 'Overhaul', 'Normal', 7, '2024-12-20 09:00:00', '2025-02-01 17:00:00', 'Active', 'Major engine overhaul - long lead parts', 4);

-- ============================================================================
-- Job State Logs (Transition history for jobs)
-- ============================================================================

-- Job 10001 (Completed - Full lifecycle)
INSERT INTO job_state_log (log_id, job_id, from_state_id, to_state_id, state_date_key, employee_id, bay_id, change_timestamp, state_hours, labor_hours_logged, standard_hours, is_sla_breach) VALUES
-- NOTIFIED -> GATE_ENTRY
(100001, 10001, NULL, 1, 20241115, 10, NULL, '2024-11-15 08:30:00', 0, 0, 0, 0),
(100002, 10001, 1, 2, 20241115, 26, NULL, '2024-11-15 10:00:00', 1.5, 0.5, 2, 0),

-- GATE_ENTRY -> TRIAGE
(100003, 10001, 2, 3, 20241115, 14, 1, '2024-11-15 11:30:00', 1.5, 1.0, 2, 0),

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
(100009, 10001, 8, 9, 20241120, 14, 1, '2024-11-20 13:00:00', 2.0, 0.5, 4, 0),

-- DISASSEMBLY -> REPAIR
(100010, 10001, 9, 10, 20241121, 18, 1, '2024-11-21 09:00:00', 20.0, 14.0, 16, 1),

-- REPAIR -> ASSEMBLY
(100011, 10001, 10, 11, 20241123, 18, 1, '2024-11-23 11:00:00', 50.0, 38.0, 48, 1),

-- ASSEMBLY -> QA_TEST
(100012, 10001, 11, 12, 20241124, 19, 1, '2024-11-24 16:00:00', 29.0, 18.0, 24, 1),

-- QA_TEST -> DISPATCH
(100013, 10001, 12, 14, 20241125, 8, 1, '2024-11-25 10:00:00', 18.0, 6.0, 12, 1);

-- Job 10012 (In Rework - showing QA failure)
INSERT INTO job_state_log (log_id, job_id, from_state_id, to_state_id, state_date_key, employee_id, bay_id, change_timestamp, state_hours, labor_hours_logged, standard_hours, is_sla_breach, rework_reason) VALUES
(100100, 10012, NULL, 1, 20250115, 10, NULL, '2025-01-15 08:00:00', 0, 0, 0, 0, NULL),
(100101, 10012, 1, 2, 20250115, 27, NULL, '2025-01-15 09:30:00', 1.5, 0.5, 2, 0, NULL),
(100102, 10012, 2, 3, 20250115, 15, 2, '2025-01-15 11:00:00', 1.5, 1.0, 2, 0, NULL),
(100103, 10012, 3, 4, 20250115, 4, 2, '2025-01-15 17:00:00', 6.0, 4.5, 8, 0, NULL),
(100104, 10012, 4, 5, 20250116, 4, 2, '2025-01-16 11:00:00', 18.0, 10.0, 12, 1, NULL),
(100105, 10012, 5, 6, 20250116, 4, 2, '2025-01-16 16:00:00', 5.0, 2.0, 12, 0, NULL),
(100106, 10012, 6, 7, 20250117, 11, NULL, '2025-01-17 10:00:00', 18.0, 1.0, 24, 0, NULL),
(100107, 10012, 7, 8, 20250119, 2, 2, '2025-01-19 09:00:00', 47.0, 0.5, 72, 0, NULL),
(100108, 10012, 8, 9, 20250119, 15, 2, '2025-01-19 11:00:00', 2.0, 0.5, 4, 0, NULL),
(100109, 10012, 9, 10, 20250120, 20, 2, '2025-01-20 08:00:00', 21.0, 16.0, 16, 1, NULL),
(100110, 10012, 10, 11, 20250122, 20, 2, '2025-01-22 14:00:00', 54.0, 42.0, 48, 1, NULL),
(100111, 10012, 11, 12, 20250124, 21, 2, '2025-01-24 10:00:00', 44.0, 20.0, 24, 1, NULL),
(100112, 10012, 12, 13, 20250125, 8, 2, '2025-01-25 14:00:00', 28.0, 8.0, 12, 1, 'Turbo boost pressure still below spec'),
(100113, 10012, 13, 10, 20250126, 4, 2, '2025-01-26 09:00:00', 19.0, 4.0, 24, 0, NULL);

-- ============================================================================
-- Inspection Records
-- ============================================================================

INSERT INTO inspection (inspection_id, job_id, inspection_type, inspection_date, inspector_id, assembly_id, inspection_findings, severity, recommendation) VALUES
(20001, 10001, 'Initial', '2024-11-15', 14, 1, 'Coolant in oil, oil in coolant. Suspected head gasket failure. Engine overheating consistently.', 'Major', 'Repair'),
(20002, 10001, 'Detailed', '2024-11-16', 4, 1, 'Confirmed head gasket failure. Cylinder head warpage 0.15mm (spec: 0.05mm max). Requires machining.', 'Major', 'Repair'),
(20003, 10001, 'Final', '2024-11-25', 8, 1, 'All systems tested OK. Compression test: all cylinders 380-395 PSI. Coolant pressure test: No leaks.', 'Minor', 'No Action'),

(20010, 10012, 'Initial', '2025-01-15', 15, 3, 'Turbocharger producing black smoke under load. Boost pressure low.', 'Major', 'Replace'),
(20011, 10012, 'Detailed', '2025-01-16', 4, 3, 'Turbo bearing play excessive. Compressor wheel damaged. Requires replacement.', 'Major', 'Replace'),
(20012, 10012, 'QA', '2025-01-25', 8, 3, 'After turbo replacement, boost pressure still 15 PSI below spec. Suspected wastegate actuator.', 'Moderate', 'Repair');

-- Inspection Failure Mapping
INSERT INTO inspection_failure_map (map_id, inspection_id, component_id, failure_mode, severity, quantity_affected, estimated_repair_cost, estimated_repair_hours) VALUES
(30001, 20002, 5, 'Warpage', 'Major', 1, 150000, 24),
(30002, 20002, 6, 'Seal Failure', 'Major', 1, 35000, 4),
(30010, 20011, 8, 'Bearing Failure', 'Major', 1, 280000, 16),
(30011, 20012, 9, 'Diaphragm Failure', 'Moderate', 1, 25000, 4);

-- ============================================================================
-- Estimates with GST
-- ============================================================================

INSERT INTO estimate (estimate_id, job_id, estimate_number, estimate_type, estimate_date, prepared_by, labor_hours, labor_rate, labor_cost, parts_cost, vendor_cost, overhead_cost, gst_amount, total_cost, contingency_pct, contingency_amount, grand_total, estimated_completion_days, is_approved, approved_by, approved_date) VALUES
(40001, 10001, 'EST-2024-0001', 'Final', '2024-11-16', 4, 62, 650, 40300, 155000, 80000, 12000, 52686, 339986, 10, 33998.6, 373984.6, 10, 1, 2, '2024-11-17'),
(40010, 10012, 'EST-2025-0010', 'Final', '2025-01-16', 4, 48, 650, 31200, 286500, 0, 9500, 58923, 386123, 10, 38612.3, 424735.3, 14, 1, 2, '2025-01-16');

-- Estimate Lines with GST
INSERT INTO estimate_line (line_id, estimate_id, line_number, line_type, sku_id, description, quantity, unit_cost, gst_rate, gst_amount, total_cost, vendor_id, lead_time_days) VALUES
-- Job 10001 Estimate
(50001, 40001, 1, 'Labor', NULL, 'Engine disassembly and inspection', 1, 14400, 18, 2592, 16992, NULL, 0),
(50002, 40001, 2, 'Labor', NULL, 'Cylinder head removal and machining', 1, 14400, 18, 2592, 16992, NULL, 0),
(50003, 40001, 3, 'Labor', NULL, 'Reassembly and testing', 1, 8400, 18, 1512, 9912, NULL, 0),
(50004, 40001, 4, 'Part', 6, 'Thermostat 88C', 1, 2500, 18, 450, 2950, 1, 3),
(50005, 40001, 5, 'Part', 5, 'Water Pump - QSK45', 1, 35000, 18, 6300, 41300, 1, 7),
(50006, 40001, 6, 'Part', NULL, 'Head Gasket Set', 1, 18500, 18, 3330, 21830, 1, 7),
(50007, 40001, 7, 'Part', NULL, 'Coolant (200L)', 200, 550, 18, 19800, 129800, 1, 3),
(50008, 40001, 8, 'Vendor Service', NULL, 'Cylinder head machining', 1, 80000, 18, 14400, 94400, 4, 5),

-- Job 10012 Estimate
(50010, 40010, 1, 'Labor', NULL, 'Turbocharger removal and replacement', 1, 9600, 18, 1728, 11328, NULL, 0),
(50011, 40010, 2, 'Labor', NULL, 'Testing and calibration', 1, 4800, 18, 864, 5664, NULL, 0),
(50012, 40010, 3, 'Labor', NULL, 'Rework - wastegate actuator replacement', 1, 2400, 18, 432, 2832, NULL, 0),
(50013, 40010, 4, 'Part', 7, 'Turbocharger - Garrett GT45', 1, 280000, 18, 50400, 330400, 2, 21),
(50014, 40010, 5, 'Part', 9, 'VGT Actuator', 1, 25000, 18, 4500, 29500, 1, 7);

-- ============================================================================
-- Cost Tracking with GST
-- ============================================================================

INSERT INTO job_cost (cost_id, job_id, cost_date_key, cost_category, cost_type, sku_id, employee_id, state_id, quantity, unit_cost, gst_rate, gst_amount, budgeted_cost, actual_cost, cost_variance, posted_by, posted_date) VALUES
-- Job 10001 Costs
-- Labor costs
(60001, 10001, 20241115, 'Labor', 'Direct Labor', NULL, 26, 2, 0.5, 250, 18, 22.5, 70, 125, -55, 10, '2024-11-15'),
(60002, 10001, 20241115, 'Labor', 'Direct Labor', NULL, 14, 3, 4.0, 500, 18, 360, 240, 2000, -1760, 10, '2024-11-15'),
(60003, 10001, 20241116, 'Labor', 'Direct Labor', NULL, 4, 4, 12.0, 650, 18, 1404, 900, 7800, -6900, 10, '2024-11-16'),
(60004, 10001, 20241117, 'Labor', 'Direct Labor', NULL, 4, 5, 8.0, 650, 18, 936, 600, 5200, -4600, 10, '2024-11-17'),
(60005, 10001, 20241121, 'Labor', 'Direct Labor', NULL, 18, 9, 14.0, 400, 18, 1008, 700, 5600, -4900, 10, '2024-11-21'),
(60006, 10001, 20241123, 'Labor', 'Direct Labor', NULL, 18, 10, 38.0, 400, 18, 2736, 1900, 15200, -13300, 10, '2024-11-23'),
(60007, 10001, 20241124, 'Labor', 'Direct Labor', NULL, 19, 11, 18.0, 400, 18, 1296, 900, 7200, -6300, 10, '2024-11-24'),
(60008, 10001, 20241125, 'Labor', 'QA Labor', NULL, 8, 12, 6.0, 550, 18, 594, 390, 3300, -2910, 10, '2024-11-25'),

-- Material costs
(60010, 10001, 20241120, 'Material', 'Parts', 6, NULL, 7, 1, 2500, 18, 450, 120, 2950, -2830, 10, '2024-11-20'),
(60011, 10001, 20241120, 'Material', 'Parts', 5, NULL, 7, 1, 35000, 18, 6300, 1200, 41300, -40100, 10, '2024-11-20'),
(60012, 10001, 20241120, 'Material', 'Parts', NULL, NULL, 7, 1, 18500, 18, 3330, 850, 21830, -20980, 10, '2024-11-20'),
(60013, 10001, 20241120, 'Material', 'Consumables', NULL, NULL, 7, 200, 550, 18, 19800, 3600, 129800, -126200, 10, '2024-11-20'),

-- Vendor costs
(60015, 10001, 20241119, 'Vendor', 'Machining', NULL, NULL, 7, 1, 80000, 18, 14400, 8000, 94400, -86400, 10, '2024-11-19'),

-- Overhead
(60016, 10001, 20241125, 'Overhead', 'Shop Overhead', NULL, NULL, NULL, 1, 12000, 18, 2160, 1200, 14160, -12960, 10, '2024-11-25');

-- ============================================================================
-- Inventory Movements with GST
-- ============================================================================

INSERT INTO inventory_movement (movement_id, job_id, sku_id, movement_date_key, movement_type, quantity, unit_cost, gst_amount, total_cost, from_location, to_location, requested_by, issued_by) VALUES
-- Parts issued for Job 10001
(70001, 10001, 6, 20241120, 'Issue', 1, 2500, 450, 2950, 'Main Store', 'Engine Bay 1', 4, 10),
(70002, 10001, 5, 20241120, 'Issue', 1, 35000, 6300, 41300, 'Main Store', 'Engine Bay 1', 4, 10),

-- Parts issued for Job 10012
(70010, 10012, 7, 20250119, 'Issue', 1, 280000, 50400, 330400, 'Main Store', 'Engine Bay 2', 4, 10),
(70011, 10012, 9, 20250126, 'Emergency', 1, 25000, 4500, 29500, 'Emergency Stock', 'Engine Bay 2', 4, 10);

-- Update stock quantities
UPDATE sku SET current_stock_qty = current_stock_qty - 1 WHERE sku_id IN (5, 6, 7, 9);

-- ============================================================================
-- Failure Events (Historical data for MTBF/MTTR)
-- ============================================================================

INSERT INTO failure_event (failure_id, asset_id, component_id, failure_date_key, failure_timestamp, operating_hours_at_failure, failure_mode, failure_type, severity, environmental_condition, is_repeat_failure, downtime_hours, repair_cost, root_cause, job_id) VALUES
-- Fuel system failures
(80001, 1, 1, 20241115, '2024-11-15 08:30:00', 22458, 'Wear', 'Wear', 'Major', 'Harsh', 0, 240, 373984.6, 'Head gasket failure due to overheating from coolant leak', 10001),
(80002, 3, 2, 20241210, '2024-12-10 14:00:00', 23200, 'Contamination', 'Contamination', 'Critical', 'Harsh', 0, 168, 285000, 'Fuel contamination caused injector failure', NULL),
(80003, 6, 1, 20250105, '2025-01-05 10:00:00', 8234, 'Wear', 'Wear', 'Major', 'Harsh', 0, 336, 250000, 'Injection pump wear from high operating hours', 10030),

-- Turbo failures
(80010, 12, 8, 20250115, '2025-01-15 08:00:00', 11890, 'Bearing Failure', 'Fatigue', 'Major', 'Harsh', 0, 320, 424735.3, 'Turbo bearing failure, compressor wheel damage', 10012),
(80011, 11, 8, 20241201, '2024-12-01 07:00:00', 15012, 'Bearing Failure', 'Fatigue', 'Major', 'Harsh', 0, 456, 320000, 'Turbo bearing failure from contaminated oil', 10003),

-- Hydraulic failures
(80020, 7, 10, 20250112, '2025-01-12 14:00:00', 8567, 'Seal Leak', 'Wear', 'Major', 'Harsh', 0, 240, 280000, 'Hydraulic pump seal degradation', 10011),
(80021, 13, 12, 20250120, '2025-01-20 11:00:00', 15567, 'Seal Failure', 'Wear', 'Major', 'Harsh', 0, 192, 125000, 'Hydraulic cylinder seal failure from debris', 10014),

-- Brake failures
(80030, 10, 13, 20250128, '2025-01-28 09:00:00', 16890, 'Wear', 'Wear', 'Critical', 'Harsh', 0, 120, 180000, 'Brake disc wear beyond service limit', 10020);

-- ============================================================================
-- QA Checks
-- ============================================================================

INSERT INTO qa_check (qa_id, job_id, qa_date, qa_type, qa_engineer_id, assembly_id, test_procedure, test_result, defects_found, rework_required, is_approved, approved_by, approved_date) VALUES
(90001, 10001, '2024-11-25', 'Final', 8, 1, 'Engine compression test, coolant pressure test, dyno test', 'Pass', 'None', 0, 1, 8, '2024-11-25'),
(90010, 10012, '2025-01-25', 'Final', 8, 3, 'Turbo boost pressure test, smoke test', 'Fail', 'Boost pressure 15 PSI below specification', 1, 0, NULL, NULL),
(90011, 10015, '2025-01-23', 'In-Process', 8, 1, 'Visual inspection, measurement checks', 'Conditional Pass', 'Minor oil seepage at valve cover', 0, 1, 8, '2025-01-23');

-- ============================================================================
-- Dispatch Records
-- ============================================================================

INSERT INTO dispatch (dispatch_id, job_id, dispatch_date, dispatched_by, transporter, vehicle_number, delivery_note_number, lr_number, e_way_bill_number, operating_hours_at_dispatch, warranty_start_date, warranty_end_date) VALUES
(95001, 10001, '2024-11-25', 2, 'Internal Fleet Transport', 'CG-04-TR-1234', 'DN-2024-0001', 'LR-2024-001', 'EWB-2024-001', 22698, '2024-11-25', '2025-05-25'),
(95002, 10002, '2024-12-05', 2, 'Coal India Transport', 'WB-02-TR-5678', 'DN-2024-0002', 'LR-2024-002', 'EWB-2024-002', 18240, '2024-12-05', '2025-06-05');

-- ============================================================================
-- Instruments/Tools (Calibration tracking)
-- ============================================================================

INSERT INTO instrument (instrument_id, instrument_code, instrument_name, instrument_type, manufacturer, model, serial_number, bay_id, calibration_required, calibration_interval_days, last_calibration_date, next_calibration_due, calibration_certificate_no, calibration_agency, is_available, is_active) VALUES
(1, 'INST-001', 'Digital Torque Wrench', 'Torque Wrench', 'Norbar', 'TTi 1000', 'NTW-00123', 1, 1, 365, '2024-06-15', '2025-06-14', 'CAL-2024-001', 'Standard Calibration Services', 1, 1),
(2, 'INST-002', 'Cylinder Compression Tester', 'Pressure Gauge', 'Mighty', 'MCT-3000', 'MCT-00124', 1, 1, 180, '2024-10-20', '2025-04-19', 'CAL-2024-002', 'Standard Calibration Services', 1, 1),
(3, 'INST-003', 'Hydraulic Test Bench', 'Test Bench', 'Fluke', '754', 'HTB-00125', 3, 1, 365, '2024-07-10', '2025-07-09', 'CAL-2024-003', 'Standard Calibration Services', 1, 1),
(4, 'INST-004', 'Digital Micrometer', 'Measurement', 'Mitutoyo', '293-821', 'DMIC-00126', 11, 1, 180, '2024-11-15', '2025-05-14', 'CAL-2024-004', 'Standard Calibration Services', 1, 1),
(5, 'INST-005', 'Engine Diagnostic Scanner', 'Diagnostic Tool', 'Cummins', 'INSITE 8.5', 'EDS-00127', 1, 1, 365, '2024-08-20', '2025-08-19', 'CAL-2024-005', 'Cummins India', 1, 1);

-- ============================================================================
-- Vendor Jobs
-- ============================================================================

INSERT INTO vendor_job (vendor_job_id, job_id, vendor_id, vendor_po_number, component_id, assembly_id, service_description, quantity, sent_date, promised_date, received_date, estimated_cost, actual_cost, cost_variance, quality_rating, on_time, meets_spec, vendor_invoice_number, vendor_invoice_date, payment_status) VALUES
(1, 10001, 4, 'PO-2024-001', 5, 1, 'Cylinder head machining and pressure testing', 1, '2024-11-18', '2024-11-22', '2024-11-22', 80000, 94400, -14400, 4.5, 1, 1, 'INV-2024-001', '2024-11-25', 'Paid'),
(2, 10003, 5, 'PO-2024-002', 8, 3, 'Turbocharger rebuild and balancing', 1, '2024-12-02', '2024-12-15', '2024-12-16', 120000, 135000, -15000, 4.2, 0, 1, 'INV-2024-002', '2024-12-20', 'Pending');

-- ============================================================================
-- SOP Data
-- ============================================================================

INSERT INTO sop (sop_id, sop_code, sop_title, sop_version, bay_id, workflow_state_id, assembly_id, model_id, skill_level_required, estimated_duration_hours, is_mandatory, requires_certification, document_url, revision_date, approved_by, is_active) VALUES
(1, 'SOP-ENG-001', 'Engine Overhaul Procedure - Cummins QSK45', '2.1', 1, 10, 1, 1, 'Senior', 48.0, 1, 1, 'https://docs.minetech.com/sop/eng-overhaul-qsk45.pdf', '2024-10-15', 4, 1),
(2, 'SOP-HYD-002', 'Hydraulic Pump Replacement - Kawasaki 350cc', '1.2', 3, 10, 4, 1, 'Intermediate', 16.0, 1, 0, 'https://docs.minetech.com/sop/hyd-pump-replace.pdf', '2024-09-20', 5, 1),
(3, 'SOP-TURBO-003', 'Turbocharger Replacement Procedure', '1.0', 1, 10, 3, 1, 'Senior', 12.0, 1, 0, 'https://docs.minetech.com/sop/turbo-replacement.pdf', '2024-11-10', 4, 1);

-- SOP Steps
INSERT INTO sop_step (step_id, sop_id, step_number, step_description, is_mandatory, requires_photo, requires_measurement, measurement_spec, safety_note, estimated_minutes) VALUES
-- Engine Overhaul Steps
(1, 1, 1, 'Drain engine coolant and engine oil', 1, 1, 0, NULL, 'Wear protective gloves and goggles', 30),
(2, 1, 2, 'Remove cylinder head bolts in sequence', 1, 1, 0, NULL, 'Use torque wrench sequence as per manual', 60),
(3, 1, 3, 'Measure cylinder head warpage', 1, 1, 1, 'Maximum 0.05mm', 'Use precision straight edge', 45),
(4, 1, 4, 'Install new head gasket', 1, 1, 0, NULL, 'Do not use any sealant on MLS gasket', 30),
(5, 1, 5, 'Torque cylinder head bolts in sequence', 1, 1, 1, 'Step 1: 50 Nm, Step 2: 100 Nm, Step 3: 150 Nm, Final: 180 Nm', 'Use calibrated torque wrench', 90),

-- Hydraulic Pump Steps
(6, 2, 1, 'Relieve hydraulic system pressure', 1, 0, 0, NULL, 'System must be at zero pressure', 15),
(7, 2, 2, 'Disconnect hydraulic lines and cap ends', 1, 1, 0, NULL, 'Prevent contamination of hydraulic system', 30),
(8, 2, 3, 'Remove pump mounting bolts', 1, 0, 0, NULL, 'Support pump during removal', 20),
(9, 2, 4, 'Install new pump with new seals', 1, 1, 0, NULL, 'Apply hydraulic oil to seal lips', 45),
(10, 2, 5, 'Prime hydraulic system', 1, 0, 0, NULL, 'Check for leaks before starting engine', 30);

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
UNION ALL SELECT 'dim_date', COUNT(*) FROM dim_date
UNION ALL SELECT 'instrument', COUNT(*) FROM instrument
UNION ALL SELECT 'vendor_job', COUNT(*) FROM vendor_job
UNION ALL SELECT 'sop', COUNT(*) FROM sop
UNION ALL SELECT 'sop_step', COUNT(*) FROM sop_step;

-- Job distribution by status
SELECT current_state_id, ws.state_name, COUNT(*) as job_count
FROM job j
JOIN workshop_state ws ON j.current_state_id = ws.state_id
GROUP BY current_state_id, ws.state_name
ORDER BY current_state_id;

-- Customer wise active jobs
SELECT c.customer_name, COUNT(*) as active_jobs
FROM job j
JOIN customer c ON j.customer_id = c.customer_id
WHERE j.job_status = 'Active'
GROUP BY c.customer_name
ORDER BY active_jobs DESC;

-- Parts inventory status
SELECT 
    sku_code,
    description,
    current_stock_qty,
    min_stock_level,
    max_stock_level,
    CASE 
        WHEN current_stock_qty <= reorder_point THEN 'Reorder Required'
        WHEN current_stock_qty < min_stock_level THEN 'Below Minimum'
        WHEN current_stock_qty > max_stock_level THEN 'Overstock'
        ELSE 'Normal'
    END as inventory_status
FROM sku
WHERE is_active = 1
ORDER BY inventory_status, current_stock_qty;

-- ============================================================================
-- NOTES:
-- 1. Adapted for Indian mining industry context with Indian locations, names, and regulations
-- 2. Added GST tracking across all financial transactions
-- 3. Included Indian compliance fields (Aadhar, PF, ESIC, PAN, GST numbers)
-- 4. Added Indian holiday calendar in date dimension
-- 5. Realistic Indian pricing for parts and labor
-- 6. Common Indian mining equipment models (BEML, Tata Hitachi, L&T Komatsu)
-- 7. Major Indian mining companies as customers
-- 8. Local Indian vendors and service providers
-- 9. Indian fiscal year (April-March) in date dimension
-- 10. Ready for immediate implementation in Indian mining workshops
-- ============================================================================