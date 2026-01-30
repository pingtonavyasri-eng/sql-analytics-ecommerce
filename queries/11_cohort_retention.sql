WITH cohorts AS (
    SELECT
        user_id,
        MIN(DATE_TRUNC('month', order_date)) AS cohort_month
    FROM orders
    WHERE status = 'Completed'
    GROUP BY user_id
),
activity AS (
    SELECT
        user_id,
        DATE_TRUNC('month', order_date) AS activity_month
    FROM orders
    WHERE status = 'Completed'
    GROUP BY user_id, DATE_TRUNC('month', order_date)
)
SELECT
    c.cohort_month::date AS cohort_month,
    a.activity_month::date AS activity_month,
    (EXTRACT(YEAR FROM a.activity_month) - EXTRACT(YEAR FROM c.cohort_month)) * 12 +
    (EXTRACT(MONTH FROM a.activity_month) - EXTRACT(MONTH FROM c.cohort_month)) AS month_number,
    COUNT(DISTINCT a.user_id) AS active_users
FROM cohorts c
JOIN activity a ON c.user_id = a.user_id
GROUP BY 1, 2, 3
ORDER BY 1, 3;