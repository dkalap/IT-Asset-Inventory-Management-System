-- Database: PostgreSQL
-- Description: SQL queries for IT asset management

-- Q1. Display all employees in the IT department.

SELECT *
FROM Employees
WHERE department = 'IT';


-- Q2. Find all available laptops.

SELECT *
FROM Assets
WHERE category = 'Laptop'
AND asset_status = 'Available';


-- Q3. Display all assets by purchase date (newest first).

SELECT *
FROM Assets
ORDER BY purchase_date DESC;


-- Q4. Count the total number of assets in each category.

SELECT category, COUNT(*) AS total_assets
FROM Assets
GROUP BY category;


-- Q5. Display assets with their vendor names.

SELECT
    a.asset_id,
    a.asset_name,
    a.category,
    a.asset_status,
    v.vendor_name
FROM Assets a
INNER JOIN Vendors v
ON a.vendor_id = v.vendor_id;


-- Q6. Display employee names with their allocated assets.

SELECT
    e.employee_name,
    a.asset_name,
    aa.allocation_date
FROM Asset_Allocation aa
INNER JOIN Employees e
ON aa.employee_id = e.employee_id
INNER JOIN Assets a
ON aa.asset_id = a.asset_id;


-- Q7. Find assets that are currently under maintenance.

SELECT *
FROM Assets
WHERE asset_status = 'Under Maintenance';


-- Q8. Display pending maintenance requests.

SELECT *
FROM Maintenance
WHERE repair_status = 'Pending';


-- Q9. Count assets based on their current status.

SELECT asset_status, COUNT(*) AS total_assets
FROM Assets
GROUP BY asset_status;


-- Q10. Display assets that have never been allocated.

SELECT *
FROM Assets
WHERE asset_id NOT IN (
    SELECT asset_id
    FROM Asset_Allocation
);


-- Q11. Find employees who have not received any assets.

SELECT *
FROM Employees
WHERE employee_id NOT IN (
    SELECT employee_id
    FROM Asset_Allocation
);


-- Q12. Display maintenance details with asset names.

SELECT
    m.maintenance_id,
    a.asset_name,
    m.issue_description,
    m.repair_status,
    m.reported_date
FROM Maintenance m
INNER JOIN Assets a
ON m.asset_id = a.asset_id;


-- Q13. Find the total number of employees.

SELECT COUNT(*) AS total_employees
FROM Employees;


-- Q14. Find the total number of assets.

SELECT COUNT(*) AS total_assets
FROM Assets;


-- Q15. Display assets purchased after 1 January 2025.

SELECT *
FROM Assets
WHERE purchase_date > '2025-01-01';
