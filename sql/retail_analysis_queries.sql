-- SQL Analysis Queries for Retail Sales and Customer Churn Analytics

-- 1. Basic business KPIs
SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT stock_code) AS total_products,
    ROUND(AVG(revenue), 2) AS average_line_revenue
FROM online_retail_cleaned;


-- 2. Monthly revenue trend
SELECT
    invoice_year_month,
    ROUND(SUM(revenue), 2) AS monthly_revenue,
    COUNT(DISTINCT invoice_no) AS monthly_orders,
    COUNT(DISTINCT customer_id) AS monthly_customers
FROM online_retail_cleaned
GROUP BY invoice_year_month
ORDER BY invoice_year_month;


-- 3. Top 10 customers by revenue
SELECT
    customer_id,
    ROUND(SUM(revenue), 2) AS total_customer_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    SUM(quantity) AS total_quantity
FROM online_retail_cleaned
GROUP BY customer_id
ORDER BY total_customer_revenue DESC
LIMIT 10;


-- 4. Top 10 products by revenue
SELECT
    stock_code,
    description,
    ROUND(SUM(revenue), 2) AS total_product_revenue,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM online_retail_cleaned
GROUP BY stock_code, description
ORDER BY total_product_revenue DESC
LIMIT 10;


-- 5. Top 10 countries by revenue
SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM online_retail_cleaned
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 10;


-- 6. Average order value
SELECT
    ROUND(SUM(revenue) / COUNT(DISTINCT invoice_no), 2) AS average_order_value
FROM online_retail_cleaned;


-- 7. Revenue by day of week
SELECT
    invoice_day_name,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM online_retail_cleaned
GROUP BY invoice_day_name
ORDER BY total_revenue DESC;


-- 8. Revenue by hour
SELECT
    invoice_hour,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM online_retail_cleaned
GROUP BY invoice_hour
ORDER BY invoice_hour;


-- 9. One-time customers
SELECT
    COUNT(*) AS one_time_customers
FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice_no) AS order_count
    FROM online_retail_cleaned
    GROUP BY customer_id
    HAVING order_count = 1
);


-- 10. Repeat customers
SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice_no) AS order_count
    FROM online_retail_cleaned
    GROUP BY customer_id
    HAVING order_count > 1
);


-- 11. Customer ranking using CTE and window function
WITH customer_revenue AS (
    SELECT
        customer_id,
        ROUND(SUM(revenue), 2) AS total_revenue,
        COUNT(DISTINCT invoice_no) AS total_orders
    FROM online_retail_cleaned
    GROUP BY customer_id
)

SELECT
    customer_id,
    total_revenue,
    total_orders,
    RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank
FROM customer_revenue
LIMIT 20;


-- 12. Product ranking using CTE and window function
WITH product_revenue AS (
    SELECT
        stock_code,
        description,
        ROUND(SUM(revenue), 2) AS total_revenue,
        SUM(quantity) AS total_quantity
    FROM online_retail_cleaned
    GROUP BY stock_code, description
)

SELECT
    stock_code,
    description,
    total_revenue,
    total_quantity,
    RANK() OVER (ORDER BY total_revenue DESC) AS product_rank
FROM product_revenue
LIMIT 20;