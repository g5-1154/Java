
-- ==========================================
-- UNIMART DATABASE SCHEMA
-- The University Commerce Network
-- ==========================================

-- Create Database
CREATE DATABASE IF NOT EXISTS unimart;
USE unimart;

-- ==========================================
-- 1. STUDENTS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS students (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(30) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    university VARCHAR(100) NOT NULL
);


-- ==========================================
-- 2. PRODUCTS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DOUBLE NOT NULL,
    product_condition VARCHAR(50) NOT NULL,
    seller_id INT NOT NULL,
    available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (seller_id)
        REFERENCES students(user_id),
    CHECK (price > 0)
);


-- ==========================================
-- 3. TRANSACTIONS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    buyer_id INT NOT NULL,
    seller_id INT NOT NULL,
    product_id INT NOT NULL,
    amount DOUBLE NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'Completed',
    FOREIGN KEY (buyer_id)
        REFERENCES students(user_id),
    FOREIGN KEY (seller_id)
        REFERENCES students(user_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CHECK (amount > 0)
);


-- ==========================================
-- 4. GROUP PURCHASES TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS group_purchases (
    group_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    minimum_participants INT NOT NULL,
    status VARCHAR(30) DEFAULT 'Active',
    FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CHECK (minimum_participants > 0)
);


-- ==========================================
-- 5. GROUP MEMBERS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS group_members (
    group_id INT NOT NULL,
    student_id INT NOT NULL,
    PRIMARY KEY (group_id, student_id),
    FOREIGN KEY (group_id)
        REFERENCES group_purchases(group_id),
    FOREIGN KEY (student_id)
        REFERENCES students(user_id)
);

-- Sample account and listings for exploring the product categories.
INSERT INTO students (student_id, name, email, password, university)
SELECT 'UM-DEMO-001', 'UniMart Demo Seller', 'demo@unimart.local',
       'demo1234', 'Chitkara University'
WHERE NOT EXISTS (
    SELECT 1
    FROM students
    WHERE email = 'demo@unimart.local'
);

INSERT INTO products (name, category, price, product_condition, seller_id)
SELECT sample.name, sample.category, sample.price,
       sample.product_condition, seller.user_id
FROM students AS seller
CROSS JOIN (
    SELECT 'Wireless Mouse' AS name, 'Electronics' AS category,
           799.00 AS price, 'New' AS product_condition
    UNION ALL
    SELECT 'Bluetooth Headphones', 'Electronics', 1499.00, 'New'
    UNION ALL
    SELECT 'Scientific Calculator', 'Electronics', 899.00, 'Second-hand'
    UNION ALL
    SELECT 'USB-C Hub', 'Electronics', 1299.00, 'New'
    UNION ALL
    SELECT 'Introduction to Algorithms', 'Books', 1200.00, 'Second-hand'
    UNION ALL
    SELECT 'Database System Concepts', 'Books', 950.00, 'Second-hand'
    UNION ALL
    SELECT 'Clean Code', 'Books', 800.00, 'Second-hand'
    UNION ALL
    SELECT 'Engineering Mathematics', 'Books', 500.00, 'Second-hand'
    UNION ALL
    SELECT 'Campus Hoodie', 'Fashion', 799.00, 'New'
    UNION ALL
    SELECT 'Denim Jacket', 'Fashion', 999.00, 'Second-hand'
    UNION ALL
    SELECT 'Running Sneakers', 'Fashion', 1499.00, 'New'
    UNION ALL
    SELECT 'Classic T-Shirt', 'Fashion', 399.00, 'New'
) AS sample
WHERE seller.email = 'demo@unimart.local'
  AND NOT EXISTS (
      SELECT 1
      FROM products AS existing
      WHERE existing.name = sample.name
        AND existing.category = sample.category
        AND existing.seller_id = seller.user_id
        AND existing.available = TRUE
  );


-- ==========================================
-- SCHEMA CREATION COMPLETED
-- ==========================================

SELECT 'UniMart database created successfully!'
AS Message;
