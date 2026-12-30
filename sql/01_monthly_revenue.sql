CREATE DATABASE olist;
SHOW DATABASES;
USE olist;
SELECT COUNT(*) FROM orders;       -- expect 99441
SELECT COUNT(*) FROM order_items;  -- expect 112650
DESCRIBE orders;
## Monthly Revenue 
USE olist;
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(DISTINCT o.order_id)                      AS orders,
    ROUND(SUM(oi.price), 2)                         AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;
## Average order value 
WITH delivered_totals AS (
    SELECT
        ROUND(SUM(oi.price), 2) AS total_revenue,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM orders AS o
    JOIN order_items AS oi
      ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
)
SELECT
    total_revenue,
    total_orders,
    ROUND(total_revenue / NULLIF(total_orders, 0), 2) AS aov
FROM delivered_totals;
## match more hint directly
SELECT
    ROUND(SUM(oi.price), 2) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS aov
FROM orders AS o
JOIN order_items AS oi
  ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';