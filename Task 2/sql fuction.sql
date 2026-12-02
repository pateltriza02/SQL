
-- AGGREGATE FUNCTIONS


-- 1. Count Total Number of Students
SELECT COUNT(*) AS total_students
FROM students;

-- 2. Find Average Marks
SELECT AVG(marks) AS average_marks
FROM students;

-- 3. Find Highest Marks
SELECT MAX(marks) AS highest_marks
FROM students;

-- Find Lowest Marks
SELECT MIN(marks) AS lowest_marks
FROM students;

-- 4. Department-wise Average Marks
SELECT department, AVG(marks) AS average_marks
FROM students
GROUP BY department;

-- 5. Departments Where Average Marks > 70
SELECT department, AVG(marks) AS average_marks
FROM students
GROUP BY department
HAVING AVG(marks) > 70;