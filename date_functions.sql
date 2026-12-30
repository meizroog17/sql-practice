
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
