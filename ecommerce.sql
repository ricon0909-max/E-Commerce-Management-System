-- ============================================================
-- SQL ASSIGNMENT PROJECT: E-COMMERCE MANAGEMENT SYSTEM
-- ============================================================
-- Written for MySQL / MariaDB (works in phpMyAdmin, MySQL
-- Workbench, XAMPP, or the mysql command-line client).
-- Every section is heavily commented so a beginner can follow
-- the logic without needing outside notes.
-- ============================================================


-- ============================================================
-- PART 1 — DATABASE CREATION
-- ============================================================

-- Delete the database first if you are re-running this script
-- during practice, so you always start from a clean state.
DROP DATABASE IF EXISTS ecommerce_db;

-- Create the database.
CREATE DATABASE ecommerce_db;

-- Tell MySQL that every command below should run inside
-- ecommerce_db (instead of typing ecommerce_db.table_name
-- every time).
USE ecommerce_db;


-- ------------------------------------------------------------
-- TABLE 1: Customers
-- ------------------------------------------------------------
-- customer_id  -> unique number identifying each customer (Primary Key)
-- name         -> customer's full name, cannot be empty (NOT NULL)
-- email        -> must be different for every customer (UNIQUE)
-- phone        -> stored as text (VARCHAR), not a number, because
--                 phone numbers can start with 0 and are never
--                 used in math
-- city         -> customer's city
-- ------------------------------------------------------------
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE,
    phone       VARCHAR(20),
    city        VARCHAR(50)
);


-- ------------------------------------------------------------
-- TABLE 2: Categories
-- ------------------------------------------------------------
-- category_id   -> unique number for each category (Primary Key)
-- category_name -> e.g. Electronics, Fashion, Grocery
-- ------------------------------------------------------------
CREATE TABLE Categories (
    category_id   INT PRIMARY KEY,
    category_name VARCHAR(50)
);


-- ------------------------------------------------------------
-- TABLE 3: Products
-- ------------------------------------------------------------
-- product_id    -> unique number for each product (Primary Key)
-- product_name  -> name of the product
-- price         -> DECIMAL(10,2) means up to 10 digits total,
--                 2 of them after the decimal point. This is the
--                 correct type for money (never use FLOAT for
--                 currency — it can round incorrectly)
-- stock         -> how many units are left in inventory
-- category_id   -> FOREIGN KEY that points to Categories.category_id
--                 This links every product to exactly one category
-- ------------------------------------------------------------
CREATE TABLE Products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100),
    price        DECIMAL(10,2),
    stock        INT,
    category_id  INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);


-- ------------------------------------------------------------
-- TABLE 4: Orders
-- ------------------------------------------------------------
-- order_id      -> unique number for each order (Primary Key)
-- customer_id   -> FOREIGN KEY that points to Customers.customer_id
--                 This links every order to the customer who placed it
-- order_date    -> the date the order was placed
-- total_amount  -> total value of that order
-- ------------------------------------------------------------
CREATE TABLE Orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT,
    order_date   DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


-- ============================================================
-- PART 2 — INSERT DATA
-- ============================================================
-- Tables must be filled in an order that respects the Foreign
-- Keys: Categories and Customers first (nothing depends on
-- them), then Products (depends on Categories), then Orders
-- (depends on Customers).
-- ============================================================

-- 5 Categories
INSERT INTO Categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Fashion'),
(3, 'Grocery'),
(4, 'Books'),
(5, 'Home & Living');

-- 5 Customers
INSERT INTO Customers (customer_id, name, email, phone, city) VALUES
(1, 'Ayesha Rahman',    'ayesha.rahman@email.com',  '01711111111', 'Dhaka'),
(2, 'Bashir Ahmed',     'bashir.ahmed@email.com',   '01722222222', 'Chittagong'),
(3, 'Chaity Islam',     'chaity.islam@email.com',   '01733333333', 'Dhaka'),
(4, 'Delwar Hossain',   'delwar.hossain@email.com', '01744444444', 'Sylhet'),
(5, 'Anika Tabassum',   'anika.tabassum@email.com', '01755555555', 'Dhaka');

