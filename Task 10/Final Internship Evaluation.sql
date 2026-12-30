
-- =====================================================
-- PROJECT: MESS MANAGEMENT SYSTEM
-- DATABASE: mess_management
-- MYSQL 8.0+
-- =====================================================

CREATE DATABASE IF NOT EXISTS mess_management;
USE mess_management;


-- =====================================================
-- PART 1: CREATE TABLES
-- =====================================================

-- 1. MEMBERS TABLE
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    join_date DATE NOT NULL
);


-- 2. MEAL PLANS TABLE
CREATE TABLE meal_plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(50) NOT NULL,
    monthly_fee DECIMAL(10,2) NOT NULL
);


-- 3. SUBSCRIPTIONS TABLE
CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    plan_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (member_id)
    REFERENCES members(member_id),

    FOREIGN KEY (plan_id)
    REFERENCES meal_plans(plan_id)
);


-- 4. MEAL TYPES TABLE
CREATE TABLE meal_types (
    meal_type_id INT PRIMARY KEY AUTO_INCREMENT,
    meal_name VARCHAR(50) NOT NULL
);


-- 5. MENU TABLE
CREATE TABLE menu (
    menu_id INT PRIMARY KEY AUTO_INCREMENT,
    meal_type_id INT NOT NULL,
    menu_date DATE NOT NULL,
    food_items VARCHAR(255) NOT NULL,
    cost_per_plate DECIMAL(10,2),

    FOREIGN KEY (meal_type_id)
    REFERENCES meal_types(meal_type_id),

    UNIQUE (meal_type_id, menu_date)
);


-- 6. ATTENDANCE TABLE
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    meal_type_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Present',

    FOREIGN KEY (member_id)
    REFERENCES members(member_id),

    FOREIGN KEY (meal_type_id)
    REFERENCES meal_types(meal_type_id),

    UNIQUE (member_id, meal_type_id, attendance_date)
);


-- 7. PAYMENTS TABLE
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20) DEFAULT 'Paid',

    FOREIGN KEY (member_id)
    REFERENCES members(member_id)
);


-- =====================================================
-- PART 2: INSERT SAMPLE DATA
-- =====================================================

-- MEMBERS
INSERT INTO members
(name, phone, email, join_date)
VALUES
('Amit', '9876543210', 'amit@gmail.com', CURDATE()),
('Rahul', '9876543211', 'rahul@gmail.com', CURDATE()),
('Priya', '9876543212', 'priya@gmail.com', CURDATE()),
('Neha', '9876543213', 'neha@gmail.com', CURDATE()),
('Ravi', '9876543214', 'ravi@gmail.com', CURDATE()),
('Kiran', '9876543215', 'kiran@gmail.com', CURDATE());


-- MEAL PLANS
INSERT INTO meal_plans
(plan_name, monthly_fee)
VALUES
('Basic', 2000),
('Standard', 3000),
('Premium', 4000);


-- SUBSCRIPTIONS
INSERT INTO subscriptions
(member_id, plan_id, start_date, end_date, status)
VALUES
(1, 1, DATE_SUB(CURDATE(), INTERVAL 10 DAY), NULL, 'Active'),
(2, 2, DATE_SUB(CURDATE(), INTERVAL 20 DAY), NULL, 'Active'),
(3, 3, DATE_SUB(CURDATE(), INTERVAL 15 DAY), NULL, 'Active'),
(4, 1, DATE_SUB(CURDATE(), INTERVAL 5 DAY), NULL, 'Active'),
(5, 2, DATE_SUB(CURDATE(), INTERVAL 40 DAY), CURDATE(), 'Inactive');


-- MEAL TYPES
INSERT INTO meal_types (meal_name)
VALUES
('Breakfast'),
('Lunch'),
('Dinner');


