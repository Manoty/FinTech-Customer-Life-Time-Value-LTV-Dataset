# Business Insights – Customer LTV Analysis

## 1. Overview

This analysis summarizes the Customer Lifetime Value (LTV), transaction behavior, engagement, and satisfaction across different customer segments. Customers are segmented by **Location** (Urban, Suburban, Rural) and **Income Level** (Low, Middle, High).

The objective is to identify which customer segments drive the most value, understand their behavior, and provide actionable recommendations to enhance retention, engagement, and revenue growth.

---

## 2. Key Metrics by Segment

The summary table captures key metrics for each segment, including the number of customers, average and total LTV, transaction metrics, engagement, and satisfaction.

- **Number of Customers:** Suburban and Urban segments have the largest number of customers, while Rural segments are slightly smaller but still substantial.  
- **Average LTV:** Middle-income customers in Suburban areas have the highest average LTV, approximately 530,000. Rural middle-income customers are close behind, averaging around 525,000. Low-income segments consistently have lower LTVs.  
- **Total LTV:** Urban and Suburban middle-income segments contribute the most to total LTV due to a combination of customer count and higher average LTVs.  
- **Transaction Metrics:** High-income customers have higher maximum transaction values, but middle-income segments have the highest total spending overall. Average transaction values are similar across locations with minor differences.  
- **Engagement Metrics:** Suburban and Urban customers show higher average active days and app usage frequency, suggesting stronger engagement. Loyalty points earned align with these patterns.  
- **Customer Satisfaction:** Satisfaction scores are fairly stable across all segments, ranging roughly between 5.3 and 5.6, with slightly higher satisfaction in Suburban and Urban middle-income customers.

---

## 3. Segment Highlights

1. **Suburban, Middle-Income Customers:**  
   This segment has the highest average and total LTV, indicating that they are the most valuable group. They also exhibit high transaction volumes and engagement metrics. This makes them an ideal target for loyalty programs, premium services, and personalized offers to further increase value.

2. **Rural, Middle-Income Customers:**  
   These customers have strong average LTV, only slightly lower than the Suburban middle-income segment. However, their engagement metrics, such as app usage and active days, are lower. There is an opportunity to increase their lifetime value through targeted marketing campaigns, promotions, and engagement incentives.

3. **Urban, High-Income Customers:**  
   High-income Urban customers tend to make larger individual transactions but show lower average active days. This suggests that upselling opportunities and personalized engagement strategies could help increase their overall value without relying solely on frequency.

4. **Low-Income Segments (Rural and Suburban):**  
   Low-income segments have lower average LTV, but they still make up a significant portion of the total customer base. These segments could benefit from referral programs, engagement campaigns, and promotions to increase transaction activity and overall lifetime value.

---

## 4. Recommendations

- **Focus retention efforts on Suburban and Urban middle-income customers.** These segments provide the highest returns and should be prioritized for loyalty programs, premium offerings, and personalized engagement.  
- **Increase engagement for Rural customers.** Target campaigns to encourage more app usage, loyalty program participation, and transactions.  
- **Upsell high-income Urban customers.** Offer premium services, personalized promotions, and incentives to increase their active days and overall LTV.  
- **Monitor and grow Low-income segments.** Use targeted promotions and referral campaigns to boost engagement and contribution to total LTV.  
- **Track LTV over time.** Regularly update the `mart_ltv_summary` table to monitor trends, identify emerging high-value segments, and evaluate the impact of strategies.  
- **Use these insights to inform marketing, engagement, and retention strategies aimed at maximizing customer lifetime value.**

---

## 5. Next Steps

1. Validate insights with raw transaction and engagement data if deeper trends are needed.  
2. Consider integrating additional behavioral metrics, such as referrals, cashback redemption, and support interactions, into the summary table for richer insights.  
3. Use these insights to guide strategy and decision-making to maximize customer lifetime value.
