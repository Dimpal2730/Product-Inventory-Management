-- ==========================================
-- Name       :Dimpal Lalit Patil
-- Case Study : 1 - PRODUCT & INVENTORY MANAGEMENT
-- File       : DDL
-- Purpose    : INSERT, UPDATE, DELETE commands
-- Database   : MySQL 8.0
-- Date       : 12-Dec-2026
-- ==========================================
-- CASE STUDY 1: PRODUCT & INVENTORY MANAGEMENT
CREATE DATABASE IF NOT EXISTS Ecommerce_DB;
USE Ecommerce_DB;

-- Create Categories table
CREATE TABLE IF NOT EXISTS Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

-- Create Suppliers table
CREATE TABLE IF NOT EXISTS Suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    city VARCHAR(50)
);

-- Create Products table
CREATE TABLE IF NOT EXISTS Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    supplier_id INT,
    price DECIMAL(10,2),
    product_status VARCHAR(20),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

-- Create Inventory table
CREATE TABLE IF NOT EXISTS Inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- ALTER command example
ALTER TABLE Products
ADD COLUMN IF NOT EXISTS product_status_temp VARCHAR(20);

-- Remove the temporary demonstration column
ALTER TABLE Products
DROP COLUMN product_status_temp;

-- View table structures
DESC Categories;
DESC Suppliers;
DESC Products;
DESC Inventory;
