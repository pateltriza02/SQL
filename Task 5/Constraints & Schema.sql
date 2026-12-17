-- Create Database
CREATE DATABASE user_db;

USE user_db;

-- 1. Create Users Table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100) NOT NULL
);

-- 2. Create Orders Table with Foreign Key
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    order_amount DECIMAL(10,2),
    order_date DATE,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
);

-- 3. Create Index on Email Column
CREATE INDEX idx_email
ON users(email);

-- 4. Insert Sample Users
INSERT INTO users (username, email, password)
VALUES
('Amit', 'amit@gmail.com', 'amit123'),
('Rahul', 'rahul@gmail.com', 'rahul123'),
('Priya', 'priya@gmail.com', 'priya123');

-- 5. Insert Sample Orders
INSERT INTO orders (user_id, order_amount, order_date)
VALUES
(1, 1500, '2026-12-01'),
(1, 2000, '2026-12-05'),
(2, 1000, '2026-12-10'),
(3, 2500, '2026-12-12');

-- 6. Create View for User Order Summary
CREATE VIEW user_order_summary AS
SELECT
    u.user_id,
    u.username,
    u.email,
    COUNT(o.order_id) AS total_orders,
    SUM(o.order_amount) AS total_amount
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
GROUP BY
    u.user_id,
    u.username,
    u.email;

-- 7. Display User Order Summary
SELECT * FROM user_order_summary;