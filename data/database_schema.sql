-- ============================================================================
-- WORKSHOP CONTROL TOWER - COMPLETE DATABASE SCHEMA
-- Mining Machinery Maintenance Management System - Indian Context
-- Database: SQL Server 2016+ / PostgreSQL 12+ compatible
-- Version: 2.0
-- Date: February 2026
-- ============================================================================

-- ============================================================================
-- SECTION 1: DATABASE CREATION
-- ============================================================================

-- For SQL Server:
-- CREATE DATABASE WorkshopControlTower;
-- GO
-- USE WorkshopControlTower;
-- GO

-- For PostgreSQL:
-- CREATE DATABASE workshop_control_tower;
-- \c workshop_control_tower;

-- ============================================================================
-- SECTION 2: MASTER DATA TABLES (DIMENSIONS)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 2.1 ORGANIZATION STRUCTURE
-- ----------------------------------------------------------------------------

-- Workshop/Facility Master
CREATE TABLE workshop (
    workshop_id INT PRIMARY KEY,
    workshop_code VARCHAR(20) NOT NULL UNIQUE,
    workshop_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50) DEFAULT 'India',
    pincode VARCHAR(10),
    timezone VARCHAR(50) DEFAULT 'Asia/Kolkata',
    gst_number VARCHAR(15),
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    modified_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Bay/Work Center Master
CREATE TABLE bay (
    bay_id INT PRIMARY KEY,
    workshop_id INT NOT NULL,
    bay_code VARCHAR(20) NOT NULL UNIQUE,
    bay_name VARCHAR(100) NOT NULL,
    bay_type VARCHAR(50), -- Engine, Hydraulic, Electrical, Transmission, Clean Room
    capacity_hours_per_day DECIMAL(5,2) DEFAULT 16.0,
    is_clean_room BIT DEFAULT 0,
    clean_room_iso_class VARCHAR(20), -- ISO 5, ISO 6, ISO 7, ISO 8
    specialized_equipment TEXT,
    supervisor_id INT,
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (workshop_id) REFERENCES workshop(workshop_id)
);

-- Role Master
CREATE TABLE role (
    role_id INT PRIMARY KEY,
    role_code VARCHAR(20) NOT NULL UNIQUE,
    role_name VARCHAR(100) NOT NULL,
    role_category VARCHAR(50), -- Shop Floor, Operations, Management, Quality
    role_level INT, -- 1=Technician, 2=Senior Tech, 3=Engineer, 4=Manager, 5=Executive
    can_approve_estimates BIT DEFAULT 0,
    can_close_jobs BIT DEFAULT 0,
    can_modify_costs BIT DEFAULT 0,
    base_hourly_rate DECIMAL(10,2),
    description TEXT
);

-- Employee Master
CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    employee_code VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    aadhar_number VARCHAR(12),
    role_id INT NOT NULL,
    primary_bay_id INT,
    skill_level VARCHAR(20), -- Junior, Intermediate, Senior, Expert
    certification_level VARCHAR(50),
    hire_date DATE,
    hourly_rate DECIMAL(10,2),
    overtime_rate DECIMAL(10,2),
    pf_number VARCHAR(20),
    esic_number VARCHAR(20),
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES role(role_id),
    FOREIGN KEY (primary_bay_id) REFERENCES bay(bay_id)
);

