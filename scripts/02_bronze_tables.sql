/*
===============================================================================
Create Bronze Staging Tables
===============================================================================
Script Purpose:
    This script creates the raw staging tables ('stg_customers', 'stg_orders', 
    and 'stg_products') inside the 'bronze_ecommerce' schema. All columns are 
    defined as VARCHAR(255) without constraints to ingest raw CSV data safely 
    prior to cleaning and type conversion.

WARNING:
    Running this script will drop and recreate the staging tables, deleting 
    any raw data currently loaded inside them.
===============================================================================
*/

USE bronze_ecommerce;

-- 1. Customers Staging Table
DROP TABLE IF EXISTS stg_customers;
CREATE TABLE stg_customers (
    customer_id VARCHAR(255),
    full_name VARCHAR(255),
    gender VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(255),
    city VARCHAR(255),
    signup_date VARCHAR(255),
    age VARCHAR(255)
);

-- 2. Orders Staging Table
DROP TABLE IF EXISTS stg_orders;
CREATE TABLE stg_orders (
    order_id VARCHAR(255),
    order_date VARCHAR(255),
    customer_id VARCHAR(255),
    product_id VARCHAR(255),
    quantity VARCHAR(255),
    unit_price VARCHAR(255),
    discount_pct VARCHAR(255),
    shipping_fee VARCHAR(255),
    payment_method VARCHAR(255),
    order_status VARCHAR(255),
    sales_channel VARCHAR(255),
    delivery_date VARCHAR(255),
    customer_rating VARCHAR(255)
);

-- 3. Products Staging Table
DROP TABLE IF EXISTS stg_products;
CREATE TABLE stg_products (
    product_id VARCHAR(255),
    product_name VARCHAR(255),
    category VARCHAR(255),
    brand VARCHAR(255),
    cost_price VARCHAR(255),
    list_price VARCHAR(255),
    stock_qty VARCHAR(255),
    is_active VARCHAR(255)
);
