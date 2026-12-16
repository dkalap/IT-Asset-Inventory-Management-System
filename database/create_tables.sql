
-- ==========================================
-- Project: IT Asset & Inventory Management System
-- Database: it_asset_management
-- ==========================================

-- 1. Employees Table
CREATE TABLE Employees (
    employee_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    joining_date DATE
);

-- 2. Vendors Table
CREATE TABLE Vendors (
    vendor_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    vendor_name VARCHAR(100) NOT NULL,
    contact_number VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(50)
);

-- 3. Assets Table
CREATE TABLE Assets (
    asset_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    asset_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    brand VARCHAR(50),
    purchase_date DATE,
    asset_status VARCHAR(30) DEFAULT 'Available',
    vendor_id INT,
    CONSTRAINT fk_asset_vendor
    FOREIGN KEY (vendor_id) REFERENCES Vendors(vendor_id)
);

-- 4. Asset Allocation Table
CREATE TABLE Asset_Allocation (
    allocation_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    asset_id INT NOT NULL,
    employee_id INT NOT NULL,
    allocation_date DATE,
    return_date DATE,
    CONSTRAINT fk_allocation_asset
    FOREIGN KEY (asset_id) REFERENCES Assets(asset_id),
    CONSTRAINT fk_allocation_employee
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

-- 5. Maintenance Table
CREATE TABLE Maintenance (
    maintenance_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    asset_id INT NOT NULL,
    issue_description VARCHAR(255),
    reported_date DATE,
    repair_status VARCHAR(30) DEFAULT 'Pending',
    resolution_date DATE,
    CONSTRAINT fk_maintenance_asset
    FOREIGN KEY (asset_id) REFERENCES Assets(asset_id)
);
