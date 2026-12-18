-- ============================================================================
-- Practical 10: Cursors
-- Declaring Cursor, Opening Cursor, Fetching Data, and Closing Cursor
-- ============================================================================

CREATE DATABASE IF NOT EXISTS mydatabase;
USE mydatabase;

CREATE TABLE IF NOT EXISTS Employees_Cursor (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10, 2)
);

INSERT INTO Employees_Cursor (employee_id, first_name, last_name, department_id, salary) VALUES
(1, 'Aman', 'Kumar', 10, 50000.00),
(2, 'Richa', 'Sharma', 20, 60000.00),
(3, 'Abhay', 'Maini', 10, 55000.00),
(4, 'Rohit', 'Kumar', 30, 65000.00);

DROP PROCEDURE IF EXISTS GetEmployeeDetails;

DELIMITER //

CREATE PROCEDURE GetEmployeeDetails()
BEGIN
    -- Declare variables
    DECLARE done INT DEFAULT FALSE;
    DECLARE emp_id INT;
    DECLARE f_name VARCHAR(50);
    DECLARE l_name VARCHAR(50);
    DECLARE dept INT;
    DECLARE sal DECIMAL(10, 2);

    -- Declare cursor
    DECLARE cur CURSOR FOR
        SELECT employee_id, first_name, last_name, department_id, salary
        FROM Employees_Cursor;

    -- Handler for when no more rows are found
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    -- Open cursor
    OPEN cur;

    -- Output header
    SELECT 'EmployeeID', 'FirstName', 'LastName', 'DepartmentID', 'Salary';

    -- Loop to fetch data row by row
    read_loop: LOOP
        FETCH cur INTO emp_id, f_name, l_name, dept, sal;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Process each row (display in this example)
        SELECT emp_id, f_name, l_name, dept, sal;
    END LOOP;

    -- Close the cursor
    CLOSE cur;
END//

DELIMITER ;

-- Execute the procedure containing the cursor
CALL GetEmployeeDetails();
