
-- Create Database
CREATE DATABASE IF NOT EXISTS company_db;

-- Select Database
USE company_db;

-- Create Employees Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT
);

-- Create Departments Table
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Insert Department Records
INSERT INTO departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Sales'),
(4, 'Finance');

-- Insert Employee Records
INSERT INTO employees VALUES
(101, 'Rahul', 1, 40000),
(102, 'Priya', 2, 60000),
(103, 'Amit', 2, 55000),
(104, 'Neha', 3, 45000),
(105, 'Karan', 2, 70000),
(106, 'Pooja', 1, 52000),
(107, 'Raj', NULL, 35000);

-- TASK 1: Employee name with department name
SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

-- TASK 2: Employees earning more than 50000
SELECT *
FROM employees
WHERE salary > 50000;

-- TASK 3: Department-wise total salary
SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM departments d
INNER JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- TASK 4: Departments with more than 2 employees
SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM departments d
INNER JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING COUNT(e.emp_id) > 2;

-- TASK 5: Employees without a department
SELECT e.emp_id, e.emp_name, e.salary
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;
