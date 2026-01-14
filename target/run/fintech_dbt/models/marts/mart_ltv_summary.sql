
  
    
    

    create  table
      "fintech_ltv"."main"."mart_ltv_summary__dbt_tmp"
  
    as (
      WITH customer_metrics AS (
    SELECT
        Location,
        Income_Level,
        Total_Transactions,
        Avg_Transaction_Value,
        Max_Transaction_Value,
        Min_Transaction_Value,
        Total_Spent,
        Active_Days,
        Loyalty_Points_Earned,
        CASE App_Usage_Frequency
            WHEN 'Daily' THEN 30
            WHEN 'Weekly' THEN 4
            WHEN 'Monthly' THEN 1
            ELSE 0
        END AS App_Usage_Frequency_Num,
        Customer_Satisfaction_Score,
        LTV
    FROM "fintech_ltv"."main"."int_customer_metrics"
)

SELECT
    Location,
    Income_Level,

    -- LTV Metrics
    COUNT(*) AS Num_Customers,
    AVG(LTV) AS Avg_LTV,
    MIN(LTV) AS Min_LTV,
    MAX(LTV) AS Max_LTV,
    SUM(LTV) AS Total_LTV,

    -- Transaction Metrics
    SUM(Total_Transactions) AS Total_Transactions_Sum,
    AVG(Total_Transactions) AS Avg_Transactions_Per_Customer,
    AVG(Avg_Transaction_Value) AS Avg_Transaction_Value_Per_Customer,
    MAX(Max_Transaction_Value) AS Max_Transaction_Value,
    MIN(Min_Transaction_Value) AS Min_Transaction_Value,
    SUM(Total_Spent) AS Total_Spent_Sum,
    AVG(Total_Spent) AS Avg_Spent_Per_Customer,

    -- Engagement Metrics
    AVG(Active_Days) AS Avg_Active_Days,
    AVG(Loyalty_Points_Earned) AS Avg_Loyalty_Points,
    AVG(App_Usage_Frequency_Num) AS Avg_App_Usage_Frequency,

    -- Customer Satisfaction
    AVG(Customer_Satisfaction_Score) AS Avg_Customer_Satisfaction

FROM customer_metrics
GROUP BY Location, Income_Level
ORDER BY Avg_LTV DESC
    );
  
  