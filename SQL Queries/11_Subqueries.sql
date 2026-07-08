-- ==========================================
-- Module 11: Subqueries
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Orders with sales greater than the average sales
SELECT
    order_id,
    customer_name,
    sales
FROM orders
WHERE sales > (
    SELECT AVG(sales)
    FROM orders
);

-- 2. Orders with the maximum sales
SELECT
    order_id,
    customer_name,
    sales
FROM orders
WHERE sales = (
    SELECT MAX(sales)
    FROM orders
);

-- 3. Orders with the minimum profit
SELECT
    order_id,
    product_name,
    profit
FROM orders
WHERE profit = (
    SELECT MIN(profit)
    FROM orders
);

-- 4. Customers whose sales are above the average sales
SELECT
    customer_name,
    sales
FROM orders
WHERE sales > (
    SELECT AVG(sales)
    FROM orders
)
ORDER BY sales DESC;

-- 5. Products with profit greater than the average profit
SELECT
    product_name,
    profit
FROM orders
WHERE profit > (
    SELECT AVG(profit)
    FROM orders
)
ORDER BY profit DESC;