-- ============================================================================
-- Practical 9: Stored Procedures
-- Creation, Execution, and Modification of Stored Procedures
-- ============================================================================

CREATE DATABASE IF NOT EXISTS mydatabase;
USE mydatabase;

CREATE TABLE IF NOT EXISTS Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    EmploymentStatus VARCHAR(20)
);

INSERT INTO Employees (FirstName, LastName, DepartmentID, EmploymentStatus) VALUES
('Aman', 'Kumar', 1, 'Active'),
('Richa', 'Sharma', 2, 'Inactive'),
('Raj', 'Gupta', 1, 'Active');

-- Create initial stored procedure
DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartmentID (IN dept_id INT)
BEGIN
    SELECT * FROM Employees
    WHERE DepartmentID = dept_id;
END//

DELIMITER ;

-- Execute the stored procedure
CALL GetEmployeesByDepartmentID(1);

-- Modify the stored procedure by dropping and recreating it
-- (MySQL does not support ALTER PROCEDURE to change body/parameters directly)
DROP PROCEDURE IF EXISTS GetEmployeesByDepartmentID;

DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartmentID (
    IN dept_id INT,
    IN emp_status VARCHAR(20)
)
BEGIN
    SELECT * FROM Employees
    WHERE DepartmentID = dept_id
      AND EmploymentStatus = emp_status;
END//

DELIMITER ;

-- Execute the updated stored procedure
CALL GetEmployeesByDepartmentID(1, 'Active');