-- 10 Products (category_id must already exist in Categories)
INSERT INTO Products (product_id, product_name, price, stock, category_id) VALUES
(1,  'Smartphone X10',           25000.00, 15, 1),  -- Electronics
(2,  'Laptop Pro 15',            75000.00, 8,  1),  -- Electronics
(3,  'Wireless Earbuds',         3500.00,  40, 1),  -- Electronics
(4,  "Men's Casual Shirt",       1200.00,  25, 2),  -- Fashion
(5,  "Women's Handbag",          2800.00,  12, 2),  -- Fashion
(6,  'Running Shoes',            4500.00,  20, 2),  -- Fashion
(7,  'Basmati Rice 5kg',         650.00,   100,3),  -- Grocery
(8,  'Cooking Oil 5L',           950.00,   60, 3),  -- Grocery
(9,  'Programming Book: SQL Basics', 850.00, 30, 4),-- Books
(10, 'Table Lamp',               1500.00,  18, 5);  -- Home & Living

-- 8 Orders (customer_id must already exist in Customers)
INSERT INTO Orders (order_id, customer_id, order_date, total_amount) VALUES
(1, 1, '2025-01-05', 28500.00),
(2, 2, '2025-01-10', 75000.00),
(3, 1, '2025-01-15', 1200.00),
(4, 3, '2025-01-20', 4500.00),
(5, 4, '2025-02-01', 1600.00),
(6, 5, '2025-02-05', 2800.00),
(7, 2, '2025-02-10', 850.00),
(8, 3, '2025-02-15', 1500.00);


-- ============================================================
-- PART 3 — UPDATE
-- ============================================================

-- Update the price of "Laptop Pro 15" (a price drop / correction)
UPDATE Products
SET price = 72000.00
WHERE product_name = 'Laptop Pro 15';

-- Update a customer's city (e.g. Delwar has moved from Sylhet to Dhaka)
UPDATE Customers
SET city = 'Dhaka'
WHERE customer_id = 4;

-- Update product stock after selling 3 units of "Smartphone X10"
-- stock = stock - 3 means "take the current stock value and
-- subtract 3 from it", which is the standard way to reduce
-- inventory after a sale.
UPDATE Products
SET stock = stock - 3
WHERE product_id = 1;


-- ============================================================
-- PART 4 — DELETE
-- ============================================================
-- IMPORTANT BEGINNER NOTE:
-- Because Orders has a FOREIGN KEY pointing to Customers, MySQL
-- will REFUSE to delete a customer who still has rows in Orders
-- (this protects your data from becoming inconsistent). Customer
-- 5 (Anika Tabassum) has order_id 6, so we must delete that
-- order first before we can delete the customer. This is a very
-- common real-world pattern: delete "child" rows before the
-- "parent" row.
-- ============================================================

-- Step 1: delete the order that belongs to the customer we want to remove
DELETE FROM Orders
WHERE customer_id = 5;

-- Step 2: now it is safe to delete the customer
DELETE FROM Customers
WHERE customer_id = 5;

-- Delete one product (Table Lamp). No other table references
-- products directly in this schema, so this delete is safe on
-- its own.
DELETE FROM Products
WHERE product_id = 10;


-- ============================================================
-- PART 5 — BASIC QUERIES
-- ============================================================

-- 1. Show all customers
SELECT * FROM Customers;

-- 2. Show all products
SELECT * FROM Products;

-- 3. Show products whose price is greater than 1000
SELECT * FROM Products
WHERE price > 1000;

-- 4. Show products whose stock is less than 10
SELECT * FROM Products
WHERE stock < 10;

-- 5. Show customers from Dhaka
SELECT * FROM Customers
WHERE city = 'Dhaka';

-- 6. Sort products by price (highest to lowest) -> DESC = descending
SELECT * FROM Products
ORDER BY price DESC;

-- 7. Sort customers alphabetically by name -> ASC = ascending (default)
SELECT * FROM Customers
ORDER BY name ASC;

