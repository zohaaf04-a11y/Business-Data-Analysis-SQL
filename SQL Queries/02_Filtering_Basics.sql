-- ==========================================
-- Module 2: Filtering Data
-- ==========================================

-- Orders from the West region
SELECT *
FROM orders
WHERE region = 'West';

-- Orders with sales greater than 500
SELECT
    order_id,
    customer_name,
    sales
FROM orders
WHERE sales > 500;

-- Products with negative profit
SELECT
    order_id,
    product_name,
    profit
FROM orders
WHERE profit < 0;

-- Consumer segment orders
SELECT
    customer_name,
    segment,
    sales
FROM orders
WHERE segment = 'Consumer';