-- ==========================================
-- Module 10: CASE WHEN
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Categorize sales as High, Medium, or Low
SELECT
    order_id,
    customer_name,
    sales,
    CASE
        WHEN sales >= 1000 THEN 'High Sales'
        WHEN sales >= 500 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS sales_category
FROM orders;

-- 2. Categorize profit as Profit or Loss
SELECT
    order_id,
    product_name,
    profit,
    CASE
        WHEN profit > 0 THEN 'Profit'
        WHEN profit < 0 THEN 'Loss'
        ELSE 'No Profit / No Loss'
    END AS profit_status
FROM orders;

-- 3. Categorize discount percentage
SELECT
    order_id,
    discount,
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.20 THEN 'Low Discount'
        ELSE 'High Discount'
    END AS discount_category
FROM orders;

-- 4. Count orders in each sales category
SELECT
    CASE
        WHEN sales >= 1000 THEN 'High Sales'
        WHEN sales >= 500 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS sales_category,
    COUNT(*) AS total_orders
FROM orders
GROUP BY sales_category;

-- 5. Total sales by sales category
SELECT
    CASE
        WHEN sales >= 1000 THEN 'High Sales'
        WHEN sales >= 500 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS sales_category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY sales_category;