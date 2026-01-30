# E-Commerce Growth Analytics (SQL + Cohort Retention)

## Overview
This project is an end-to-end SQL analytics case study for an E-commerce platform.  
It focuses on revenue performance, customer purchasing behavior, retention trends, and cohort-based analysis using advanced SQL.

The highlight of this project is **cohort retention analysis**, where customers are grouped by their first purchase month and tracked across subsequent months to measure retention drop-offs.

---

## Objectives
- Design a realistic E-commerce relational database schema
- Perform business analytics using SQL queries and KPI calculations
- Identify revenue drivers, customer contribution, and churn signals
- Build cohort retention analysis to understand customer repeat behavior

---

## Tech Stack
- SQL
- PostgreSQL
- pgAdmin 4

---

## Database Schema
Tables included:
- `users` (customer details + signup date)
- `products` (product details + category + price)
- `orders` (order date, status, payment method)
- `order_items` (items per order, quantity, unit price)

---

## Key Analytics Covered
### Revenue & Order Metrics
- Total revenue, total completed orders, unique customers
- Top customers by revenue contribution
- Top products by revenue and units sold
- Category-wise performance (Revenue, Orders, AOV)

### Growth Trends
- Monthly revenue trend
- Month-over-Month (MoM) revenue growth %
- Monthly revenue 3-month moving average

### Customer Behavior
- Average Order Value (AOV)
- Repeat purchase rate
- Customer Lifetime Value (CLV proxy)
- Churn proxy (inactive customers > 60 days)

### Cohort Retention Analysis (Project Highlight)
- First purchase month cohort assignment
- Retention tracking using Month 0, Month 1, Month 2...
- Cohort retention matrix for comparison across cohorts

---

## Project Structure

sql-analytics-ecommerce/
|   README.md
|
+---insights
|       insights.md
|
+---outputs

+---queries
|       01_revenue_summary.sql
|       02_monthly_revenue_trend.sql
|       03_top_customers.sql
|       04_top_products.sql
|       05_aov.sql
|       06_repeat_purchase_rate.sql
|       07_mom_growth.sql
|       08_clv_proxy.sql
|       09_churned_customers.sql
|       10_first_purchase_cohort.sql
|       11_cohort_retention.sql
|       12_cohort_matrix.sql
|       13_category_performance.sql
|       14_monthly_revenue_moving_avg.sql
|
\---schema
        01_create_tables.sql
        02_insert_sample_data.sql

## How to Run

### 1) Create tables
Run in pgAdmin Query Tool:
- `schema/01_create_tables.sql`

### 2) Insert sample data
Run:
- `schema/02_insert_sample_data.sql`

### 3) Run analytics queries
Execute SQL files from the `queries/` folder in order:
- `01_revenue_summary.sql` → KPI snapshot  
- `02_monthly_revenue_trend.sql` → revenue trend  
- ...  
- `14_monthly_revenue_moving_avg.sql` → rolling average

---

## Author
**Navyasri J**