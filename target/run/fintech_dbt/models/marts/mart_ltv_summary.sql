
  
    
    

    create  table
      "fintech_ltv"."main"."mart_ltv_summary__dbt_tmp"
  
    as (
      -- models/marts/mart_ltv_summary.sql
SELECT
    Location,
    Income_Level,
    SUM(Total_Spent) AS Total_Spent_Sum,
    AVG(LTV) AS Avg_LTV,
    SUM(Total_Transactions) AS Total_Transactions_Sum,
    AVG(Customer_Satisfaction_Score) AS Avg_Customer_Satisfaction
FROM "fintech_ltv"."main"."int_customer_metrics"
GROUP BY Location, Income_Level
ORDER BY Avg_LTV DESC
    );
  
  