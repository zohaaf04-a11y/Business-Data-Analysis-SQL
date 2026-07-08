-- ==========================================
-- Module 3: Advanced Filtering
-- Project: Business Data Analysis using SQL
-- ==========================================

-- High-value orders from the West region (AND)
SELECT
    order_id,
    customer_name,
    region,
    sales
FROM orders
WHERE region = 'West'
AND sales > 500;

-- Orders from East or West (OR)
SELECT
    order_id,
    customer_name,
    region
FROM orders
WHERE region = 'East'
OR region = 'West';

-- Orders from East, West, or South (IN)
SELECT
    order_id,
    customer_name,
    region
FROM orders
WHERE region IN ('East', 'West', 'South');

-- Orders with sales between 100 and 500 (BETWEEN)
SELECT
    order_id,
    customer_name,
    sales
FROM orders
WHERE sales BETWEEN 100 AND 500;

-- Customer names starting with M (LIKE)
SELECT
    customer_name
FROM orders
WHERE customer_name LIKE 'M%';

-- Cities ending with 'ville'
SELECT DISTINCT city
FROM orders
WHERE city LIKE '%ville';

-- Product names containing 'Chair'
SELECT
    product_name
FROM orders
WHERE product_name LIKE '%Chair%';