-- 8. Show the first 5 products -> LIMIT restricts the number of rows returned
SELECT * FROM Products
LIMIT 5;

-- 9. Count total customers -> COUNT(*) counts the number of rows
SELECT COUNT(*) AS total_customers
FROM Customers;

-- 10. Calculate the average product price -> AVG() computes the mean
SELECT AVG(price) AS average_product_price
FROM Products;


-- ============================================================
-- PART 6 — AGGREGATE FUNCTIONS
-- ============================================================
-- Aggregate functions take many rows and return one summary value.

-- Maximum product price
SELECT MAX(price) AS max_price FROM Products;

-- Minimum product price
SELECT MIN(price) AS min_price FROM Products;

-- Total stock across all products -> SUM() adds up a column
SELECT SUM(stock) AS total_stock FROM Products;

-- Average stock across all products
SELECT AVG(stock) AS average_stock FROM Products;

-- Total number of orders
SELECT COUNT(*) AS total_orders FROM Orders;


-- ============================================================
-- PART 7 — JOIN QUERIES
-- ============================================================
-- JOIN combines rows from two tables that share a related column
-- (usually a Primary Key in one table matching a Foreign Key in
-- another). INNER JOIN only returns rows that have a match in
-- both tables.

-- 1. Show customer name and their orders
SELECT
    c.name          AS customer_name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id;

-- 2. Show product name with category name
SELECT
    p.product_name,
    cat.category_name
FROM Products p
INNER JOIN Categories cat
    ON p.category_id = cat.category_id;

-- 3. Show order details with customer name
SELECT
    o.order_id,
    o.order_date,
    o.total_amount,
    c.name AS customer_name
FROM Orders o
INNER JOIN Customers c
    ON o.customer_id = c.customer_id;


-- ============================================================
-- PART 8 — SEARCH QUERIES
-- ============================================================
-- LIKE is used for partial text matching.
-- % is a wildcard meaning "any number of any characters".

-- Products containing the word "Phone" (matches "Smartphone" too,
-- because "Smartphone" contains the letters p-h-o-n-e)
SELECT * FROM Products
WHERE product_name LIKE '%Phone%';

-- Customers whose name starts with "A"
-- (no % before "A" means the match must start at the beginning)
SELECT * FROM Customers
WHERE name LIKE 'A%';

-- Products priced between 500 and 3000 -> BETWEEN is inclusive
-- of both 500 and 3000
SELECT * FROM Products
WHERE price BETWEEN 500 AND 3000;


-- ============================================================
-- PART 9 — BONUS CHALLENGE
-- ============================================================

-- 1. Which product has the highest price?
-- ORDER BY ... DESC + LIMIT 1 returns just the top row.
SELECT product_name, price
FROM Products
ORDER BY price DESC
LIMIT 1;

-- 2. Which customer placed the largest order?
SELECT c.name AS customer_name, o.order_id, o.total_amount
FROM Orders o
INNER JOIN Customers c
    ON o.customer_id = c.customer_id
ORDER BY o.total_amount DESC
LIMIT 1;

-- 3. How many products belong to each category?
-- GROUP BY groups rows that share the same category, then
-- COUNT(*) counts how many rows fall in each group.
SELECT
    cat.category_name,
    COUNT(p.product_id) AS number_of_products
FROM Categories cat
LEFT JOIN Products p
    ON cat.category_id = p.category_id
GROUP BY cat.category_name;

-- 4. Which category has the most products?
-- Same idea as above, but sorted so the biggest group is first,
-- and LIMIT 1 keeps only that top group.
SELECT
    cat.category_name,
    COUNT(p.product_id) AS number_of_products
FROM Categories cat
LEFT JOIN Products p
    ON cat.category_id = p.category_id
GROUP BY cat.category_name
ORDER BY number_of_products DESC
LIMIT 1;

-- 5. List all customers who have placed at least one order.
-- DISTINCT removes duplicate rows (a customer with 3 orders
-- would otherwise appear 3 times).
SELECT DISTINCT c.customer_id, c.name
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id;

-- ============================================================
-- END OF SCRIPT
-- ============================================================
