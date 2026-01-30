WITH last_purchase AS (
    SELECT
        user_id,
        MAX(order_date) AS last_order_date
    FROM orders
    WHERE status = 'Completed'
    GROUP BY user_id
),
ref_date AS (
    SELECT MAX(order_date) AS max_order_date
    FROM orders
    WHERE status = 'Completed'
)
SELECT
    u.user_id,
    u.full_name,
    lp.last_order_date,
    (r.max_order_date - lp.last_order_date) AS inactive_days
FROM users u
JOIN last_purchase lp ON u.user_id = lp.user_id
CROSS JOIN ref_date r
WHERE (r.max_order_date - lp.last_order_date) > 60
ORDER BY inactive_days DESC;
