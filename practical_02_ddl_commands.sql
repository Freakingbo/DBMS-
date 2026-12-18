-- ============================================================================
-- Practical 2: Implementing the DDL (Data Definition Language) Commands
-- Commands: CREATE, ALTER, TRUNCATE, DROP, RENAME, COMMENT
-- ============================================================================

-- 1. CREATE: Create a database and tables
CREATE DATABASE IF NOT EXISTS dbstudent;
USE dbstudent;

CREATE TABLE student (
    name VARCHAR(20)
);

CREATE TABLE student1 (
    name VARCHAR(20),
    roll_no TEXT
);

CREATE TABLE student2 (
    name VARCHAR(20),
    roll_no TEXT,
    address VARCHAR(50)
);

-- 2. ALTER: Alter table structure
-- Add a column
ALTER TABLE student ADD (fname VARCHAR(20));

-- Rename a column
ALTER TABLE student RENAME COLUMN fname TO fathername;

-- Modify a column (change datatype/size)
ALTER TABLE student MODIFY COLUMN fathername VARCHAR(30);

-- Add multiple columns
ALTER TABLE student ADD (mothername VARCHAR(30), DOB DATE);

-- Drop a column
ALTER TABLE student DROP COLUMN DOB;

-- 3. TRUNCATE: Remove all rows from the table while keeping its structure
INSERT INTO student VALUES ('amit', 'Name', 'Name');
TRUNCATE TABLE student;
SELECT * FROM student;

-- 4. DROP: Remove a table from the database
DROP TABLE student2;

-- 5. RENAME: Rename tables
RENAME TABLE student TO tblStudent;
RENAME TABLE student1 TO tblStudent1;

-- 6. COMMENT: Add comments to queries
-- This is a single line comment

/*
This is a
multiple line comment
*/
