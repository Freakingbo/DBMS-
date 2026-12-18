-- ============================================================================
-- Practical 5: Implementing Constraints
-- Constraints: PRIMARY KEY, FOREIGN KEY, AUTO_INCREMENT, NOT NULL, UNIQUE,
--              CHECK, DEFAULT
-- ============================================================================

USE dbstudent;

-- Table with PRIMARY KEY constraint
CREATE TABLE IF NOT EXISTS tbllCity (
    CityID INT,
    name VARCHAR(100),
    PRIMARY KEY (CityID)
);

-- Table with AUTO_INCREMENT, NOT NULL, PRIMARY KEY, and FOREIGN KEY constraints
CREATE TABLE IF NOT EXISTS tblStudent3 (
    sid INT AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    cid INT NOT NULL,
    PRIMARY KEY (sid),
    FOREIGN KEY (cid) REFERENCES tbllCity (CityID)
);

-- Table with NOT NULL, UNIQUE, CHECK, and DEFAULT constraints
CREATE TABLE IF NOT EXISTS tblStudent4 (
    sid INT NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    age TINYINT CHECK (age >= 18),
    status BOOLEAN DEFAULT 1
);