-- MENU
INSERT INTO menu
(meal_type_id, menu_date, food_items, cost_per_plate)
VALUES
(1, CURDATE(), 'Poha, Tea, Banana', 40),
(2, CURDATE(), 'Dal, Rice, Roti, Sabji', 80),
(3, CURDATE(), 'Paneer, Roti, Rice', 100),
(1, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Idli, Sambar', 45),
(2, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Dal Rice, Salad', 75),
(3, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Khichdi, Kadhi', 70);


-- ATTENDANCE
INSERT INTO attendance
(member_id, meal_type_id, attendance_date, status)
VALUES
(1, 1, CURDATE(), 'Present'),
(2, 1, CURDATE(), 'Present'),
(3, 1, CURDATE(), 'Present'),
(1, 2, CURDATE(), 'Present'),
(2, 2, CURDATE(), 'Present'),
(4, 2, CURDATE(), 'Present'),
(1, 3, CURDATE(), 'Present'),
(3, 3, CURDATE(), 'Present'),
(1, 1, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Present'),
(2, 1, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Absent'),
(3, 2, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Present'),
(4, 2, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Present');


-- PAYMENTS
INSERT INTO payments
(member_id, amount, payment_date, payment_method, payment_status)
VALUES
(1, 2000, DATE_SUB(CURDATE(), INTERVAL 2 DAY), 'UPI', 'Paid'),
(2, 3000, DATE_SUB(CURDATE(), INTERVAL 3 DAY), 'Cash', 'Paid'),
(3, 4000, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'UPI', 'Paid'),
(4, 1000, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Cash', 'Paid'),
(5, 3000, DATE_SUB(CURDATE(), INTERVAL 1 MONTH), 'UPI', 'Paid');


-- =====================================================
-- PART 3: 15 BUSINESS QUERIES
-- =====================================================


-- QUERY 1: DISPLAY ALL MESS MEMBERS

SELECT *
FROM members;


-- QUERY 2: DISPLAY ACTIVE MEMBERS

SELECT
    m.member_id,
    m.name,
    s.status
FROM members m
JOIN subscriptions s
ON m.member_id = s.member_id
WHERE s.status = 'Active';


-- QUERY 3: DISPLAY MEMBER WITH THEIR MEAL PLAN

SELECT
    m.name,
    p.plan_name,
    p.monthly_fee
FROM members m
JOIN subscriptions s
ON m.member_id = s.member_id
JOIN meal_plans p
ON s.plan_id = p.plan_id;


-- QUERY 4: COUNT TOTAL MEMBERS

SELECT COUNT(*) AS total_members
FROM members;


-- QUERY 5: COUNT MEMBERS PLAN-WISE

SELECT
    p.plan_name,
    COUNT(s.member_id) AS total_members
FROM meal_plans p
LEFT JOIN subscriptions s
ON p.plan_id = s.plan_id
AND s.status = 'Active'
GROUP BY p.plan_id, p.plan_name;


-- QUERY 6: DISPLAY TODAY'S MENU

SELECT
    mt.meal_name,
    m.food_items,
    m.cost_per_plate
FROM menu m
JOIN meal_types mt
ON m.meal_type_id = mt.meal_type_id
WHERE m.menu_date = CURDATE();


-- QUERY 7: DISPLAY TODAY'S ATTENDANCE

SELECT
    m.name,
    mt.meal_name,
    a.status
FROM attendance a
JOIN members m
ON a.member_id = m.member_id
JOIN meal_types mt
ON a.meal_type_id = mt.meal_type_id
WHERE a.attendance_date = CURDATE();


-- QUERY 8: COUNT PRESENT MEMBERS FOR EACH MEAL TODAY

SELECT
    mt.meal_name,
    COUNT(*) AS present_members
FROM attendance a
JOIN meal_types mt
ON a.meal_type_id = mt.meal_type_id
WHERE a.attendance_date = CURDATE()
AND a.status = 'Present'
GROUP BY mt.meal_type_id, mt.meal_name;


-- QUERY 9: DISPLAY MEMBERS WHO ARE ABSENT TODAY

SELECT
    m.member_id,
    m.name,
    mt.meal_name
FROM attendance a
JOIN members m
ON a.member_id = m.member_id
JOIN meal_types mt
ON a.meal_type_id = mt.meal_type_id
WHERE a.attendance_date = CURDATE()
AND a.status = 'Absent';


-- QUERY 10: DISPLAY TOTAL PAYMENT RECEIVED

SELECT
    SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'Paid';


-- QUERY 11: DISPLAY MEMBER PAYMENT HISTORY

SELECT
    m.name,
    p.amount,
    p.payment_date,
    p.payment_method,
    p.payment_status
FROM members m
JOIN payments p
ON m.member_id = p.member_id
ORDER BY p.payment_date DESC;


-- QUERY 12: FIND MEMBERS WHO HAVE NOT PAID
-- THIS MONTH

SELECT
    m.member_id,
    m.name,
    mp.monthly_fee,
    COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Paid'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS paid_amount,

    mp.monthly_fee - COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Paid'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS remaining_amount

FROM members m

JOIN subscriptions s
ON m.member_id = s.member_id

JOIN meal_plans mp
ON s.plan_id = mp.plan_id

LEFT JOIN payments p
ON m.member_id = p.member_id
AND p.payment_date >= DATE_FORMAT(CURDATE(), '%Y-%m-01')
AND p.payment_date < DATE_ADD(
    DATE_FORMAT(CURDATE(), '%Y-%m-01'),
    INTERVAL 1 MONTH
)

WHERE s.status = 'Active'

GROUP BY
    m.member_id,
    m.name,
    mp.monthly_fee

HAVING remaining_amount > 0;


-- QUERY 13: FIND MEMBERS WHO NEVER ATTENDED

SELECT
    m.member_id,
    m.name
FROM members m
WHERE NOT EXISTS (
    SELECT 1
    FROM attendance a
    WHERE a.member_id = m.member_id
    AND a.status = 'Present'
);


-- QUERY 14: FIND MOST POPULAR MEAL

SELECT
    mt.meal_name,
    COUNT(*) AS total_attendance
FROM attendance a
JOIN meal_types mt
ON a.meal_type_id = mt.meal_type_id
WHERE a.status = 'Present'
GROUP BY mt.meal_type_id, mt.meal_name
ORDER BY total_attendance DESC
LIMIT 1;


-- QUERY 15: MONTHLY PAYMENT REPORT

SELECT
    YEAR(payment_date) AS payment_year,
    MONTH(payment_date) AS payment_month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS monthly_revenue
FROM payments
WHERE payment_status = 'Paid'
GROUP BY
    YEAR(payment_date),
    MONTH(payment_date)
ORDER BY payment_year DESC, payment_month DESC;


-- =====================================================
-- PART 4: OPTIMIZE AT LEAST 3 QUERIES
-- =====================================================


-- OPTIMIZATION 1:
-- INDEX FOR ATTENDANCE DATE AND STATUS

CREATE INDEX idx_attendance_date_status
ON attendance(attendance_date, status);

-- Optimized attendance search

EXPLAIN
SELECT member_id, meal_type_id, status
FROM attendance
WHERE attendance_date = CURDATE()
AND status = 'Present';


-- OPTIMIZATION 2:
-- INDEX FOR PAYMENT DATE AND MEMBER

CREATE INDEX idx_payment_date_member
ON payments(payment_date, member_id);

-- Optimized monthly payment search

EXPLAIN
SELECT member_id, SUM(amount) AS total_paid
FROM payments
WHERE payment_status = 'Paid'
AND payment_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY member_id;


-- OPTIMIZATION 3:
-- INDEX FOR SUBSCRIPTION STATUS AND MEMBER

CREATE INDEX idx_subscription_status_member
ON subscriptions(status, member_id);

-- Optimized active member search

EXPLAIN
SELECT
    m.member_id,
    m.name
FROM subscriptions s
JOIN members m
ON s.member_id = m.member_id
WHERE s.status = 'Active';


-- =====================================================
-- PART 5: CHECK ALL TABLES AND INDEXES
-- =====================================================

SHOW TABLES;

SHOW INDEX FROM attendance;

SHOW INDEX FROM payments;

SHOW INDEX FROM subscriptions;


