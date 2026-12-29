# sql-data-warehouse-project
Building a data warehouse with MYSQL Server, including ETL Processes, data modelling, and Analytics

### Project Overview
This project focuses on designing and building a relational data warehouse using MySQL Server to consolidate, clean, and structure e-commerce data for a Nairobi-based online retailer specializing in electronics, home goods, fashion, and beauty (priced in KES).
Following an ELT (Extract, Load, Transform) and Medallion-style workflow, raw CSV extracts are ingested into unconstrained staging tables (Bronze layer) and transformed via automated SQL scripts and stored procedures into clean, normalized, and relationship-enforced production tables (Silver/Gold layer).

### Project Objectives

**Build an Automated Cleaning Pipeline
**Establish Relational Data Integrity
**Deliver Analytics-Ready Data


### Data Architecture & Specifications

** Data Sources

--Format: Three flat CSV extracts (customers, orders, and products) representing transactional and master retail data.
--Domain: Retail catalog spanning Electronics, Home Goods, Fashion, and Beauty, with all monetary figures denominated in Kenyan Shillings (KES).

**Data Quality & Transformation Rules: Raw data is loaded into VARCHAR (255) staging tables (stg_customers, stg_orders, stg_products) before undergoing programmatic cleaning.

** Data Integration & Schema Design
-- The cleaned tables follow a relational structure centered on order transactions
-- customers (1) → (Many) orders (linked via customer_id)
-- products (1) → (Many) orders (linked via product_id)
-- Orphan records are audited and resolved prior to applying PRIMARY KEY and FOREIGN KEY constraints.

** Project Scope
-- In Scope: Database schema design, raw data ingestion into staging tables, SQL data profiling, automated transformation logic via MySQL Stored Procedures, and referential integrity enforcement.
-- Out of Scope: Live API ingestion, front-end web application development, and real-time streaming pipelines.

** License
-- This project is licensed under the MIT License 


### About Me
-- Aspiring Data Engineer passionate about building clean, scalable data pipelines and turning messy real-world datasets into reliable, analytics-ready systems using SQL and Python.
