
-- ==========================================
-- PROJECT: SQL INDEX OPTIMIZATION
-- DATABASE: ecommerce_db
-- ==========================================

-- Select Database
USE ecommerce_db;


-- 1. ADD INDEX TO ORDERS CUSTOMER_ID

CREATE INDEX idx_customer_id
ON orders(customer_id);

-- Check Index
SHOW INDEX FROM orders;


-- 2. USE EXPLAIN TO ANALYZE QUERY

EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 101;


-- 3. OPTIMIZE SLOW JOIN QUERY

-- Create Index on Customers City
CREATE INDEX idx_customer_city
ON customers(city);

-- Create Index on Orders Customer ID
-- (Already created in Task 1)

-- Optimized JOIN Query
SELECT
    c.customer_id,
    c.name,
    c.city,
    o.order_id,
    o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.city = 'Surat';


-- Analyze JOIN Query
EXPLAIN
SELECT
    c.customer_id,
    c.name,
    c.city,
    o.order_id,
    o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.city = 'Surat';


-- 4. WHEN INDEX SHOULD NOT BE USED

-- Example: Small table
-- Full table scan may be faster.

SELECT *
FROM customers;

-- Example: Search on a low-cardinality column
SELECT *
FROM customers
WHERE city = 'Surat';

