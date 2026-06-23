-- =====================================
-- SALES ANALYSIS USING MYSQL
-- =====================================
-- Objective:
-- Analyze sales data using SQL joins,
-- aggregate functions, grouping, and
-- sorting to derive business insights.
-- =====================================

-- =====================================
-- Creating Database
-- =====================================

CREATE DATABASE sales_analysis;
USE sales_analysis;

-- =====================================
-- Create Tables
-- =====================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY NOT NULL,
    customer_name VARCHAR(50) NOT NULL,
    city VARCHAR(30) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- =====================================
-- Insert Sample Data
-- =====================================

INSERT INTO customers VALUES
(1,'Kashish','Delhi'),
(2,'Rishabh','Noida'),
(3,'Saloni','Ghaziabad'),
(4,'Tanishq','Noida'),
(5,'Utkarsh','Delhi');

INSERT INTO products VALUES
(101,'Laptop','Electronics',57000.00),
(102,'Shoes','Fashion',2500.00),
(103,'Mobile','Electronics',18000.00),
(104,'Book','Education',410.00),
(105,'Football','Sports',1100.00);

INSERT INTO orders VALUES
(1001,1,101,1,'2026-01-05'),
(1002,2,102,3,'2026-01-06'),
(1003,3,105,5,'2026-01-07'),
(1004,4,104,2,'2026-01-10'),
(1005,5,103,1,'2026-01-12'),
(1006,1,102,2,'2026-02-01'),
(1007,2,101,1,'2026-02-05'),
(1008,3,104,1,'2026-02-07'),
(1009,4,105,10,'2026-02-10'),
(1010,5,102,4,'2026-02-12');

-- =====================================
-- Verify Inserted Data
-- =====================================

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

-- =====================================
-- Data Exploration
-- Complete Sales Report Using JOIN
-- =====================================

SELECT
    o.order_id,
    c.customer_name,
    c.city,
    p.product_name,
    p.category,
    p.price,
    o.quantity,
    (p.price * o.quantity) AS total_amount,
    o.order_date
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id;

-- =====================================
-- Analysis Query 1
-- Calculate Total Revenue
-- =====================================

SELECT
    SUM(p.price * o.quantity) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id;

-- =====================================
-- Analysis Query 2
-- Revenue By Category
-- =====================================

SELECT
    p.category,
    SUM(p.price * o.quantity) AS revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- =====================================
-- Analysis Query 3
-- Top Selling Products
-- =====================================

SELECT
    p.product_name,
    SUM(o.quantity) AS total_sold
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- =====================================
-- Analysis Query 4
-- Customer Spending Analysis
-- =====================================

SELECT
    c.customer_name,
    SUM(p.price * o.quantity) AS total_spent
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;