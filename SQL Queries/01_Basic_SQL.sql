-- ==========================================
-- Module 1: Basic SQL
-- Project: Business Data Analysis using SQL
-- ==========================================

-- View all records
SELECT *
FROM orders;

-- View first 10 rows
SELECT *
FROM orders
LIMIT 10;

-- View selected columns
SELECT
    order_id,
    customer_name,
    sales
FROM orders;

-- Show unique regions
SELECT DISTINCT region
FROM orders;

-- Show unique categories
SELECT DISTINCT category
FROM orders;