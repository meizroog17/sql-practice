
-- Date functions practice
USE SalesExplorer;

-- 1. Split order_date into year, month number and month name
SELECT
    order_id,
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    DATENAME(month, order_date) AS month_name
FROM sales_orders;

-- 2. Total sales per month, in calendar order
SELECT
    DATENAME(month, order_date) AS order_month,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
GROUP BY DATENAME(month, order_date), MONTH(order_date)
ORDER BY MONTH(order_date);
-- Date functions practice (SQL Server)
USE SalesExplorer;

-- 1. How many days ago was each order placed? (newest first)
SELECT
    order_id,
    order_date,
    DATEDIFF(day, order_date, GETDATE()) AS days_ago
FROM sales_orders
ORDER BY days_ago ASC;

-- 2. Orders placed more than 650 days ago (oldest first)
SELECT
    order_id,
    customer_name,
    order_date,
    DATEDIFF(day, order_date, GETDATE()) AS days_ago
FROM sales_orders
WHERE DATEDIFF(day, order_date, GETDATE()) > 650
ORDER BY days_ago DESC;

-- 3. Days since each customer's last order (longest away first)
SELECT
    customer_name,
    MAX(order_date) AS last_order_date,
    DATEDIFF(day, MAX(order_date), GETDATE()) AS days_since_last_order
FROM sales_orders
GROUP BY customer_name
ORDER BY days_since_last_order DESC;
-- 4. Customers with no order in more than 630 days
SELECT
    customer_name,
    MAX(order_date) AS last_order_date,
    DATEDIFF(day, MAX(order_date), GETDATE()) AS days_since_last_order
FROM sales_orders
GROUP BY customer_name
HAVING DATEDIFF(day, MAX(order_date), GETDATE()) > 630
ORDER BY days_since_last_order DESC;
-- 6. Orders placed in February 2025 (oldest first)
SELECT
    order_id,
    customer_name,
    order_date
FROM sales_orders
WHERE order_date >= '2025-02-01'
  AND order_date <  '2025-03-01'
ORDER BY order_date ASC;
-- 7. Monthly orders and sales, March to April 2025
SELECT
    DATENAME(month, order_date) AS month_name,
    COUNT(*) AS orders_count,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
WHERE order_date >= '2025-03-01'
  AND order_date <  '2025-05-01'
GROUP BY MONTH(order_date), DATENAME(month, order_date)
ORDER BY MONTH(order_date);
