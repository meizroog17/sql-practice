-- =====================================================
-- SQL Practice 01: GROUP BY, ORDER BY, aggregates
-- Database: SalesExplorer | Table: sales_orders
-- =====================================================

-- Q1: Total quantity sold per category, biggest first
SELECT
    category,
    SUM(quantity) AS total_quantity
FROM sales_orders
GROUP BY category
ORDER BY total_quantity DESC;

-- Q2: Number of orders per customer, most orders first (ties sorted by name A-Z)
SELECT
    customer_name,
    COUNT(*) AS number_of_orders
FROM sales_orders
GROUP BY customer_name
ORDER BY number_of_orders DESC, customer_name;

-- Q3: Average order value per region, highest first
SELECT
    region,
    ROUND(AVG(quantity * unit_price), 2) AS avg_order_value
FROM sales_orders
GROUP BY region
ORDER BY avg_order_value DESC, region;

-- Q4: Total sales per category and product, category A-Z, then biggest total first
SELECT
    category,
    product_name,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
GROUP BY category, product_name
ORDER BY category, total_sales DESC;
-- Q5: Customers with total sales above 1000, biggest first
SELECT
    customer_name,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
GROUP BY customer_name
HAVING SUM(quantity * unit_price) > 1000
ORDER BY total_sales DESC;
-- Q5: Customers with total sales above 1000, biggest first
SELECT
    customer_name,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
GROUP BY customer_name
HAVING SUM(quantity * unit_price) > 1000
ORDER BY total_sales DESC;

-- Q6: Regions with total sales above 2000, biggest first
SELECT
    region,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
GROUP BY region
HAVING SUM(quantity * unit_price) > 2000
ORDER BY total_sales DESC;

-- Q7: Customers with more than 2 orders, sorted by name A-Z
SELECT
    customer_name,
    COUNT(*) AS number_of_orders
FROM sales_orders
GROUP BY customer_name
HAVING COUNT(*) > 2
ORDER BY customer_name;

-- Q8: WHERE + HAVING together: North and East orders only,
-- customers with total sales above 500, biggest first
SELECT
    customer_name,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
WHERE region IN ('North', 'East')
GROUP BY customer_name
    -- Q9: East region orders with an order total above 500, biggest first
-- (row-level filter with WHERE, no grouping needed)
SELECT
    order_id,
    customer_name,
    product_name,
    quantity * unit_price AS order_total
FROM sales_orders
WHERE region = 'East'
  AND quantity * unit_price > 500
ORDER BY order_total DESC;
HAVING SUM(quantity * unit_price) > 500
ORDER BY total_sales DESC;
-- Q1: Orders with quantity greater than 1, largest first
SELECT
    order_id,
    customer_name,
    quantity
FROM sales_orders
WHERE quantity > 1
ORDER BY quantity DESC;
-- Q2: Total quantity per region
SELECT region, SUM(quantity) AS total_quantity
FROM sales_orders
GROUP BY region
ORDER BY total_quantity DESC;

-- Q3: Regions with total quantity above 10
SELECT region, SUM(quantity) AS total_quantity
FROM sales_orders
GROUP BY region
HAVING SUM(quantity) > 10
ORDER BY total_quantity DESC;

-- Q4: Orders with quantity above 1, regions with total above 5
SELECT region, SUM(quantity) AS total_quantity
FROM sales_orders
WHERE quantity > 1
GROUP BY region
HAVING SUM(quantity) > 5
ORDER BY total_quantity DESC;
-- SQL practice case: bike shop manager's sales report
USE SalesExplorer;

-- 1. Data check: any orders missing quantity or unit price?
SELECT
    order_id,
    quantity,
    unit_price
FROM sales_orders
WHERE quantity IS NULL
   OR unit_price IS NULL;

-- 2. Product list: different products with "Bike " in the name
SELECT DISTINCT
    product_name
FROM sales_orders
WHERE product_name LIKE '%Bike %'
ORDER BY product_name;

-- 3. The 3 biggest orders by value in the East region
SELECT TOP 3
    order_id,
    customer_name,
    quantity * unit_price AS order_total
FROM sales_orders
WHERE region = 'East'
ORDER BY order_total DESC;

-- 4. Category performance: number of orders and total sales
SELECT
    category,
    COUNT(*) AS order_count,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
GROUP BY category
ORDER BY total_sales DESC;

-- 5. Top 3 customers spending more than 1000, excluding Clothing
SELECT TOP 3
    customer_name,
    COUNT(*) AS order_count,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
WHERE category <> 'Clothing'
GROUP BY customer_name
HAVING SUM(quantity * unit_price) > 1000
ORDER BY total_sales DESC;
-- Q3: Number of orders and total sales for each order level
-- High: 1000 or more | Medium: 100 to below 1000 | Low: below 100
SELECT
    CASE
        WHEN quantity * unit_price >= 1000 THEN 'High'
        WHEN quantity * unit_price >= 100  THEN 'Medium'
        ELSE 'Low'
    END AS order_level,
    COUNT(*) AS orders_count,
    SUM(quantity * unit_price) AS total_sales
FROM sales_orders
GROUP BY
    CASE
        WHEN quantity * unit_price >= 1000 THEN 'High'
        WHEN quantity * unit_price >= 100  THEN 'Medium'
        ELSE 'Low'
    END
ORDER BY total_sales DESC;
-- Q5: Number of large orders (1000 or more) vs other orders, by region
SELECT
    region,
    SUM(CASE WHEN quantity * unit_price >= 1000 THEN 1 ELSE 0 END) AS high_orders,
    SUM(CASE WHEN quantity * unit_price < 1000 THEN 1 ELSE 0 END) AS other_orders
FROM sales_orders
GROUP BY region
ORDER BY other_orders DESC;
-- Final challenge: region performance summary
SELECT
    region,
    COUNT(*) AS orders_count,
    SUM(quantity * unit_price) AS total_sales,
    SUM(CASE WHEN quantity * unit_price >= 1000 THEN 1 ELSE 0 END) AS high_orders,
    CASE WHEN SUM(quantity * unit_price) >= 2000 THEN 'Strong'
         ELSE 'Normal'
    END AS region_level
FROM sales_orders
GROUP BY region
ORDER BY total_sales DESC;
SELECT
    region,
    SUM(quantity * unit_price) AS total_sales,
    COUNT(*) AS total_orders
FROM sales_orders
WHERE quantity > 1
GROUP BY region
HAVING SUM(quantity * unit_price) > 500
ORDER BY total_sales DESC;
