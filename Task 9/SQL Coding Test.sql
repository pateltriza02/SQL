
-- ==========================================
-- SQL ADVANCED QUERY PRACTICE
-- ==========================================

USE company_db;


-- 1. FIND Nth HIGHEST SALARY
-- Example: Find 3rd highest salary

SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 2;

-- Change OFFSET 2 to N-1.
-- Example: 5th highest = OFFSET 4.


-- 2. REMOVE DUPLICATE RECORDS

-- Find duplicate employee records
SELECT emp_name, dept_id, salary, COUNT(*)
FROM employees
GROUP BY emp_name, dept_id, salary
HAVING COUNT(*) > 1;

-- Delete duplicate records using emp_id
-- Keep the employee with the smallest emp_id

DELETE e1
FROM employees e1
JOIN employees e2
ON e1.emp_name = e2.emp_name
AND e1.dept_id = e2.dept_id
AND e1.salary = e2.salary
AND e1.emp_id > e2.emp_id;


-- 3. FIND RECORDS COMMON IN TWO TABLES

-- Example: Employees common in two tables
-- employees and old_employees

SELECT emp_id, emp_name
FROM employees

INNER JOIN old_employees
USING (emp_id);


-- 4. FIND EMPLOYEES HIRED IN LAST 6 MONTHS

-- Assumes employees table has hire_date column

SELECT *
FROM employees
WHERE hire_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
AND hire_date <= CURDATE();


-- 5. FIND CONTINUOUS DUPLICATE VALUES

-- Find salaries repeated continuously
-- according to emp_id order

WITH salary_data AS (
    SELECT
        emp_id,
        salary,
        LAG(salary) OVER (ORDER BY emp_id) AS previous_salary
    FROM employees
)
SELECT *
FROM salary_data
WHERE salary = previous_salary;


