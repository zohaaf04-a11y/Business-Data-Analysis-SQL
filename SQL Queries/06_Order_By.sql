-- ==========================================
-- Module 6: ORDER BY
-- Project: Business Data Analysis using SQL
-- ==========================================

-- Sort sales from highest to lowest
SELECT
    order_id,
    customer_name,
    sales
FROM orders
ORDER BY sales DESC;

-- Sort sales from lowest to highest
SELECT
    order_id,
    customer_name,
    sales
FROM orders
ORDER BY sales ASC;

-- Top 10 highest sales
SELECT
    order_id,
    customer_name,
    sales
FROM orders
ORDER BY sales DESC
LIMIT 10;

-- Top 10 highest profits
SELECT
    order_id,
    product_name,
    profit
FROM orders
ORDER BY profit DESC
LIMIT 10;

-- Top 10 biggest losses
SELECT
    order_id,
    product_name,
    profit
FROM orders
ORDER BY profit ASC
LIMIT 10;