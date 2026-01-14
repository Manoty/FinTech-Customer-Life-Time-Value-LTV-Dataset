SELECT
    location,
    income_level,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(total_spent) AS total_revenue,
    AVG(ltv) AS avg_ltv,
    AVG(avg_daily_spend) AS avg_daily_spend
FROM {{ ref('int_customer_metrics') }}
GROUP BY location, income_level
