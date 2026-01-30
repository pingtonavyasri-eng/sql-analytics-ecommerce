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
),
cohort_activity AS (
    SELECT
        c.cohort_month::date AS cohort_month,
        (EXTRACT(YEAR FROM a.activity_month) - EXTRACT(YEAR FROM c.cohort_month)) * 12 +
        (EXTRACT(MONTH FROM a.activity_month) - EXTRACT(MONTH FROM c.cohort_month)) AS month_number,
        COUNT(DISTINCT a.user_id) AS active_users
    FROM cohorts c
    JOIN activity a ON c.user_id = a.user_id
    GROUP BY 1, 2
),
cohort_size AS (
    SELECT
        cohort_month::date AS cohort_month,
        COUNT(DISTINCT user_id) AS cohort_users
    FROM cohorts
    GROUP BY 1
)
SELECT
    ca.cohort_month,
    ca.month_number,
    ca.active_users,
    cs.cohort_users,
    ROUND(100.0 * ca.active_users / NULLIF(cs.cohort_users, 0), 2) AS retention_pct
FROM cohort_activity ca
JOIN cohort_size cs ON ca.cohort_month = cs.cohort_month
ORDER BY ca.cohort_month, ca.month_number;