
📦 Product & Inventory Management
E-Commerce · SQL Case Study 1

👩‍🎓 Student Details
	
Name:Dimpal lalit patil

Subject:SQL

Submission Date	15 December 2026


📖 Introduction
Product and Inventory Management is an important part of an e-commerce business. It involves maintaining product details, organizing products into categories, storing supplier information and tracking available stock. A relational database helps store this information in an organized way and makes it easier to retrieve product and inventory reports.

This case study uses MySQL to create and manage an e-commerce database for product and inventory operations.
🎯 Case Study Description & Business Requirements
- ✅ Store product categories and their details.
- ✅ Maintain supplier names and city information.
- ✅ Store product names, prices, categories and supplier references.
- ✅ Track the available stock quantity for each product.
- ✅ Retrieve product, supplier, category and stock information using SQL queries.
- ✅ Identify products based on price and stock quantity.
🗂️ Database Schema
Database Name: Ecommerce_DB
📋 Table	🔑 Primary Key	🔗 Foreign Key	📝 Description
Categories	category_id	—	Stores product category names.
Suppliers	supplier_id	—	Stores supplier names and cities.
Products	product_id	category_id → Categories, supplier_id → Suppliers	Stores product details and price.
Inventory	inventory_id	product_id → Products	Stores available stock quantity.


🔗 Relationships
- One category can contain many products (1 : N).
- One supplier can supply many products (1 : N).
- Each product is associated with a category and a supplier.
- Inventory records are linked to products through product_id.
📊 Sample Data

The database contains sample records for the following tables:
Table	Stored Information
Categories	Category ID and category name
Suppliers	Supplier ID, supplier name and city
Products	Product ID, product name, category, supplier and price
Inventory	Inventory ID, product ID and stock quantity


📁 Repository Files
📄 File	🎯 Purpose
[01_DDL.sql](01_DDL.sql)	Creates the database and tables with primary-key and foreign-key constraints.
[02_DML.sql](02_DML.sql)	Inserts sample records and performs data modifications.
[03_Queries_10.sql](03_Queries_10.sql)	Contains 10 SQL practical questions with solutions.
Screenshots/	Stores screenshots of query execution and outputs.


❓ 10 SQL Practical Questions
#	Question
Q1	Display all product details.

Q2	Display products having price greater than 1000
.
Q3	Find the total number of products.

Q4	Display products in ascending order of price.

Q5	Find the average product price.

Q6	Display product names with their category names.

Q7	Find the total number of products in each category.

Q8	Display products with stock quantity greater than 15.

Q9	Display products having stock quantity less than 15.

Q10	Find the most expensive product.


🧠 SQL Concepts Covered

SELECT · WHERE · COUNT() · ORDER BY · AVG() · INNER JOIN · LEFT JOIN · GROUP BY · MAX() · Subquery · PRIMARY KEY · FOREIGN KEY
▶️ How to Run

1. 🖥️ Open MySQL Workbench and connect to your MySQL server.

2. 🏗️ Open and execute 01_DDL.sql to create the database and tables.

3. 📥 Open and execute 02_DML.sql to insert the sample records.

4. 🔍 Open 03_Queries_10.sql and execute the questions one by one using Ctrl + Enter.

5. 📸 Check the Result Grid and save screenshots of each query output in the Screenshots/ folder.
⚠️ Execute the files in this order: DDL → DML → Queries. Run the DML file only once on a fresh database to avoid duplicate primary-key errors.


🏁 Conclusion

This case study demonstrates how MySQL can be used to create and manage a basic e-commerce product and inventory database. It covers table creation, relationships, data insertion, data modification, joins, filtering, sorting and aggregate functions. The ten SQL queries help retrieve product details, compare prices, analyze products by category and check stock availability.
⭐ Thank you for visiting this repository! ⭐


Project: Product & Inventory Management

Domain: E-Commerce

Technology: MySQL
