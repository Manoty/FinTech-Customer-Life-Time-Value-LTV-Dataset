# FinTech Customer Lifetime Value (LTV) Analysis

## Project Overview
This project is designed to calculate and analyze **Customer Lifetime Value (LTV)** for a fintech platform. It uses **dbt** for transforming raw customer data into structured metrics and insights that inform marketing, engagement, and retention strategies.

The project leverages a **DuckDB database** and dbt models to generate:
- Staging tables (`stg_customers`)
- Intermediate metrics (`int_customer_metrics`)
- Aggregated LTV summary tables (`mart_ltv_summary`)
- Business insights and recommendations (Markdown analysis)

---

## Folder Structure



fintech_dbt/
├── analysis/
│ └── business_insights.md # Segment-level LTV analysis and recommendations
├── data/
│ └── raw/ # Optional: place raw CSVs or datasets here
├── models/
│ ├── marts/
│ │ └── mart_ltv_summary.sql
│ ├── staging/
│ │ └── stg_customers.sql
│ └── int_customer_metrics.sql
├── seeds/
│ └── digital_wallet_ltv_dataset.csv
├── tests/ # Optional: add dbt tests for data validation
├── dbt_project.yml
├── profiles.yml # dbt connection profile (not committed for security)
└── README.md


---

## Setup Instructions

1. **Clone the repository**


git clone https://github.com/Manoty/FinTech-Customer-Life-Time-Value-LTV-Dataset.git
cd FinTech-Customer-Life-Time-Value-LTV-Dataset


Activate Python environment (if using virtualenv/conda)

conda activate dbt-env
# or python -m venv dbt-env && source dbt-env/Scripts/activate


Install dependencies

pip install dbt-duckdb duckdb pandas


Set up dbt profile

Update profiles.yml with the DuckDB path:

fintech_dbt:
  target: dev
  outputs:
    dev:
      type: duckdb
      path: ./fintech_ltv.duckdb

Running the Project

Clean previous runs

dbt clean


Load seed data

dbt seed --full-refresh


Run all models

dbt run


Check output

SELECT * FROM mart_ltv_summary LIMIT 20;


You can also connect with Python:

import duckdb
conn = duckdb.connect("fintech_ltv.duckdb")
result = conn.execute("SELECT * FROM mart_ltv_summary LIMIT 20").fetchall()
for row in result:
    print(row)


Generate dbt documentation (optional)

dbt docs generate
dbt docs serve

Project Flow

Staging (stg_customers)

Cleans and standardizes raw customer data.

Ensures consistent naming and data types.

Intermediate Metrics (int_customer_metrics)

Computes transaction, engagement, and LTV metrics at the customer level.

LTV Summary (mart_ltv_summary)

Aggregates metrics by Location and Income_Level.

Produces averages, totals, and counts for strategic insights.

Business Insights (analysis/business_insights.md)

Provides segment-level highlights.

Recommends marketing, engagement, and retention strategies.

Key Metrics Captured

LTV Metrics: Avg LTV, Min/Max LTV, Total LTV, Num Customers

Transaction Metrics: Total Transactions, Avg Transaction Value, Max/Min Transaction Value, Total Spent

Engagement Metrics: Avg Active Days, Avg App Usage Frequency, Loyalty Points Earned

Customer Satisfaction Metrics: Avg Customer Satisfaction Score

These metrics enable segmentation analysis for tailored customer strategies.

Recommendations

Use high-value segments (Urban/High Income) for premium offerings and loyalty campaigns.

Engage low-LTV segments (Rural/Low Income) with educational campaigns and promotions.

Monitor trends monthly to adjust marketing and retention strategies.

Notes

All transformations are done in dbt using DuckDB, ensuring reproducibility.

The analysis folder is separate from models to keep insights and narrative distinct.

Ensure digital_wallet_ltv_dataset.csv is up-to-date to reflect accurate LTV calculations.

License

This project is for educational and analytical purposes. Use responsibly.# FinTech-Customer-Life-Time-Value-LTV-Dataset
