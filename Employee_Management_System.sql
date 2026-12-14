/*
====================================================================
                    EMPLOYEE MANAGEMENT SYSTEM
====================================================================

PROJECT NAME : Employee Management System
DATABASE     : employee_db
AUTHOR       : Yash Chavan
DATE         : 13-12-2026
TECHNOLOGY   : PostgreSQL

DESCRIPTION:
This project demonstrates how to manage employee records
using PostgreSQL and SQL queries.

PROJECT OBJECTIVES:
1. Create and manage databases.
2. Create tables with appropriate constraints.
3. Insert, update and delete employee records.
4. Retrieve employee information using SELECT.
5. Filter records using WHERE.
6. Sort records using ORDER BY.
7. Perform calculations using aggregate functions.
8. Group records using GROUP BY and HAVING.
9. Retrieve related data using JOINS.
10. Perform advanced queries using Subqueries.

SQL CONCEPTS COVERED:
1. Database Creation
2. Table Creation
3. Primary Key
4. Foreign Key
5. Constraints
6. INSERT, UPDATE, DELETE
7. SELECT
8. WHERE
9. ORDER BY
10. Aggregate Functions
11. GROUP BY
12. HAVING
13. INNER JOIN
14. LEFT JOIN
15. Subqueries
16. LIKE
17. BETWEEN
18. IN

====================================================================
*/


-- ================================================================
-- STEP 01 : CREATE DATABASE
-- ================================================================

-- Create a new database named employee_db.

CREATE DATABASE employee_db;


-- IMPORTANT:
-- After creating the database, connect to employee_db
-- in pgAdmin before executing STEP 02.


-- ================================================================
-- STEP 02 : CREATE DEPARTMENT TABLE
-- ================================================================

-- Create departments table to store department information.

CREATE TABLE departments
(
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);


-- ================================================================
-- STEP 03 : INSERT DEPARTMENT RECORDS
-- ================================================================

-- Insert sample department records into departments table.

INSERT INTO departments (department_name, location)
VALUES
('IT', 'Pune'),
('HR', 'Mumbai'),
('Finance', 'Delhi'),
('Marketing', 'Satara'),
('Sales', 'Bangalore');


-- Display all department records.

SELECT * FROM departments;


-- ================================================================
-- STEP 04 : CREATE EMPLOYEE TABLE
-- ================================================================

-- Create employees table to store employee information.
-- Primary Key: employee_id
-- Foreign Key: department_id

CREATE TABLE employees
(
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age >= 18),
    gender VARCHAR(10),
    salary NUMERIC(10,2) CHECK (salary > 0),
    hire_date DATE,
    department_id INT,
    city VARCHAR(100),

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


-- ================================================================
-- STEP 05 : INSERT EMPLOYEE RECORDS
-- ================================================================

-- Insert sample employee records into employees table.

INSERT INTO employees
(employee_name, email, age, gender, salary,
 hire_date, department_id, city)

VALUES

('Rahul Sharma', 'rahul@gmail.com', 25, 'Male', 35000, '2024-01-15', 1, 'Pune'),

('Yash Chavan', 'yash@gmail.com', 22, 'Male', 25000, '2026-12-07', 2, 'Pune'),

('Yogesh Bhosle', 'yogesh@gmail.com', 27, 'Male', 27000, '2025-06-14', 3, 'Mumbai'),

('Kunal Chaudhari', 'kunal@gmail.com', 35, 'Male', 25000, '2024-08-08', 4, 'Bhusawal'),

('Manthan Gawade', 'manthan@gmail.com', 25, 'Male', 35000, '2026-09-14', 3, 'Baramati'),

('Pooja Deshmukh', 'pooja@gmail.com', 24, 'Female', 30000, '2025-01-05', 5, 'Hyderabad'),

('Rohit More', 'rohit@gmail.com', 29, 'Male', 50000, '2022-06-18', 1, 'Pune'),

('Neha Shah', 'neha@gmail.com', 27, 'Female', 42000, '2023-09-14', 2, 'Mumbai'),

('Priya Patil', 'priya@gmail.com', 28, 'Female', 45000, '2023-05-10', 2, 'Mumbai'),

('Amit Kumar', 'amit@gmail.com', 30, 'Male', 55000, '2022-08-20', 1, 'Pune'),

('Sneha Joshi', 'sneha@gmail.com', 26, 'Female', 40000, '2024-03-12', 3, 'Delhi');


-- Display all employee records.

SELECT * FROM employees;


-- Count total employees.

SELECT COUNT(*) AS total_employees
FROM employees;


-- ================================================================
-- STEP 06 : SELECT SPECIFIC COLUMNS
-- ================================================================

-- Retrieve only employee name, email and salary.

SELECT employee_name, email, salary
FROM employees;


