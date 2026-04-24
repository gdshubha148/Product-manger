-- ============================================
-- MySQL Setup Script for Product REST API
-- Run this in MySQL Workbench before starting
-- the Spring Boot application.
-- ============================================

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS mydb;

-- Step 2: Use the database
USE mydb;

-- Step 3: Create the product table
-- (Spring JPA with ddl-auto=update will also create this automatically,
--  but it's good practice to have it ready)
CREATE TABLE IF NOT EXISTS product (
    id    INT          NOT NULL AUTO_INCREMENT,
    name  VARCHAR(255) NOT NULL,
    price FLOAT        NOT NULL,
    PRIMARY KEY (id)
);

-- Step 4: Insert sample data
INSERT INTO product (name, price) VALUES
    ('vivo',     33.45),
    ('oneplus',  444.1),
    ('samsung',  22.33),
    ('oppo',     111.45),
    ('Mi',       33.45),
    ('iPhone X', 313.45);

-- Step 5: Verify
SELECT * FROM product;
