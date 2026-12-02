

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS mysql;

USE mysql;

-- 2. Create Students Table
CREATE TABLE IF NOT EXISTS students (
    student_id INT,
    name VARCHAR(50),
    department VARCHAR(30),
    year INT,
    marks INT
);

-- 3. Insert Student Records
INSERT INTO students VALUES
(1, 'Triza', 'CSE', 3, 85),
(2, 'Rahul', 'IT', 2, 70),
(3, 'Priya', 'CSE', 3, 92),
(4, 'Amit', 'ME', 1, 65),
(5, 'Neha', 'IT', 2, 88),
(6, 'Karan', 'CSE', 3, 78);

-- 4. Display All Student Records
SELECT * FROM students;

-- 5. Display Only Name and Department
SELECT name, department FROM students;

-- 6. Students With Marks Greater Than 75
SELECT * FROM students
WHERE marks > 75;

-- 7. Display CSE Department Students
SELECT * FROM students
WHERE department = 'CSE';

-- 8. Sort Students By Marks (Descending)
SELECT * FROM students
ORDER BY marks DESC;

-- 9. Display Top 3 Scorers
SELECT * FROM students
ORDER BY marks DESC
LIMIT 3;