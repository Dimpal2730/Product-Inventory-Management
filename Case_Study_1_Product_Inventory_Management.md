# Case Study 1: Product & Inventory Management System

## 1. Introduction to the Domain

E-Commerce is the domain in which businesses sell products through online platforms. An e-commerce company needs to manage product details, product categories, suppliers, prices and available stock. A relational database helps store this information consistently, reduces duplication and supports quick business reports.

## 2. Case Study Description & Business Requirements

An online retail company wants to maintain its product catalogue and inventory using a MySQL database.

**Business requirements:**
1. Store product category details.
2. Store supplier details such as supplier name and city.
3. Maintain product names, category, supplier, price and product status.
4. Track the available stock quantity for each product.
5. Generate reports such as category-wise product count, average product price, expensive products and low-stock products.

## 3. Database Schema & Table Structure

| Table | Primary Key | Foreign Keys | Description |
|---|---|---|---|
| Categories | category_id | - | Stores product categories |
| Suppliers | supplier_id | - | Stores supplier details |
| Products | product_id | category_id → Categories, supplier_id → Suppliers | Stores product catalogue and price |
| Inventory | inventory_id | product_id → Products | Stores available stock quantity |

**Relationships:** One category can have many products. One supplier can supply many products. Each product has one inventory record in this sample case study.

## 4. DDL Commands (CREATE, ALTER, DROP)

```sql
-- =====================================================
-- Case Study 1: Product & Inventory Management
-- File: 01_DDL.sql
-- Database: MySQL 8.x
-- =====================================================

CREATE DATABASE IF NOT EXISTS Ecommerce_DB;
USE Ecommerce_DB;

-- Product categories
CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

-- Suppliers
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);

-- Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

-- Inventory
CREATE TABLE Inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    stock_quantity INT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- ALTER example: add product status column
ALTER TABLE Products
ADD COLUMN product_status VARCHAR(20) NOT NULL DEFAULT 'Active';

-- ALTER example: change supplier city column size
ALTER TABLE Suppliers
MODIFY COLUMN city VARCHAR(80);

-- DROP example: create and remove a temporary table
CREATE TABLE temp_demo (
    id INT PRIMARY KEY
);

DROP TABLE temp_demo;

-- Check table structures
SHOW TABLES;
DESC Categories;
DESC Suppliers;
DESC Products;
DESC Inventory;
```

**Note:** Run this DDL script once when creating the database for the first time. The `CREATE TABLE` statements are not intended to be rerun over existing tables.

## 5. DML Commands (INSERT, UPDATE, DELETE)

```sql
-- =====================================================
-- Case Study 1: File 02_DML.sql
-- =====================================================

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

-- UPDATE example: update Mobile price
UPDATE Products
SET price = 27000.00
WHERE product_id = 2;

-- UPDATE example: update Mobile stock
UPDATE Inventory
SET stock_quantity = 20
WHERE product_id = 2;

-- DELETE example: insert and then delete a temporary supplier
INSERT INTO Suppliers (supplier_id, supplier_name, city)
VALUES (999, 'Temporary Supplier', 'Pune');

DELETE FROM Suppliers
WHERE supplier_id = 999;

-- Display inserted records
SELECT * FROM Categories;
SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Inventory;
```

**Note:** Run the DML script once on a fresh database. Running it again will cause duplicate primary-key errors.

## 6. SQL Questions, Solutions & Outputs

*Capture your actual MySQL Workbench output for each query and add the screenshots in the `screenshots/` folder.*

```sql
-- =====================================================
-- Case Study 1: File 03_Queries_10.sql
-- 10 Practical Questions
-- =====================================================

USE Ecommerce_DB;

-- Q1. Display all product details.
SELECT * FROM Products;

-- Q2. Display products having price greater than 1000.
SELECT *
FROM Products
WHERE price > 1000;

-- Q3. Find the total number of products.
SELECT COUNT(*) AS total_products
FROM Products;

-- Q4. Display products in ascending order of price.
SELECT *
FROM Products
ORDER BY price ASC;

-- Q5. Find the average product price.
SELECT AVG(price) AS average_product_price
FROM Products;

-- Q6. Display product names along with their category names.
SELECT p.product_name, c.category_name
FROM Products p
JOIN Categories c
    ON p.category_id = c.category_id;

-- Q7. Find the total number of products in each category.
SELECT c.category_name,
       COUNT(p.product_id) AS total_products
FROM Categories c
LEFT JOIN Products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

-- Q8. Display products having stock quantity greater than 15.
SELECT p.product_name, i.stock_quantity
FROM Products p
JOIN Inventory i
    ON p.product_id = i.product_id
WHERE i.stock_quantity > 15;

-- Q9. Display products having stock quantity less than 15.
SELECT p.product_name, i.stock_quantity
FROM Products p
JOIN Inventory i
    ON p.product_id = i.product_id
WHERE i.stock_quantity < 15;

-- Q10. Find the most expensive product.
SELECT *
FROM Products
WHERE price = (SELECT MAX(price) FROM Products);
```

### Output Screenshots

Save the screenshots captured from MySQL Workbench using these names:

- **Q1:** `screenshots/q1.png`
- **Q2:** `screenshots/q2.png`
- **Q3:** `screenshots/q3.png`
- **Q4:** `screenshots/q4.png`
- **Q5:** `screenshots/q5.png`
- **Q6:** `screenshots/q6.png`
- **Q7:** `screenshots/q7.png`
- **Q8:** `screenshots/q8.png`
- **Q9:** `screenshots/q9.png`
- **Q10:** `screenshots/q10.png`

### Expected Output Summary

The sample data contains 4 categories, 4 suppliers, 6 products and 6 inventory records. After the UPDATE commands, the Mobile price is ₹27,000 and its stock quantity is 20.

| Query | Expected result |
|---|---|
| Q3 – Total products | 6 |
| Q5 – Average product price | ₹26,550.00 |
| Q7 – Category-wise count | Electronics: 3; Clothing: 1; Home Appliances: 1; Furniture: 1 |
| Q9 – Stock below 15 | Laptop: 10; Washing Machine: 8 |
| Q10 – Most expensive product | Laptop – ₹55,000 |

*The expected results above are a guide. Attach genuine screenshots of the query outputs from your own MySQL Workbench execution.*

## 7. Conclusion

This case study demonstrates how SQL can be used to manage products, categories, suppliers and inventory in an E-Commerce business. DDL commands create and modify database tables, DML commands insert, update and delete records, and SQL queries retrieve and analyze product and stock information. The database helps the business monitor product prices, category-wise products and low-stock items.
