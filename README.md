IT Asset & Inventory Management System

Project Overview

The IT Asset & Inventory Management System is a database management project developed using PostgreSQL. It helps an organization maintain and manage its IT assets, employee information, vendors, asset allocations, and maintenance records.

The project focuses on organizing IT inventory data and retrieving useful information through SQL queries.

Objectives

Maintain employee and vendor information.

Track company IT assets and their current status.

Record asset allocation to employees.

Maintain asset repair and maintenance records.

Retrieve inventory information using SQL queries.

Technologies Used

Database: PostgreSQL 18

Database Management Tool: pgAdmin 4

Language: SQL

Database Relationships

One vendor can supply multiple assets.

One employee can receive multiple assets over time.

Each asset can have allocation records.

One asset can have multiple maintenance records.

How to Run the Project

Install PostgreSQL and pgAdmin 4.

Create a database named it_asset_management.

Open the Query Tool connected to that database.

Execute database/create_tables.sql to create all five tables.

Execute database/insert_data.sql to insert the sample records.

Execute the queries from queries/support_queries.sql to retrieve and analyze the data.