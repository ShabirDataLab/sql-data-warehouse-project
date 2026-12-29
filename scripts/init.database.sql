/*
==========================================
Create Database and Schema
==========================================
Script Purpose:
    This script initializes the foundational database architecture for the 
    E-Commerce Data Warehouse by creating three dedicated schemas 
    following the Medallion architecture: 'bronze_ecommerce', 
    'silver_ecommerce', and 'gold_ecommerce'.
Warning
	Running this script will permanently drop the entire databases if they already exist. 
    All existing tables and data within them will be deleted. Proceed with 
    caution and ensure proper backups exist before executing.
*/

-- Create the datawarehouse database/schema
CREATE DATABASE IF NOT EXISTS bronze_ecommerce;
CREATE DATABASE IF NOT EXISTS silver_ecommerce;
CREATE DATABASE IF NOT EXISTS gold_ecommerce;
