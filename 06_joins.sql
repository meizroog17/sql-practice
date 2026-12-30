-- INNER JOIN: only matching rows
SELECT o.order_id, c.customer_name, o.amount
FROM practice_orders AS o
INNER JOIN practice_customers AS c
    ON o.customer_id = c.customer_id;

-- LEFT JOIN + IS NULL: customers with no orders
SELECT c.customer_name
FROM practice_customers AS c
LEFT JOIN practice_orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- LEFT JOIN + GROUP BY: totals per customer
SELECT c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_sales,
    COUNT(o.order_id) AS orders_count
FROM practice_customers AS c
LEFT JOIN practice_orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_sales DESC;

-- FULL JOIN: all rows from both tables
SELECT o.order_id, c.customer_name, o.amount
FROM practice_orders AS o
FULL JOIN practice_customers AS c
    ON c.customer_id = o.customer_id;
