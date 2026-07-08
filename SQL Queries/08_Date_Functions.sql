-- ==========================================
-- Module 8: Date Functions
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Display the year of each order
SELECT
    order_id,
    order_date,
    YEAR(order_date) AS order_year
FROM orders;

-- 2. Display the month of each order
SELECT
    order_id,
    order_date,
    MONTH(order_date) AS order_month
FROM orders;

-- 3. Count orders by year
SELECT
    YEAR(order_date) AS order_year,
    COUNT(*) AS total_orders
FROM orders
GROUP BY YEAR(order_date);

-- 4. Total sales by year
SELECT
    YEAR(order_date) AS order_year,
    SUM(sales) AS total_sales
FROM orders
GROUP BY YEAR(order_date);

-- 5. Total sales by month
SELECT
    MONTH(order_date) AS order_month,
    SUM(sales) AS total_sales
FROM orders
GROUP BY MONTH(order_date)
ORDER BY order_month;