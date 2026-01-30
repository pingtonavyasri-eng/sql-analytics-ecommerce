SELECT
    user_id,
    MIN(DATE_TRUNC('month', order_date))::date AS cohort_month
FROM orders
WHERE status = 'Completed'
GROUP BY user_id
ORDER BY cohort_month, user_id;