
  
    
    

    create  table
      "fintech_ltv"."main"."stg_customers__dbt_tmp"
  
    as (
      SELECT
    customer_id,
    age,
    location,
    income_level,
    total_transactions,
    avg_transaction_value,
    total_spent,
    max_transaction_value,
    min_transaction_value,
    active_days,
    last_transaction_days_ago,
    loyalty_points_earned,
    referral_count,
    cashback_received,
    app_usage_frequency,
    preferred_payment_method,
    support_tickets_raised,
    issue_resolution_time,
    customer_satisfaction_score,
    ltv
FROM "fintech_ltv"."main_main_fintech_ltv"."digital_wallet_ltv_dataset"
    );
  
  