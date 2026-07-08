-- ==========================================
-- Module 4: Aggregate Functions
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Count total orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 2. Calculate total sales
SELECT SUM(sales) AS total_sales
FROM orders;

-- 3. Calculate average sales
SELECT AVG(sales) AS average_sales
FROM orders;

-- 4. Find the minimum sales
SELECT MIN(sales) AS minimum_sales
FROM orders;

-- 5. Find the maximum sales
SELECT MAX(sales) AS maximum_sales
FROM orders;