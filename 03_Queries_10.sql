-- CASE STUDY 1: PRODUCT & INVENTORY MANAGEMENT
-- 10 SQL PRACTICAL QUESTIONS AND SOLUTIONS
USE Ecommerce_DB;

-- Q1. Display all product details.
SELECT * FROM Products;

-- Q2. Display products having price greater than 1000.
SELECT * FROM Products
WHERE price > 1000;

-- Q3. Find the total number of products.
SELECT COUNT(*) AS Total_Products
FROM Products;

-- Q4. Display products in ascending order of price.
SELECT * FROM Products
ORDER BY price ASC;

-- Q5. Find the average product price.
SELECT AVG(price) AS Average_Price
FROM Products;

-- Q6. Display product names with their category names.
SELECT p.product_name, c.category_name
FROM Products AS p
INNER JOIN Categories AS c
    ON p.category_id = c.category_id;

-- Q7. Find the total number of products in each category.
SELECT c.category_name,
       COUNT(p.product_id) AS Total_Products
FROM Categories AS c
LEFT JOIN Products AS p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

-- Q8. Display products with stock quantity greater than 15.
SELECT p.product_name, i.stock_quantity
FROM Products AS p
INNER JOIN Inventory AS i
    ON p.product_id = i.product_id
WHERE i.stock_quantity > 15;

-- Q9. Display products having stock quantity less than 15.
SELECT p.product_name, i.stock_quantity
FROM Products AS p
INNER JOIN Inventory AS i
    ON p.product_id = i.product_id
WHERE i.stock_quantity < 15;

-- Q10. Find the most expensive product.
SELECT *
FROM Products
WHERE price = (SELECT MAX(price) FROM Products);
