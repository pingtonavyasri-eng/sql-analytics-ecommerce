WITH customer_orders AS (
    SELECT
        user_id,
        COUNT(DISTINCT order_id) AS completed_orders
    FROM orders
    WHERE status = 'Completed'
    GROUP BY user_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN completed_orders >= 2 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(
        100.0 * SUM(CASE WHEN completed_orders >= 2 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_purchase_rate_pct
FROM customer_orders;