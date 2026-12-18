-- ============================================================================
-- Practical 3: Implementing the DML (Data Manipulation Language) Commands
-- Commands: INSERT, SELECT, UPDATE, DELETE
-- Note: Disable Safe Updates in MySQL Workbench if needed:
--       Edit -> Preferences -> SQL Editor -> Uncheck "Safe Updates"
-- ============================================================================

USE dbstudent;

-- View table structure
DESCRIBE tblStudent;
DESC tblStudent;

-- 1. INSERT: Insert data into the table
INSERT INTO tblStudent VALUES ('1', 'FNAME', 'MNAME');
INSERT INTO tblStudent (name, fathername, mothername) VALUES ('1', 'FNAME', 'MNAME');
INSERT INTO tblStudent (name) VALUES ('2');
INSERT INTO tblStudent (name, fathername) VALUES ('3', 'FName');

-- 2. SELECT: Retrieve data from the table
SELECT * FROM tblStudent;
SELECT * FROM tblStudent WHERE name = '1';

-- 3. UPDATE: Modify existing data in the table
UPDATE tblStudent SET name = 'name2' WHERE name = '2';
SELECT * FROM tblStudent;

-- 4. DELETE: Delete data from the table
DELETE FROM tblStudent WHERE name = '1';
SELECT * FROM tblStudent;
