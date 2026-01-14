
  
    
    

    create  table
      "fintech_ltv"."main"."int_customer_metrics__dbt_tmp"
  
    as (
      -- models/intermediate/int_customer_metrics.sql
SELECT
    Customer_ID,
    Age,
    Location,
    Income_Level,
    Total_Transactions,
    Avg_Transaction_Value,
    Max_Transaction_Value,
    Min_Transaction_Value,
    Total_Spent,
    Active_Days,
    Last_Transaction_Days_Ago,
    Loyalty_Points_Earned,
    Referral_Count,
    Cashback_Received,
    App_Usage_Frequency,
    Preferred_Payment_Method,
    Support_Tickets_Raised,
    Issue_Resolution_Time,
    Customer_Satisfaction_Score,
    LTV
FROM "fintech_ltv"."main"."stg_customers"
    );
  
  