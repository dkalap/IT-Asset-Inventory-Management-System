
-- ==========================================
-- Project: IT Asset & Inventory Management System
-- Description: Insert sample records
-- Total: 25 records across 5 tables
-- ==========================================

-- 1. Employees (6 records)
INSERT INTO Employees
(employee_name, department, email, joining_date)
VALUES
('Priya Sharma', 'HR', 'priya@gmail.com', '2025-01-10'),
('Rahul Patil', 'IT', 'rahul@gmail.com', '2024-06-15'),
('Amit Shah', 'Finance', 'amit@gmail.com', '2025-03-20'),
('Sneha More', 'Sales', 'sneha@gmail.com', '2024-09-12'),
('Neha Joshi', 'IT', 'neha@gmail.com', '2025-07-01'),
('Rohan Mehta', 'HR', 'rohan@gmail.com', '2025-08-05');


-- 2. Vendors (4 records)
INSERT INTO Vendors
(vendor_name, contact_number, email, city)
VALUES
('Dell Technologies', '9876543210', 'dell@gmail.com', 'Mumbai'),
('HP India', '9876543211', 'hp@gmail.com', 'Pune'),
('Lenovo India', '9876543212', 'lenovo@gmail.com', 'Mumbai'),
('Logitech India', '9876543213', 'logitech@gmail.com', 'Thane');


-- 3. Assets (8 records)
INSERT INTO Assets
(asset_name, category, brand, purchase_date, asset_status, vendor_id)
VALUES
('Dell Latitude 5420', 'Laptop', 'Dell', '2024-01-15', 'Assigned', 1),
('HP EliteBook 840', 'Laptop', 'HP', '2025-03-10', 'Available', 2),
('Lenovo ThinkCentre', 'Desktop', 'Lenovo', '2023-11-20', 'Assigned', 3),
('HP Monitor 24 inch', 'Monitor', 'HP', '2025-05-12', 'Available', 2),
('Logitech Keyboard', 'Keyboard', 'Logitech', '2025-06-18', 'Available', 4),
('Dell Wireless Mouse', 'Mouse', 'Dell', '2024-08-22', 'Assigned', 1),
('HP Laser Printer', 'Printer', 'HP', '2023-09-05', 'Under Maintenance', 2),
('Dell Inspiron Laptop', 'Laptop', 'Dell', '2022-12-10', 'Damaged', 1);


-- 4. Asset Allocation (3 records)
INSERT INTO Asset_Allocation
(asset_id, employee_id, allocation_date, return_date)
VALUES
(1, 1, '2024-02-01', NULL),
(3, 2, '2024-01-10', NULL),
(6, 3, '2024-09-01', NULL);


-- 5. Maintenance (4 records)
INSERT INTO Maintenance
(asset_id, issue_description, reported_date, repair_status, resolution_date)
VALUES
(7, 'Printer paper jam issue', '2026-12-10', 'Pending', NULL),
(8, 'Laptop screen not working', '2026-12-11', 'Pending', NULL),
(1, 'Battery backup issue', '2026-11-20', 'Completed', '2026-11-22'),
(3, 'System running slowly', '2026-12-01', 'Completed', '2026-12-03');
