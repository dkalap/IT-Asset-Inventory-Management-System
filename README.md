 💻 **IT Asset & Inventory Management System**

A PostgreSQL-based database project to manage IT assets, employee allocations, vendor information, and maintenance records using SQL.

<p align="center">   <img src="https://img.shields.io/badge/Database-PostgreSQL%2018-336791?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>   <img src="https://img.shields.io/badge/Tool-pgAdmin%204-2F6792?style=for-the-badge" alt="pgAdmin 4"/>   <img src="https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge" alt="SQL"/> </p>

**📌 Project Overview**

The IT Asset & Inventory Management System is a database management project developed using PostgreSQL.

It is designed to organize company IT inventory information, including employees, vendors, assets, asset allocations, and maintenance records.

The project demonstrates practical SQL skills through database design, data management, filtering, sorting, grouping, joins, and subqueries.

**🎯 Project Objectives** :

Maintain employee and vendor information.

Track company IT assets and their availability.

Record assets allocated to employees.

Maintain asset repair and maintenance details.

Retrieve useful inventory information using SQL queries.


**🛠️ Technologies Used**

Database: PostgreSQL 18

Database Management Tool: pgAdmin 4

Language: SQL

**Database Relationships:**

i) One vendor can supply multiple assets.

ii) One employee can receive multiple assets over time.

iii) Each asset can have allocation records.

iv) One asset can have multiple maintenance records.

⚙️ **How to Run the Project**

1. Install PostgreSQL and pgAdmin 4.

2. Create a database named it_asset_management.

3. Open the Query Tool connected to that database.

4. Execute database/create_tables.sql to create all five tables.

5. Execute database/insert_data.sql to insert the sample records.

6. Execute the queries from queries/support_queries.sql to retrieve and analyze the data.
