-- ==========================================
-- Module 7: HAVING
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Regions with total sales greater than 500000
SELECT
    region,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region
HAVING SUM(sales) > 500000;

-- 2. Categories with average sales greater than 250
SELECT
    category,
    AVG(sales) AS average_sales
FROM orders
GROUP BY category
HAVING AVG(sales) > 250;

-- 3. Regions with more than 2500 orders
SELECT
    region,
    COUNT(*) AS total_orders
FROM orders
GROUP BY region
HAVING COUNT(*) > 2500;