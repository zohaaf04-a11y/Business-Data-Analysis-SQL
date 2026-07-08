-- ==========================================
-- Module 14: Business Analysis
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Top 10 customers by total sales
SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 2. Top 10 most profitable products
SELECT
    product_name,
    SUM(profit) AS total_profit
FROM orders
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 3. Top 10 loss-making products
SELECT
    product_name,
    SUM(profit) AS total_loss
FROM orders
GROUP BY product_name
ORDER BY total_loss ASC
LIMIT 10;

-- 4. Total sales by region
SELECT
    region,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- 5. Total profit by region
SELECT
    region,
    SUM(profit) AS total_profit
FROM orders
GROUP BY region
ORDER BY total_profit DESC;

-- 6. Sales by category
SELECT
    category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- 7. Profit by category
SELECT
    category,
    SUM(profit) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC;

-- 8. Sales by segment
SELECT
    segment,
    SUM(sales) AS total_sales
FROM orders
GROUP BY segment
ORDER BY total_sales DESC;

-- 9. Average shipping time by ship mode
SELECT
    ship_mode,
    AVG(DATEDIFF(ship_date, order_date)) AS average_shipping_days
FROM orders
GROUP BY ship_mode;

-- 10. Top 10 cities by sales
SELECT
    city,
    SUM(sales) AS total_sales
FROM orders
GROUP BY city
ORDER BY total_sales DESC
LIMIT 10;
