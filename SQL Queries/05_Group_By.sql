-- ==========================================
-- Module 5: GROUP BY
-- Project: Business Data Analysis using SQL
-- ==========================================

-- Total Sales by Region
SELECT
    region,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region;

-- Number of Orders by Region
SELECT
    region,
    COUNT(*) AS total_orders
FROM orders
GROUP BY region;

-- Average Sales by Region
SELECT
    region,
    AVG(sales) AS average_sales
FROM orders
GROUP BY region;

-- Total Profit by Region
SELECT
    region,
    SUM(profit) AS total_profit
FROM orders
GROUP BY region;

-- Total Sales by Category
SELECT
    category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY category;