-- ================================================================
-- STEP 07 : WHERE CLAUSE
-- ================================================================

-- Find employees earning more than 40000.

SELECT *
FROM employees
WHERE salary > 40000;


-- Find employees earning less than 40000.

SELECT *
FROM employees
WHERE salary < 40000;


-- Find employees working in Pune.

SELECT *
FROM employees
WHERE city = 'Pune';


-- Find employees working in Mumbai.

SELECT *
FROM employees
WHERE city = 'Mumbai';


-- ================================================================
-- STEP 08 : ORDER BY CLAUSE
-- ================================================================

-- Display employees in ascending order of salary.

SELECT *
FROM employees
ORDER BY salary ASC;


-- Display employees in descending order of salary.

SELECT *
FROM employees
ORDER BY salary DESC;


-- ================================================================
-- STEP 09 : UPDATE EMPLOYEE RECORD
-- ================================================================

-- Update the salary of employee whose ID is 1.

UPDATE employees
SET salary = 40000
WHERE employee_id = 1;


-- Verify the updated employee record.

SELECT *
FROM employees
WHERE employee_id = 1;


-- ================================================================
-- STEP 10 : DELETE EMPLOYEE RECORD
-- ================================================================

-- Delete employee whose ID is 8.

DELETE FROM employees
WHERE employee_id = 8;


-- Verify the remaining employee records.

SELECT * FROM employees;


-- ================================================================
-- STEP 11 : AGGREGATE FUNCTIONS
-- ================================================================

-- COUNT: Calculate total number of employees.

SELECT COUNT(*) AS total_employees
FROM employees;


-- AVG: Calculate average employee salary.

SELECT AVG(salary) AS average_salary
FROM employees;


-- MAX: Find the highest employee salary.

SELECT MAX(salary) AS highest_salary
FROM employees;


-- MIN: Find the lowest employee salary.

SELECT MIN(salary) AS lowest_salary
FROM employees;


-- SUM: Calculate total salary of all employees.

SELECT SUM(salary) AS total_salary
FROM employees;


-- ================================================================
-- STEP 12 : GROUP BY CLAUSE
-- ================================================================

-- Calculate department-wise employee count.

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;


-- Calculate department-wise average salary.

SELECT
    department_id,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;


-- ================================================================
-- STEP 13 : HAVING CLAUSE
-- ================================================================

-- Display departments having more than one employee.

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 1;


-- ================================================================
-- STEP 14 : INNER JOIN
-- ================================================================

-- Retrieve employee details along with department information.
-- INNER JOIN returns matching records from both tables.

SELECT
    employees.employee_id,
    employees.employee_name,
    employees.salary,
    departments.department_name,
    departments.location

FROM employees

INNER JOIN departments

ON employees.department_id = departments.department_id;


-- ================================================================
-- STEP 15 : LEFT JOIN
-- ================================================================

-- Display all employees with their department names.
-- LEFT JOIN returns all records from the left table
-- and matching records from the right table.

SELECT
    employees.employee_name,
    departments.department_name

FROM employees

LEFT JOIN departments

ON employees.department_id = departments.department_id;


-- ================================================================
-- STEP 16 : SUBQUERY
-- ================================================================

-- Find employees earning more than the average salary.
-- The inner query calculates the average salary.
-- The outer query retrieves employees earning above average.

SELECT *
FROM employees

WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);


-- ================================================================
-- STEP 17 : LIKE OPERATOR
-- ================================================================

-- Find employees whose names start with the letter R.

SELECT *
FROM employees
WHERE employee_name LIKE 'R%';


-- Find employees whose email addresses end with @gmail.com.

SELECT *
FROM employees
WHERE email LIKE '%@gmail.com';


-- ================================================================
-- STEP 18 : BETWEEN OPERATOR
-- ================================================================

-- Find employees whose salary is between 30000 and 50000.
-- BETWEEN includes both boundary values.

SELECT *
FROM employees
WHERE salary BETWEEN 30000 AND 50000;


-- ================================================================
-- STEP 19 : IN OPERATOR
-- ================================================================

-- Find employees working in Pune or Mumbai.

SELECT *
FROM employees
WHERE city IN ('Pune', 'Mumbai');


-- ================================================================
-- STEP 20 : FINAL EMPLOYEE REPORT
-- ================================================================

-- Generate a final employee report with department details.
-- Display employee information along with department name
-- and location in ascending order of employee ID.

SELECT
    e.employee_id,
    e.employee_name,
    e.email,
    e.age,
    e.salary,
    d.department_name,
    d.location

FROM employees AS e

INNER JOIN departments AS d

ON e.department_id = d.department_id

ORDER BY e.employee_id ASC;


-- ================================================================
-- PROJECT COMPLETED SUCCESSFULLY
-- ================================================================
