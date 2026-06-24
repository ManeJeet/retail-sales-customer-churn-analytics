# SQL Insights Report — Retail Sales and Customer Churn Analytics

## Purpose

The purpose of this report is to summarise the business insights generated through SQL analysis of the cleaned Online Retail dataset.

SQL was used to analyse revenue, orders, customers, products, countries, purchase timing, and customer ranking.

## SQL Skills Used

The SQL analysis included:

- SELECT statements
- Aggregate functions
- GROUP BY
- ORDER BY
- COUNT DISTINCT
- Subqueries
- Common Table Expressions
- Window functions
- Ranking

## Business Questions Answered

The SQL analysis was designed to answer the following business questions:

1. What is the total revenue?
2. How many orders, customers, and products are in the cleaned dataset?
3. What is the monthly revenue trend?
4. Which customers generate the most revenue?
5. Which products generate the most revenue?
6. Which countries contribute most to revenue?
7. What is the average order value?
8. Which days and hours generate the most revenue?
9. How many customers purchased only once?
10. How many customers purchased more than once?
11. How can customers and products be ranked by revenue?

## Key Insights

### 1. Revenue Overview

SQL was used to calculate total revenue, total orders, total customers, total products, and average transaction-line revenue.

These KPIs provide an executive-level view of business performance.

### 2. Monthly Revenue Trend

Monthly revenue was calculated using the `invoice_year_month` field.

This helps identify sales trends, seasonality, and months with strong or weak performance.

### 3. High-Value Customers

Customers were ranked by total revenue.

This helps identify valuable customers who may be important for loyalty programs, retention campaigns, and targeted marketing.

### 4. Product Performance

Products were ranked by revenue and quantity sold.

This helps identify best-selling products and products that contribute most to sales.

### 5. Country Performance

Revenue was grouped by country to understand geographic performance.

This helps identify which markets contribute most to business revenue.

### 6. One-Time vs Repeat Customers

SQL was used to count customers with only one order and customers with more than one order.

This supports customer retention analysis and future churn modelling.

## Files Created

The following SQL files were created:

- `sql/create_tables.sql`
- `sql/retail_analysis_queries.sql`

The following SQL output files were created:

- `data/processed/monthly_revenue_sql.csv`
- `data/processed/top_customers_sql.csv`
- `data/processed/top_products_sql.csv`
- `data/processed/top_countries_sql.csv`
- `data/processed/customer_ranking_sql.csv`
- `data/processed/product_ranking_sql.csv`

## Interview Explanation

In this stage, I loaded the cleaned retail dataset into a SQLite database and used SQL to analyse business performance. I calculated KPIs such as total revenue, order count, customer count, average order value, monthly revenue trends, top customers, top products, and country-level revenue. I also used CTEs and window functions to rank customers and products by revenue.