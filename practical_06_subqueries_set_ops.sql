-- ============================================================================
-- Practical 6: Querying using ANY, ALL, IN, EXISTS, NOT EXISTS, UNION, INTERSECT
-- ============================================================================

CREATE DATABASE IF NOT EXISTS dbProducts;
USE dbProducts;

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    product_price DECIMAL(10, 2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Clothing'),
(4, 'Furniture');

INSERT INTO products (product_id, product_name, product_price, category_id) VALUES
(1, 'Laptop', 1200.00, 1),
(2, 'Smartphone', 800.00, 1),
(3, 'Tablet', 500.00, 1),
(4, 'Headphones', 100.00, 1),
(5, 'SQL Basics', 30.00, 2),
(6, 'Python Programming', 45.00, 2),
(7, 'Dress Shirt', 50.00, 3),
(8, 'Jeans', 60.00, 3),
(9, 'Sofa', 700.00, 4),
(10, 'Coffee Table', 250.00, 4);

-- 1. ANY Operator:
-- Products whose price is higher than ANY product in 'Electronics' (category_id = 1)
SELECT product_name, product_price
FROM products
WHERE product_price > ANY (
    SELECT product_price FROM products WHERE category_id = 1
);

-- 2. IN Operator:
-- Products that belong to either 'Books' (2) or 'Clothing' (3)
SELECT product_name, product_price
FROM products
WHERE category_id IN (2, 3);

-- 3. EXISTS Operator:
-- Categories that have at least one product priced higher than 500
SELECT category_name
FROM categories
WHERE EXISTS (
    SELECT * FROM products
    WHERE products.category_id = categories.category_id
      AND products.product_price > 500
);

-- 4. UNION Operator:
-- Combine products from 'Electronics' (1) and 'Furniture' (4)
SELECT product_name, product_price
FROM products
WHERE category_id = 1
UNION
SELECT product_name, product_price
FROM products
WHERE category_id = 4;

-- 5. INTERSECT Operator (supported in MySQL 8.0.31+):
-- Products in 'Electronics' that have a price higher than 100
SELECT product_name, product_price
FROM products
WHERE category_id = 1
INTERSECT
SELECT product_name, product_price
FROM products
WHERE product_price > 100;
