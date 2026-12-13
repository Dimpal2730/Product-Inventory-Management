-- ==========================================
-- Name       : Dimpal Lalit PAtil
-- Case Study : 1 - PRODUCT & INVENTORY MANAGEMENT
-- File       : DML (Data Manipulation Language)
-- Purpose    : INSERT, UPDATE, DELETE commands
-- Database   : MySQL 8.0
-- Date       : 12-Dec-2026
-- ==========================================
-- CASE STUDY 1: PRODUCT & INVENTORY MANAGEMENT
-- DML COMMANDS: INSERT, UPDATE, DELETE example
USE Ecommerce_DB;

-- Insert Categories
INSERT INTO Categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home Appliances'),
(4, 'Furniture');

-- Insert Suppliers
INSERT INTO Suppliers (supplier_id, supplier_name, city) VALUES
(101, 'ABC Suppliers', 'Pune'),
(102, 'XYZ Traders', 'Mumbai'),
(103, 'Global Distributors', 'Delhi'),
(104, 'Smart Sales', 'Nashik');

-- Insert Products
INSERT INTO Products
(product_id, product_name, category_id, supplier_id, price, product_status)
VALUES
(1, 'Laptop', 1, 101, 55000.00, 'Active'),
(2, 'Mobile', 1, 102, 25000.00, 'Active'),
(3, 'T-Shirt', 2, 103, 800.00, 'Active'),
(4, 'Washing Machine', 3, 104, 30000.00, 'Active'),
(5, 'Sofa', 4, 101, 45000.00, 'Active'),
(6, 'Headphones', 1, 102, 1500.00, 'Active');

-- Insert Inventory
INSERT INTO Inventory (inventory_id, product_id, stock_quantity) VALUES
(1, 1, 10),
(2, 2, 25),
(3, 3, 50),
(4, 4, 8),
(5, 5, 15),
(6, 6, 30);

-- Update Mobile price
UPDATE Products
SET price = 27000.00
WHERE product_id = 2;

-- Update Mobile stock
UPDATE Inventory
SET stock_quantity = 20
WHERE product_id = 2;

-- DELETE example (commented to preserve the sample data)
-- DELETE FROM Inventory WHERE product_id = 6;
-- DELETE FROM Products WHERE product_id = 6;

-- Display records
SELECT * FROM Categories;
SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Inventory;