-- Customer Master
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_code VARCHAR(20) NOT NULL UNIQUE,
    customer_name VARCHAR(100) NOT NULL,
    customer_type VARCHAR(50), -- Internal, External, Contract
    contact_person VARCHAR(100),
    contact_email VARCHAR(100),
    contact_phone VARCHAR(20),
    address TEXT,
    city VARCHAR(50),
    state VARCHAR(50),
    gst_number VARCHAR(15),
    pan_number VARCHAR(10),
    payment_terms VARCHAR(50),
    credit_limit DECIMAL(15,2),
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Vendor Master
CREATE TABLE vendor (
    vendor_id INT PRIMARY KEY,
    vendor_code VARCHAR(20) NOT NULL UNIQUE,
    vendor_name VARCHAR(100) NOT NULL,
    vendor_type VARCHAR(50), -- Parts Supplier, Machining, Coating, Calibration, Rebuild
    specialization TEXT,
    contact_person VARCHAR(100),
    contact_email VARCHAR(100),
    contact_phone VARCHAR(20),
    address TEXT,
    city VARCHAR(50),
    state VARCHAR(50),
    gst_number VARCHAR(15),
    pan_number VARCHAR(10),
    payment_terms VARCHAR(50),
    lead_time_days INT,
    quality_rating DECIMAL(3,2), -- 0.00 to 5.00
    on_time_delivery_pct DECIMAL(5,2),
    is_preferred BIT DEFAULT 0,
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- 2.2 ASSET & EQUIPMENT HIERARCHY (5-LEVEL)
-- ----------------------------------------------------------------------------

-- Machine Category (Level 1)
CREATE TABLE machine_category (
    category_id INT PRIMARY KEY,
    category_code VARCHAR(20) NOT NULL UNIQUE,
    category_name VARCHAR(100) NOT NULL,
    category_type VARCHAR(50), -- Hauling, Loading, Excavation, Support
    description TEXT,
    typical_lifespan_hours INT,
    is_active BIT DEFAULT 1
);

-- Machine Model (Level 2)
CREATE TABLE machine_model (
    model_id INT PRIMARY KEY,
    category_id INT NOT NULL,
    manufacturer VARCHAR(100) NOT NULL,
    model_code VARCHAR(50) NOT NULL,
    model_name VARCHAR(100) NOT NULL,
    model_year INT,
    engine_type VARCHAR(50),
    power_rating_kw DECIMAL(10,2),
    weight_kg DECIMAL(12,2),
    payload_capacity_tonnes DECIMAL(10,2),
    fuel_capacity_liters DECIMAL(8,2),
    estimated_mtbf_hours INT,
    estimated_mttr_hours DECIMAL(6,2),
    replacement_value DECIMAL(15,2),
    documentation_url VARCHAR(255),
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES machine_category(category_id)
);

-- Asset (Equipment Unit - Level 3)
CREATE TABLE asset (
    asset_id INT PRIMARY KEY,
    model_id INT NOT NULL,
    asset_code VARCHAR(20) NOT NULL UNIQUE,
    serial_number VARCHAR(50) NOT NULL UNIQUE,
    asset_name VARCHAR(100),
    registration_number VARCHAR(20),
    chassis_number VARCHAR(30),
    engine_number VARCHAR(30),
    customer_id INT,
    commissioning_date DATE,
    current_operating_hours INT DEFAULT 0,
    last_service_date DATE,
    next_service_due_hours INT,
    location VARCHAR(100),
    mine_site VARCHAR(100),
    status VARCHAR(50), -- Active, Under Repair, Retired, Sold
    criticality_rating VARCHAR(10), -- A (Critical), B (Important), C (Standard)
    purchase_cost DECIMAL(15,2),
    current_book_value DECIMAL(15,2),
    insurance_policy_number VARCHAR(50),
    insurance_valid_upto DATE,
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    modified_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (model_id) REFERENCES machine_model(model_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Major Assembly (Level 4)
CREATE TABLE assembly (
    assembly_id INT PRIMARY KEY,
    model_id INT NOT NULL,
    assembly_code VARCHAR(50) NOT NULL,
    assembly_name VARCHAR(100) NOT NULL,
    assembly_category VARCHAR(50), -- Powertrain, Hydraulics, Electrical, Chassis, Cab
    typical_lifespan_hours INT,
    rebuild_interval_hours INT,
    average_rebuild_cost DECIMAL(12,2),
    weight_kg DECIMAL(10,2),
    is_repairable BIT DEFAULT 1,
    documentation_url VARCHAR(255),
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (model_id) REFERENCES machine_model(model_id),
    UNIQUE (model_id, assembly_code)
);

-- Sub-Assembly (Level 4.5)
CREATE TABLE sub_assembly (
    sub_assembly_id INT PRIMARY KEY,
    assembly_id INT NOT NULL,
    sub_assembly_code VARCHAR(50) NOT NULL,
    sub_assembly_name VARCHAR(100) NOT NULL,
    sub_assembly_type VARCHAR(50), -- Fuel System, Cooling System, Transmission, etc.
    typical_failure_modes TEXT,
    average_repair_hours DECIMAL(6,2),
    documentation_url VARCHAR(255),
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (assembly_id) REFERENCES assembly(assembly_id),
    UNIQUE (assembly_id, sub_assembly_code)
);

-- Component (Level 5)
CREATE TABLE component (
    component_id INT PRIMARY KEY,
    sub_assembly_id INT NOT NULL,
    component_code VARCHAR(50) NOT NULL,
    component_name VARCHAR(100) NOT NULL,
    component_type VARCHAR(50),
    criticality_rating VARCHAR(10), -- A, B, C
    mtbf_hours INT, -- Mean Time Between Failures
    mttr_hours DECIMAL(6,2), -- Mean Time To Repair
    mttf_hours INT, -- Mean Time To Failure (for non-repairable)
    unit_replacement_cost DECIMAL(10,2),
    is_repairable BIT DEFAULT 1,
    common_failure_mode VARCHAR(100),
    failure_probability DECIMAL(5,4), -- 0.0000 to 1.0000
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sub_assembly_id) REFERENCES sub_assembly(sub_assembly_id),
    UNIQUE (sub_assembly_id, component_code)
);

-- SKU/Part Master (Lowest Level)
CREATE TABLE sku (
    sku_id INT PRIMARY KEY,
    component_id INT,
    sku_code VARCHAR(50) NOT NULL UNIQUE,
    part_number VARCHAR(50),
    description VARCHAR(255) NOT NULL,
    manufacturer_part_number VARCHAR(50),
    unit_of_measure VARCHAR(20), -- EA (Each), SET, KG, L, M
    unit_cost DECIMAL(10,2),
    gst_rate DECIMAL(5,2) DEFAULT 18.00,
    lead_time_days INT,
    min_stock_level INT DEFAULT 0,
    max_stock_level INT DEFAULT 0,
    current_stock_qty INT DEFAULT 0,
    reorder_point INT DEFAULT 0,
    hsn_code VARCHAR(10),
    preferred_vendor_id INT,
    alternative_vendor_id INT,
    weight_kg DECIMAL(8,3),
    is_critical BIT DEFAULT 0,
    is_hazardous BIT DEFAULT 0,
    shelf_life_days INT,
    storage_location VARCHAR(50),
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    modified_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (component_id) REFERENCES component(component_id),
    FOREIGN KEY (preferred_vendor_id) REFERENCES vendor(vendor_id),
    FOREIGN KEY (alternative_vendor_id) REFERENCES vendor(vendor_id)
);

-- ----------------------------------------------------------------------------
-- 2.3 WORKFLOW & STATE MANAGEMENT
-- ----------------------------------------------------------------------------

-- Workshop State Master (14-State Lifecycle)
CREATE TABLE workshop_state (
    state_id INT PRIMARY KEY,
    state_code VARCHAR(30) NOT NULL UNIQUE,
    state_name VARCHAR(100) NOT NULL,
    state_order INT NOT NULL,
    state_category VARCHAR(50), -- Intake, Diagnosis, Execution, QA, Closure
    is_terminal BIT DEFAULT 0, -- Is this a final state?
    is_rework_state BIT DEFAULT 0,
    is_waiting_state BIT DEFAULT 0,
    sla_hours INT, -- Target hours for this state
    description TEXT,
    color_code VARCHAR(7), -- Hex color for visualization
    icon_name VARCHAR(50)
);

-- State Transition Rules (Allowed Paths)
CREATE TABLE workshop_state_transition (
    transition_id INT PRIMARY KEY,
    from_state_id INT NOT NULL,
    to_state_id INT NOT NULL,
    allowed_role_id INT, -- Which role can perform this transition
    requires_approval BIT DEFAULT 0,
    requires_parts BIT DEFAULT 0,
    requires_qc_pass BIT DEFAULT 0,
    is_parallel_allowed BIT DEFAULT 0, -- Can jobs split into parallel paths?
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (from_state_id) REFERENCES workshop_state(state_id),
    FOREIGN KEY (to_state_id) REFERENCES workshop_state(state_id),
    FOREIGN KEY (allowed_role_id) REFERENCES role(role_id),
    UNIQUE (from_state_id, to_state_id)
);

-- SOP (Standard Operating Procedures) Master
CREATE TABLE sop (
    sop_id INT PRIMARY KEY,
    sop_code VARCHAR(30) NOT NULL UNIQUE,
    sop_title VARCHAR(200) NOT NULL,
    sop_version VARCHAR(10),
    bay_id INT,
    workflow_state_id INT,
    assembly_id INT, -- Specific to which assembly type?
    model_id INT, -- Specific to which machine model?
    skill_level_required VARCHAR(20),
    estimated_duration_hours DECIMAL(5,2),
    is_mandatory BIT DEFAULT 1,
    requires_certification BIT DEFAULT 0,
    document_url VARCHAR(255),
    video_url VARCHAR(255),
    revision_date DATE,
    approved_by INT,
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (bay_id) REFERENCES bay(bay_id),
    FOREIGN KEY (workflow_state_id) REFERENCES workshop_state(state_id),
    FOREIGN KEY (assembly_id) REFERENCES assembly(assembly_id),
    FOREIGN KEY (model_id) REFERENCES machine_model(model_id),
    FOREIGN KEY (approved_by) REFERENCES employee(employee_id)
);

-- SOP Steps (Checklist Items)
CREATE TABLE sop_step (
    step_id INT PRIMARY KEY,
    sop_id INT NOT NULL,
    step_number INT NOT NULL,
    step_description TEXT NOT NULL,
    is_mandatory BIT DEFAULT 1,
    requires_photo BIT DEFAULT 0,
    requires_measurement BIT DEFAULT 0,
    measurement_spec VARCHAR(100), -- e.g., "Torque: 180 Nm"
    safety_note TEXT,
    estimated_minutes INT,
    FOREIGN KEY (sop_id) REFERENCES sop(sop_id),
    UNIQUE (sop_id, step_number)
);

-- Instrument/Tool Master
CREATE TABLE instrument (
    instrument_id INT PRIMARY KEY,
    instrument_code VARCHAR(30) NOT NULL UNIQUE,
    instrument_name VARCHAR(100) NOT NULL,
    instrument_type VARCHAR(50), -- Torque Wrench, Micrometer, Pressure Gauge, Test Bench
    manufacturer VARCHAR(100),
    model VARCHAR(50),
    serial_number VARCHAR(50),
    bay_id INT,
    calibration_required BIT DEFAULT 0,
    calibration_interval_days INT,
    last_calibration_date DATE,
    next_calibration_due DATE,
    calibration_certificate_no VARCHAR(50),
    calibration_agency VARCHAR(100),
    is_available BIT DEFAULT 1,
    is_active BIT DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (bay_id) REFERENCES bay(bay_id)
);

-- ----------------------------------------------------------------------------
-- 2.4 DATE DIMENSION (Critical for Time Intelligence)
-- ----------------------------------------------------------------------------

CREATE TABLE dim_date (
    date_key INT PRIMARY KEY, -- YYYYMMDD format
    full_date DATE NOT NULL UNIQUE,
    year INT NOT NULL,
    quarter INT NOT NULL,
    quarter_name VARCHAR(10), -- Q1, Q2, Q3, Q4
    month_number INT NOT NULL,
    month_name VARCHAR(20),
    month_abbr VARCHAR(3),
    week_number INT,
    day_of_month INT,
    day_of_week INT, -- 1=Monday, 7=Sunday
    day_name VARCHAR(20),
    day_abbr VARCHAR(3),
    is_weekend BIT DEFAULT 0,
    is_holiday BIT DEFAULT 0,
    holiday_name VARCHAR(100),
    fiscal_year INT,
    fiscal_quarter INT,
    fiscal_month INT,
    is_working_day BIT DEFAULT 1
);

-- ============================================================================
-- SECTION 3: TRANSACTION TABLES (FACTS)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 3.1 JOB MANAGEMENT
-- ----------------------------------------------------------------------------

-- Job Header (Work Order)
CREATE TABLE job (
    job_id BIGINT PRIMARY KEY,
    job_number VARCHAR(30) NOT NULL UNIQUE,
    sap_order_number VARCHAR(30), -- Integration with SAP PM
    asset_id INT NOT NULL,
    customer_id INT,
    bay_id INT,
    job_type VARCHAR(50), -- Breakdown, PM, Overhaul, Inspection, Rebuild
    priority VARCHAR(20), -- Emergency, High, Normal, Low
    current_state_id INT NOT NULL,
    received_date DATETIME NOT NULL,
    promised_date DATETIME,
    estimated_completion_date DATETIME,
    actual_dispatch_date DATETIME,
    job_status VARCHAR(30), -- Active, On Hold, Completed, Cancelled
    initial_failure_description TEXT,
    root_cause TEXT,
    corrective_action TEXT,
    preventive_action TEXT,
    insurance_claim BIT DEFAULT 0,
    insurance_claim_number VARCHAR(50),
    warranty_claim BIT DEFAULT 0,
    warranty_claim_number VARCHAR(50),
    is_customer_approved BIT DEFAULT 0,
    approved_date DATETIME,
    approved_by INT,
    created_by INT NOT NULL,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    modified_by INT,
    modified_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (asset_id) REFERENCES asset(asset_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (bay_id) REFERENCES bay(bay_id),
    FOREIGN KEY (current_state_id) REFERENCES workshop_state(state_id),
    FOREIGN KEY (created_by) REFERENCES employee(employee_id),
    FOREIGN KEY (approved_by) REFERENCES employee(employee_id)
);

-- Create index for performance
CREATE INDEX idx_job_status ON job(job_status);
CREATE INDEX idx_job_current_state ON job(current_state_id);
CREATE INDEX idx_job_asset ON job(asset_id);
CREATE INDEX idx_job_received_date ON job(received_date);

-- Job Received Items (Initial Inspection Checklist)
CREATE TABLE job_received_item (
    item_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    item_sequence INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    serial_number VARCHAR(50),
    condition_description VARCHAR(50), -- Good, Fair, Poor, Damaged
    quantity INT DEFAULT 1,
    photo_url VARCHAR(255),
    remarks TEXT,
    received_by INT,
    received_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (received_by) REFERENCES employee(employee_id),
    UNIQUE (job_id, item_sequence)
);

-- Job State Log (CRITICAL - Every state transition)
CREATE TABLE job_state_log (
    log_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    from_state_id INT,
    to_state_id INT NOT NULL,
    state_date_key INT NOT NULL, -- Foreign key to dim_date
    employee_id INT,
    bay_id INT,
    change_timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    state_hours DECIMAL(8,2), -- Calculated: time spent in from_state
    labor_hours_logged DECIMAL(8,2), -- Actual labor hours in this state
    standard_hours DECIMAL(8,2), -- Expected/standard hours for this state
    is_sla_breach BIT DEFAULT 0,
    is_overtime BIT DEFAULT 0,
    remarks TEXT,
    rework_reason VARCHAR(100), -- If this is a rework transition
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (from_state_id) REFERENCES workshop_state(state_id),
    FOREIGN KEY (to_state_id) REFERENCES workshop_state(state_id),
    FOREIGN KEY (state_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id),
    FOREIGN KEY (bay_id) REFERENCES bay(bay_id)
);

-- Critical indexes for analytics
CREATE INDEX idx_state_log_job ON job_state_log(job_id);
CREATE INDEX idx_state_log_date ON job_state_log(state_date_key);
CREATE INDEX idx_state_log_state ON job_state_log(to_state_id);
CREATE INDEX idx_state_log_employee ON job_state_log(employee_id);

-- Job Tasks (Parallel Activities within a State)
CREATE TABLE job_task (
    task_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    task_type VARCHAR(50), -- Cleaning, Vendor Repair, Machining, Assembly, Testing
    task_description TEXT,
    assigned_to INT,
    bay_id INT,
    task_status VARCHAR(30), -- Pending, In Progress, Completed, Blocked
    planned_start_date DATETIME,
    planned_end_date DATETIME,
    actual_start_date DATETIME,
    actual_end_date DATETIME,
    estimated_hours DECIMAL(6,2),
    actual_hours DECIMAL(6,2),
    blocking_reason TEXT,
    created_by INT,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (assigned_to) REFERENCES employee(employee_id),
    FOREIGN KEY (bay_id) REFERENCES bay(bay_id),
    FOREIGN KEY (created_by) REFERENCES employee(employee_id)
);

-- ----------------------------------------------------------------------------
-- 3.2 INSPECTION & ESTIMATION
-- ----------------------------------------------------------------------------

-- Inspection Records
CREATE TABLE inspection (
    inspection_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    inspection_type VARCHAR(50), -- Initial, Detailed, Final, QA
    inspection_date DATE NOT NULL,
    inspector_id INT NOT NULL,
    assembly_id INT, -- Which assembly was inspected
    inspection_findings TEXT,
    severity VARCHAR(20), -- Minor, Moderate, Major, Critical
    recommendation VARCHAR(50), -- Repair, Replace, Monitor, No Action
    photo_url VARCHAR(255),
    video_url VARCHAR(255),
    measurement_data TEXT, -- JSON or structured data
    is_approved BIT DEFAULT 0,
    approved_by INT,
    approved_date DATETIME,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (inspector_id) REFERENCES employee(employee_id),
    FOREIGN KEY (assembly_id) REFERENCES assembly(assembly_id),
    FOREIGN KEY (approved_by) REFERENCES employee(employee_id)
);

-- Inspection Failure Mapping (Links inspection to specific component failures)
CREATE TABLE inspection_failure_map (
    map_id BIGINT PRIMARY KEY,
    inspection_id BIGINT NOT NULL,
    component_id INT NOT NULL,
    failure_mode VARCHAR(100),
    severity VARCHAR(20),
    quantity_affected INT DEFAULT 1,
    estimated_repair_cost DECIMAL(10,2),
    estimated_repair_hours DECIMAL(6,2),
    remarks TEXT,
    FOREIGN KEY (inspection_id) REFERENCES inspection(inspection_id),
    FOREIGN KEY (component_id) REFERENCES component(component_id)
);

-- Estimate Header
CREATE TABLE estimate (
    estimate_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    estimate_number VARCHAR(30) NOT NULL UNIQUE,
    estimate_type VARCHAR(30), -- Provisional, Final
    estimate_date DATE NOT NULL,
    prepared_by INT NOT NULL,
    labor_hours DECIMAL(8,2),
    labor_rate DECIMAL(8,2),
    labor_cost DECIMAL(12,2),
    parts_cost DECIMAL(12,2),
    vendor_cost DECIMAL(12,2),
    overhead_cost DECIMAL(12,2),
    gst_amount DECIMAL(12,2),
    total_cost DECIMAL(12,2),
    contingency_pct DECIMAL(5,2), -- e.g., 10% for unknowns
    contingency_amount DECIMAL(12,2),
    grand_total DECIMAL(12,2),
    estimated_completion_days INT,
    is_approved BIT DEFAULT 0,
    approved_by INT,
    approved_date DATETIME,
    rejection_reason TEXT,
    revision_number INT DEFAULT 1,
    previous_estimate_id BIGINT, -- Link to previous version
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (prepared_by) REFERENCES employee(employee_id),
    FOREIGN KEY (approved_by) REFERENCES employee(employee_id),
    FOREIGN KEY (previous_estimate_id) REFERENCES estimate(estimate_id)
);

-- Estimate Line Items (Parts/Components)
CREATE TABLE estimate_line (
    line_id BIGINT PRIMARY KEY,
    estimate_id BIGINT NOT NULL,
    line_number INT NOT NULL,
    line_type VARCHAR(30), -- Labor, Part, Vendor Service, Overhead
    sku_id INT,
    component_id INT,
    description VARCHAR(255),
    quantity DECIMAL(10,2),
    unit_cost DECIMAL(10,2),
    gst_rate DECIMAL(5,2),
    gst_amount DECIMAL(10,2),
    total_cost DECIMAL(12,2),
    vendor_id INT,
    lead_time_days INT,
    remarks TEXT,
    FOREIGN KEY (estimate_id) REFERENCES estimate(estimate_id),
    FOREIGN KEY (sku_id) REFERENCES sku(sku_id),
    FOREIGN KEY (component_id) REFERENCES component(component_id),
    FOREIGN KEY (vendor_id) REFERENCES vendor(vendor_id),
    UNIQUE (estimate_id, line_number)
);

-- ----------------------------------------------------------------------------
-- 3.3 COST TRACKING
-- ----------------------------------------------------------------------------

-- Job Cost Transaction (CRITICAL for financial analysis)
CREATE TABLE job_cost (
    cost_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    cost_date_key INT NOT NULL,
    cost_category VARCHAR(30), -- Labor, Material, Vendor, Overhead
    cost_type VARCHAR(50), -- Direct Labor, Overtime, Parts, Shipping, etc.
    sku_id INT,
    vendor_id INT,
    employee_id INT,
    state_id INT, -- Which state incurred this cost
    quantity DECIMAL(10,2),
    unit_cost DECIMAL(10,2),
    gst_rate DECIMAL(5,2),
    gst_amount DECIMAL(10,2),
    budgeted_cost DECIMAL(12,2),
    actual_cost DECIMAL(12,2),
    cost_variance DECIMAL(12,2), -- budgeted - actual
    sap_doc_number VARCHAR(30),
    sap_posting_date DATE,
    transaction_reference VARCHAR(100),
    remarks TEXT,
    posted_by INT,
    posted_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (cost_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (sku_id) REFERENCES sku(sku_id),
    FOREIGN KEY (vendor_id) REFERENCES vendor(vendor_id),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id),
    FOREIGN KEY (state_id) REFERENCES workshop_state(state_id),
    FOREIGN KEY (posted_by) REFERENCES employee(employee_id)
);

-- Indexes for cost analytics
CREATE INDEX idx_cost_job ON job_cost(job_id);
CREATE INDEX idx_cost_date ON job_cost(cost_date_key);
CREATE INDEX idx_cost_category ON job_cost(cost_category);
CREATE INDEX idx_cost_sku ON job_cost(sku_id);

-- ----------------------------------------------------------------------------
-- 3.4 INVENTORY MANAGEMENT
-- ----------------------------------------------------------------------------

-- Inventory Movement (Parts Usage)
CREATE TABLE inventory_movement (
    movement_id BIGINT PRIMARY KEY,
    job_id BIGINT,
    sku_id INT NOT NULL,
    movement_date_key INT NOT NULL,
    movement_type VARCHAR(30), -- Request, Issue, Return, Scrap, Emergency
    movement_timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    quantity DECIMAL(10,2) NOT NULL,
    unit_cost DECIMAL(10,2),
    gst_amount DECIMAL(10,2),
    total_cost DECIMAL(12,2),
    from_location VARCHAR(50),
    to_location VARCHAR(50),
    requested_by INT,
    issued_by INT,
    received_by INT,
    sap_material_doc VARCHAR(30),
    remarks TEXT,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (sku_id) REFERENCES sku(sku_id),
    FOREIGN KEY (movement_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (requested_by) REFERENCES employee(employee_id),
    FOREIGN KEY (issued_by) REFERENCES employee(employee_id),
    FOREIGN KEY (received_by) REFERENCES employee(employee_id)
);

CREATE INDEX idx_inventory_sku ON inventory_movement(sku_id);
CREATE INDEX idx_inventory_job ON inventory_movement(job_id);
CREATE INDEX idx_inventory_date ON inventory_movement(movement_date_key);

-- ----------------------------------------------------------------------------
-- 3.5 VENDOR MANAGEMENT
-- ----------------------------------------------------------------------------

-- Vendor Job (Outsourced Work)
CREATE TABLE vendor_job (
    vendor_job_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    vendor_id INT NOT NULL,
    vendor_po_number VARCHAR(30),
    component_id INT,
    assembly_id INT,
    service_description TEXT,
    quantity INT DEFAULT 1,
    sent_date DATE,
    promised_date DATE,
    received_date DATE,
    estimated_cost DECIMAL(12,2),
    actual_cost DECIMAL(12,2),
    cost_variance DECIMAL(12,2),
    quality_rating DECIMAL(3,2), -- 1.00 to 5.00
    on_time BIT,
    meets_spec BIT,
    vendor_invoice_number VARCHAR(30),
    vendor_invoice_date DATE,
    payment_status VARCHAR(30),
    tds_deducted DECIMAL(12,2),
    tds_certificate_number VARCHAR(50),
    remarks TEXT,
    created_by INT,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (vendor_id) REFERENCES vendor(vendor_id),
    FOREIGN KEY (component_id) REFERENCES component(component_id),
    FOREIGN KEY (assembly_id) REFERENCES assembly(assembly_id),
    FOREIGN KEY (created_by) REFERENCES employee(employee_id)
);

-- ----------------------------------------------------------------------------
-- 3.6 QUALITY CONTROL
-- ----------------------------------------------------------------------------

-- QA Check Records
CREATE TABLE qa_check (
    qa_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    qa_date DATE NOT NULL,
    qa_type VARCHAR(50), -- In-Process, Final, Re-test
    qa_engineer_id INT NOT NULL,
    assembly_id INT,
    component_id INT,
    test_procedure VARCHAR(100),
    test_result VARCHAR(30), -- Pass, Fail, Conditional Pass
    test_measurements TEXT, -- JSON or structured
    defects_found TEXT,
    rework_required BIT DEFAULT 0,
    rework_description TEXT,
    is_approved BIT DEFAULT 0,
    approved_by INT,
    approved_date DATETIME,
    certificate_number VARCHAR(50),
    photo_url VARCHAR(255),
    remarks TEXT,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (qa_engineer_id) REFERENCES employee(employee_id),
    FOREIGN KEY (assembly_id) REFERENCES assembly(assembly_id),
    FOREIGN KEY (component_id) REFERENCES component(component_id),
    FOREIGN KEY (approved_by) REFERENCES employee(employee_id)
);

-- Calibration Records
CREATE TABLE calibration (
    calibration_id BIGINT PRIMARY KEY,
    job_id BIGINT,
    instrument_id INT NOT NULL,
    calibration_date DATE NOT NULL,
    calibration_due_date DATE,
    performed_by INT,
    calibration_standard VARCHAR(100),
    calibration_result VARCHAR(30), -- Pass, Fail
    out_of_tolerance BIT DEFAULT 0,
    adjustment_made BIT DEFAULT 0,
    certificate_number VARCHAR(50),
    certificate_url VARCHAR(255),
    next_calibration_date DATE,
    remarks TEXT,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (instrument_id) REFERENCES instrument(instrument_id),
    FOREIGN KEY (performed_by) REFERENCES employee(employee_id)
);

-- ----------------------------------------------------------------------------
-- 3.7 SOP EXECUTION TRACKING
-- ----------------------------------------------------------------------------

-- SOP Execution (Job-level tracking)
CREATE TABLE sop_execution (
    execution_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    sop_id INT NOT NULL,
    assigned_to INT,
    started_date DATETIME,
    completed_date DATETIME,
    completion_pct DECIMAL(5,2) DEFAULT 0.00,
    is_completed BIT DEFAULT 0,
    completed_by INT,
    verified_by INT,
    verified_date DATETIME,
    remarks TEXT,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (sop_id) REFERENCES sop(sop_id),
    FOREIGN KEY (assigned_to) REFERENCES employee(employee_id),
    FOREIGN KEY (completed_by) REFERENCES employee(employee_id),
    FOREIGN KEY (verified_by) REFERENCES employee(employee_id)
);

-- SOP Step Execution (Checklist completion)
CREATE TABLE sop_step_execution (
    step_execution_id BIGINT PRIMARY KEY,
    execution_id BIGINT NOT NULL,
    step_id INT NOT NULL,
    is_completed BIT DEFAULT 0,
    completed_by INT,
    completed_date DATETIME,
    measurement_value VARCHAR(100), -- Actual measurement taken
    photo_url VARCHAR(255),
    remarks TEXT,
    FOREIGN KEY (execution_id) REFERENCES sop_execution(execution_id),
    FOREIGN KEY (step_id) REFERENCES sop_step(step_id),
    FOREIGN KEY (completed_by) REFERENCES employee(employee_id),
    UNIQUE (execution_id, step_id)
);

-- ----------------------------------------------------------------------------
-- 3.8 FAILURE INTELLIGENCE
-- ----------------------------------------------------------------------------

-- Failure Event (Historical Failures for MTBF/MTTR)
CREATE TABLE failure_event (
    failure_id BIGINT PRIMARY KEY,
    asset_id INT NOT NULL,
    component_id INT NOT NULL,
    failure_date_key INT NOT NULL,
    failure_timestamp DATETIME NOT NULL,
    operating_hours_at_failure INT,
    failure_mode VARCHAR(100),
    failure_type VARCHAR(50), -- Wear, Fatigue, Corrosion, Contamination, etc.
    severity VARCHAR(20), -- Minor, Moderate, Major, Critical
    environmental_condition VARCHAR(50), -- Normal, Harsh, Extreme
    is_repeat_failure BIT DEFAULT 0,
    previous_failure_id BIGINT,
    days_since_last_failure INT,
    downtime_hours DECIMAL(8,2),
    repair_cost DECIMAL(12,2),
    root_cause TEXT,
    corrective_action TEXT,
    reported_by INT,
    analyzed_by INT,
    analysis_date DATE,
    job_id BIGINT, -- Link to repair job
    predicted_failure_probability DECIMAL(5,4), -- ML model score
    FOREIGN KEY (asset_id) REFERENCES asset(asset_id),
    FOREIGN KEY (component_id) REFERENCES component(component_id),
    FOREIGN KEY (failure_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (previous_failure_id) REFERENCES failure_event(failure_id),
    FOREIGN KEY (reported_by) REFERENCES employee(employee_id),
    FOREIGN KEY (analyzed_by) REFERENCES employee(employee_id),
    FOREIGN KEY (job_id) REFERENCES job(job_id)
);

CREATE INDEX idx_failure_asset ON failure_event(asset_id);
CREATE INDEX idx_failure_component ON failure_event(component_id);
CREATE INDEX idx_failure_date ON failure_event(failure_date_key);

-- Component Failure Probability (ML/Statistical Model)
CREATE TABLE component_failure_probability (
    probability_id INT PRIMARY KEY,
    component_id INT NOT NULL,
    failure_mode VARCHAR(100),
    probability_score DECIMAL(5,4), -- 0.0000 to 1.0000
    confidence_interval DECIMAL(5,4),
    mtbf_hours INT,
    mttr_hours DECIMAL(6,2),
    sample_size INT,
    last_updated_date DATE,
    model_version VARCHAR(20),
    FOREIGN KEY (component_id) REFERENCES component(component_id),
    UNIQUE (component_id, failure_mode)
);

-- ----------------------------------------------------------------------------
-- 3.9 DISPATCH & CLOSURE
-- ----------------------------------------------------------------------------

-- Dispatch Record
CREATE TABLE dispatch (
    dispatch_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    dispatch_date DATE NOT NULL,
    dispatch_time TIME,
    dispatched_by INT,
    received_by_customer INT,
    transporter VARCHAR(100),
    vehicle_number VARCHAR(30),
    delivery_note_number VARCHAR(30),
    lr_number VARCHAR(30),
    e_way_bill_number VARCHAR(30),
    final_inspection_id BIGINT, -- Link to final QA
    operating_hours_at_dispatch INT,
    warranty_start_date DATE,
    warranty_end_date DATE,
    warranty_terms TEXT,
    customer_signature_url VARCHAR(255),
    photo_url VARCHAR(255),
    remarks TEXT,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (dispatched_by) REFERENCES employee(employee_id),
    FOREIGN KEY (final_inspection_id) REFERENCES inspection(inspection_id)
);

-- ============================================================================
-- SECTION 4: AUDIT & LOGGING
-- ============================================================================

-- Job Change Log (Audit Trail)
CREATE TABLE job_audit_log (
    audit_id BIGINT PRIMARY KEY,
    job_id BIGINT NOT NULL,
    changed_field VARCHAR(50),
    old_value TEXT,
    new_value TEXT,
    change_reason TEXT,
    changed_by INT NOT NULL,
    changed_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES job(job_id),
    FOREIGN KEY (changed_by) REFERENCES employee(employee_id)
);

-- System Activity Log
CREATE TABLE system_log (
    log_id BIGINT PRIMARY KEY,
    log_level VARCHAR(20), -- INFO, WARNING, ERROR, CRITICAL
    module VARCHAR(50), -- JOB, INVENTORY, COST, etc.
    event_type VARCHAR(50),
    event_description TEXT,
    user_id INT,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    execution_time_ms INT,
    error_message TEXT,
    stack_trace TEXT,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES employee(employee_id)
);

-- ============================================================================
-- END OF SCHEMA
-- ============================================================================

-- Performance indexes summary
-- Additional composite indexes for common queries
CREATE INDEX idx_job_asset_status ON job(asset_id, job_status);
CREATE INDEX idx_job_state_priority ON job(current_state_id, priority);
CREATE INDEX idx_state_log_job_state ON job_state_log(job_id, to_state_id);

-- ============================================================================
-- NOTES:
-- 1. All BIGINT primary keys support high transaction volumes
-- 2. Indexes created on foreign keys and frequently queried columns
-- 3. Default timestamps for audit purposes
-- 4. Flexible TEXT fields for detailed documentation
-- 5. Integration points with SAP (sap_order_number, sap_doc_number, etc.)
-- 6. Support for parallel tasks and rework loops
-- 7. Comprehensive cost tracking at granular level
-- 8. Quality control fully integrated
-- 9. Failure intelligence built-in for predictive analytics
-- 10. Ready for Power BI DirectQuery or Import mode
-- ============================================================================