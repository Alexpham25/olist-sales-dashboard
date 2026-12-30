## Repeat-customer rate (the last KPI)
WITH orders_per_customer AS (
    SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS n_orders
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT 
COUNT(*) AS total_customers,
    SUM(
        CASE
            WHEN n_orders > 1 THEN 1
            ELSE 0
        END
    ) AS repeat_customers,
    ROUND(
        AVG(
            CASE
                WHEN n_orders > 1 THEN 1
                ELSE 0
            END
        ) * 100,
        1
    ) AS repeat_pct
FROM orders_per_customer;