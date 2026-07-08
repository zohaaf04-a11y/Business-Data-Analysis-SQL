-- ==========================================
-- Module 12: Common Table Expressions (CTEs)
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Customers with sales above average
WITH AverageSales AS (
    SELECT AVG(sales) AS avg_sales
    FROM orders
)
SELECT
    order_id,
    customer_name,
    sales
FROM orders
WHERE sales > (SELECT avg_sales FROM AverageSales);

-- 2. Total sales by region using CTE
WITH RegionalSales AS (
    SELECT
        region,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY region
)
SELECT *
FROM RegionalSales;

-- 3. Find the region with the highest sales
WITH RegionalSales AS (
    SELECT
        region,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY region
)
SELECT *
FROM RegionalSales
ORDER BY total_sales DESC
LIMIT 1;

-- 4. Average profit by category
WITH CategoryProfit AS (
    SELECT
        category,
        AVG(profit) AS average_profit
    FROM orders
    GROUP BY category
)
SELECT *
FROM CategoryProfit;

-- 5. Categories with average profit greater than 30
WITH CategoryProfit AS (
    SELECT
        category,
        AVG(profit) AS average_profit
    FROM orders
    GROUP BY category
)
SELECT *
FROM CategoryProfit
WHERE average_profit > 30;