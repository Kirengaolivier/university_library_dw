Database Setup Instructions

# Library Data Warehouse – Database Setup Guide

This folder contains all SQL scripts required to create and populate the
Library Data Warehouse used in the Data Mining & Data Warehousing Formative Assessment.


## Folder Contents

03_Database_Files/
├── 01_create_database.sql
├── 02_create_staging_tables.sql
├── 03_create_dimension_tables.sql
├── 04_create_fact_tables.sql
├── 05_create_indexes.sql
├── sample_data.sql
└── README.md


## Requirements

- MySQL Server (8.0 or later recommended)
- phpMyAdmin or MySQL Workbench


## Database Setup Steps

Follow the steps below **in order** to correctly set up the database.

### Step 1: Create the Database
Run:


01_create_database.sql


This script creates the main data warehouse database.


### Step 2: Create Staging Tables
Run:


02_create_staging_tables.sql


These tables temporarily store raw data before transformation.


### Step 3: Create Dimension Tables
Run:


03_create_dimension_tables.sql


Creates dimension tables such as:
- Time
- Student
- Department
- Resource
- Room


### Step 4: Create Fact Table
Run:


04_create_fact_tables.sql


Creates the central fact table used for analytics.


### Step 5: Create Indexes
Run:


05_create_indexes.sql


Indexes are added to improve query performance.


### Step 6: Insert Sample Data
Run:


sample_data.sql


This script inserts sample records into dimension and fact tables to support
testing, OLAP queries, and dashboard development.


## Verification

After running all scripts:
- Check table relationships using phpMyAdmin Designer
- Run SELECT queries to confirm data insertion
- Use the data for ETL, analytics, and dashboards


## Security Notes

- Access to the database is controlled using Role-Based Access Control (RBAC)
- Sensitive fields are masked in analytical views
- Backup and recovery procedures are documented separately

## Conclusion

Following these steps will result in a fully functional Library Data Warehouse
ready for ETL processing, analytics, reporting, and visualization.