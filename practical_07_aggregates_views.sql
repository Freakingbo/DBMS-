-- ============================================================================
-- Practical 7: Queries using Aggregate Functions, GROUP BY, HAVING, and Views
-- ============================================================================

CREATE DATABASE IF NOT EXISTS dbEmployee;
USE dbEmployee;

CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL
);

INSERT INTO employees (name, department, salary) VALUES
('John Doe', 'Engineering', 60000),
('Jane Smith', 'Engineering', 65000),
('Mike Johnson', 'Sales', 55000),
('Emily Davis', 'Sales', 50000),
('Chris Lee', 'Marketing', 58000),
('Sarah Brown', 'Marketing', 62000),
('Kevin Clark', 'Engineering', 62000);

-- Example 1: Count number of employees in each department
SELECT department, COUNT(*) AS num_employees
FROM employees
GROUP BY department;

-- Example 2a: Average salary for each department
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;

-- Example 2b: Minimum salary for each department
SELECT department, MIN(salary) AS min_salary
FROM employees
GROUP BY department;

-- Example 2c: Maximum salary for each department
SELECT department, MAX(salary) AS max_salary
FROM employees
GROUP BY department;

-- Example 3: Filter departments with average salary > 55,000 using HAVING
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING avg_salary > 55000;

-- Example 4: Sort grouped results by number of employees descending
SELECT department, COUNT(*) AS num_employees
FROM employees
GROUP BY department
ORDER BY num_employees DESC;


-- ===========================
-- VIEWS (CREATE & DROP)
-- ===========================

USE dbtest;

CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

INSERT INTO products (product_name, category, price) VALUES
('Keyboard', 'Electronics', 29.99),
('Mouse', 'Electronics', 14.99),
('Notebook', 'Stationery', 5.99),
('Headphones', 'Electronics', 49.99),
('Pencil Set', 'Stationery', 3.49),
('Monitor', 'Electronics', 199.99);

-- Create a view
CREATE VIEW product_names_view AS
SELECT product_name
FROM products;

-- Query the view
SELECT * FROM product_names_view;

-- Drop the view
DROP VIEW product_names_view;
