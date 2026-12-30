-- Create Database
CREATE DATABASE ecommerce_db;

USE ecommerce_db;


-- 1. Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);


-- 2. Create Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


-- 3. Create Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);


-- 4. Create Order_Items Table
CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


-- INSERT SAMPLE CUSTOMERS
INSERT INTO customers VALUES
(1, 'Amit', 'Surat'),
(2, 'Rahul', 'Navsari'),
(3, 'Priya', 'Valsad'),
(4, 'Neha', 'Surat'),
(5, 'Karan', 'Mumbai');


-- INSERT SAMPLE ORDERS
INSERT INTO orders VALUES
(101, 1, '2026-01-10', 25000),
(102, 1, '2026-02-15', 30000),
(103, 2, '2026-02-20', 15000),
(104, 3, '2026-03-05', 40000),
(105, 4, '2026-03-10', 20000);


-- INSERT SAMPLE PRODUCTS
INSERT INTO products VALUES
(1, 'Laptop', 50000),
(2, 'Mobile', 20000),
(3, 'Headphones', 2000),
(4, 'Keyboard', 1500),
(5, 'Mouse', 800);


-- INSERT ORDER ITEMS
INSERT INTO order_items VALUES
(101, 1, 1),
(101, 3, 2),
(102, 2, 2),
(102, 1, 1),
(103, 3, 3),
(104, 1, 1),
(104, 2, 1),
(105, 4, 2);


-- TASK 1: Total Orders Per Customer
SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;


-- TASK 2: Customers Who Never Placed an Order
SELECT
    c.customer_id,
    c.name,
    c.city
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- TASK 3: Highest Selling Product
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC
LIMIT 1;


-- TASK 4: Monthly Sales Report
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(amount) AS monthly_sales
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;


-- TASK 5: Customers With Total Purchase > 50000
SELECT
    c.customer_id,
    c.name,
    SUM(o.amount) AS total_purchase
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(o.amount) > 50000;


-- TASK 6: Top 3 Cities By Revenue
SELECT
    c.city,
    SUM(o.amount) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC
LIMIT 3;