SELECT
    customer_id,
    total_transactions,
    total_spent,
    avg_transaction_value,
    max_transaction_value,
    min_transaction_value,
    active_days,
    last_transaction_days_ago,
    loyalty_points_earned,
    referral_count,
    cashback_received,
    app_usage_frequency,
    support_tickets_raised,
    issue_resolution_time,
    customer_satisfaction_score,
    ltv,
    -- New metrics
    total_spent / NULLIF(active_days,0) AS avg_daily_spend,
    total_transactions / NULLIF(active_days,0) AS avg_txns_per_day
FROM {{ ref('stg_customers') }}
