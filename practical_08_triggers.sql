-- ============================================================================
-- Practical 8 (labeled "Practical 9" in manual): Triggers
-- Creation of INSERT trigger, updating trigger, and dropping trigger
-- ============================================================================

CREATE DATABASE IF NOT EXISTS dbemployee;
USE dbemployee;

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL
);

INSERT INTO employees (employee_name, department, salary) VALUES
('Amit', 'Engineering', 60000),
('Rohit', 'Engineering', 65000),
('Kavya', 'Sales', 55000),
('Sarita', 'Sales', 50000),
('Chris', 'Marketing', 58000),
('Sarah', 'Marketing', 62000),
('Kevin', 'Engineering', 62000);

-- Create audit log table
CREATE TABLE IF NOT EXISTS employee_audit_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    action VARCHAR(100),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create trigger to log employee insertions
DELIMITER //

CREATE TRIGGER after_insert_employee
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employee_audit_logs (employee_id, action)
    VALUES (NEW.employee_id, 'New employee inserted');
END//

DELIMITER ;

-- Test the trigger
SELECT * FROM employees;
INSERT INTO employees VALUES (8, 'Rahul', 'Sales', 70000.00);
SELECT * FROM employee_audit_logs;

-- Updated Trigger Definition (with additional detail columns)
-- Ensure employee_name and department columns exist if using the updated trigger:
-- ALTER TABLE employee_audit_logs ADD employee_name VARCHAR(100), ADD department VARCHAR(50);

DROP TRIGGER IF EXISTS after_insert_employee;

DELIMITER //

CREATE TRIGGER after_insert_employee
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employee_audit_logs (employee_id, action)
    VALUES (NEW.employee_id, CONCAT('New employee inserted: ', NEW.employee_name, ' (', NEW.department, ')'));
END//

DELIMITER ;

-- Drop trigger statement
-- DROP TRIGGER IF EXISTS after_insert_employee;
