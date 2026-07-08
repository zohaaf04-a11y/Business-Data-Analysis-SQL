-- ==========================================
-- Module 9: String Functions
-- Project: Business Data Analysis using SQL
-- ==========================================

-- 1. Convert customer names to uppercase
SELECT
    customer_name,
    UPPER(customer_name) AS upper_name
FROM orders;

-- 2. Convert customer names to lowercase
SELECT
    customer_name,
    LOWER(customer_name) AS lower_name
FROM orders;

-- 3. Find the length of each customer name
SELECT
    customer_name,
    LENGTH(customer_name) AS name_length
FROM orders;

-- 4. Display the first 5 characters of each product name
SELECT
    product_name,
    LEFT(product_name, 5) AS first_five_characters
FROM orders;

-- 5. Display the last 5 characters of each product name
SELECT
    product_name,
    RIGHT(product_name, 5) AS last_five_characters
FROM orders;

-- 6. Extract the first 10 characters of each product name
SELECT
    product_name,
    SUBSTRING(product_name, 1, 10) AS short_name
FROM orders;

-- 7. Combine city and state into one column
SELECT
    city,
    state_province,
    CONCAT(city, ', ', state_province) AS location
FROM orders;

-- 8. Replace the word 'Office' with 'Workplace' in the category column
SELECT
    category,
    REPLACE(category, 'Office', 'Workplace') AS new_category
FROM orders;

-- 9. Remove leading and trailing spaces (useful for dirty data)
SELECT
    customer_name,
    TRIM(customer_name) AS trimmed_name
FROM orders;

-- 10. Count the number of characters in each product name
SELECT
    product_name,
    LENGTH(product_name) AS product_name_length
FROM orders
ORDER BY product_name_length DESC;