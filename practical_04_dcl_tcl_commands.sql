-- ============================================================================
-- Practical 4: Implementing the DCL and TCL Commands
-- DCL (Data Control Language): GRANT, REVOKE
-- TCL (Transaction Control Language): COMMIT, ROLLBACK, SAVEPOINT
-- ============================================================================

-- ===========================
-- PART A: DCL COMMANDS
-- ===========================

-- Show current logged-in user
SELECT USER();

-- Create a new user named 'rahul'
CREATE USER IF NOT EXISTS 'rahul'@'localhost' IDENTIFIED BY 'password';

-- View grants for 'rahul' (initially only USAGE)
SHOW GRANTS FOR 'rahul'@'localhost';

-- GRANT: Give SELECT privilege on all databases and tables to 'rahul'
GRANT SELECT ON *.* TO 'rahul'@'localhost';

-- Verify updated grants
SHOW GRANTS FOR 'rahul'@'localhost';

-- Note: Connect as 'rahul' to test:
--   SELECT * FROM dbstudent.tblStudent;              -- Allowed
--   DELETE FROM dbstudent.tblStudent WHERE name = 'name2'; -- Error 1142: Denied

-- REVOKE: Take back SELECT privilege from 'rahul'
REVOKE SELECT ON *.* FROM 'rahul'@'localhost';

-- Verify revoked grants
SHOW GRANTS FOR 'rahul'@'localhost';


-- ===========================
-- PART B: TCL COMMANDS
-- Note: For interactive transactions in MySQL Workbench, either disable
--       "New connections use auto commit mode" in Preferences -> SQL Execution
--       OR use SET autocommit = 0; / START TRANSACTION;
-- ===========================

USE dbstudent;

-- 1. COMMIT: Make a transaction permanent
DROP TABLE IF EXISTS tblstudent2;
CREATE TABLE tblstudent2 (
    rollno INT
);

SET autocommit = 0;

INSERT INTO tblstudent2 VALUES (1);
INSERT INTO tblstudent2 VALUES (2);
SELECT * FROM tblstudent2;
COMMIT;

-- 2. ROLLBACK: Revert changes to the last committed state
INSERT INTO tblstudent2 VALUES (3);
INSERT INTO tblstudent2 VALUES (4);
SELECT * FROM tblstudent2;
ROLLBACK;
SELECT * FROM tblstudent2;

-- 3. SAVEPOINT: Create intermediate restore points within a transaction
INSERT INTO tblstudent2 VALUES (2);
SAVEPOINT two;

INSERT INTO tblstudent2 VALUES (3);
SAVEPOINT three;

INSERT INTO tblstudent2 VALUES (4);
SAVEPOINT four;

-- Rollback to savepoint 'two'
ROLLBACK TO two;
SELECT * FROM tblstudent2;

-- Restore autocommit
SET autocommit = 1;
