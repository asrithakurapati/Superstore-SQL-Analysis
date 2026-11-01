
-- =====================================================
-- Project: Superstore SQL Analysis
-- File: 01_create_database.sql
-- Purpose: Create the database and required tables
-- =====================================================

CREATE DATABASE IF NOT EXISTS superstore_db;

USE superstore_db;

-- 1. Customers table
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    segment VARCHAR(30),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

-- 2. Products table
CREATE TABLE products (
    product_id VARCHAR(30) PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(50),
    sub_category VARCHAR(50)
);

-- 3. Orders table
CREATE TABLE orders (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    customer_id VARCHAR(20) NOT NULL,
    product_id VARCHAR(30) NOT NULL,
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(30),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,4),
    profit DECIMAL(10,2),
    region VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(50),

    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_orders_products
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- Verify table creation
SHOW TABLES;
