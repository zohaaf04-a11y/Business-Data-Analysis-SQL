-- ==========================================
-- Module 13: Window Functions
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Rank orders by sales (highest sales gets Rank 1)
SELECT
    order_id,
    customer_name,
    sales,
    RANK() OVER (ORDER BY sales DESC) AS sales_rank
FROM orders;

-- 2. Dense Rank by sales
SELECT
    order_id,
    customer_name,
    sales,
    DENSE_RANK() OVER (ORDER BY sales DESC) AS dense_sales_rank
FROM orders;

-- 3. Row Number
SELECT
    order_id,
    customer_name,
    sales,
    ROW_NUMBER() OVER (ORDER BY sales DESC) AS row_num
FROM orders;

-- 4. Rank customers within each region
SELECT
    region,
    customer_name,
    sales,
    RANK() OVER (
        PARTITION BY region
        ORDER BY sales DESC
    ) AS regional_rank
FROM orders;

-- 5. Running total of sales
SELECT
    order_date,
    sales,
    SUM(sales) OVER (
        ORDER BY order_date
    ) AS running_total
FROM orders;

-- 6. Average sales of all orders
SELECT
    order_id,
    sales,
    AVG(sales) OVER () AS overall_average
FROM orders;

-- 7. Compare each order with average sales
SELECT
    order_id,
    sales,
    AVG(sales) OVER () AS average_sales,
    sales - AVG(sales) OVER () AS difference_from_average
FROM orders;