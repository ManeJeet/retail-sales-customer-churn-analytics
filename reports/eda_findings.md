# Exploratory Data Analysis Findings — Retail Sales and Customer Churn Analytics

## Purpose

The purpose of this report is to summarise the key findings from exploratory data analysis of the cleaned Online Retail dataset.

EDA was performed to understand revenue trends, customer behaviour, product performance, country-level performance, and purchase timing patterns.

## Dataset Used

The cleaned dataset used for this analysis is:

```text
data/processed/cleaned_online_retail.csv

The cleaned dataset contains valid completed customer purchase transactions.

Areas Analysed

The EDA focused on the following areas:

Overall business KPIs
Monthly revenue trend
Product performance
Country-level revenue
Revenue by day of week
Revenue by hour of day
Customer revenue distribution
One-time vs repeat customer behaviour
Revenue contribution by customer type
Outlier transactions
Key Findings
1. Overall Business Performance

The dataset provides transaction-level sales data that can be used to calculate key business metrics such as total revenue, total orders, total customers, total products, and average order value.

These metrics provide a high-level view of business performance and will later be used in the Power BI dashboard.

2. Monthly Revenue Trend

Monthly revenue analysis helps identify sales trends over time.

This analysis can reveal:

Strong sales months
Weak sales months
Possible seasonal patterns
Periods that may require deeper investigation
3. Product Performance

Product-level analysis identifies which products generate the most revenue and quantity sold.

This can help the business make decisions about:

Inventory management
Product promotions
Best-selling items
Underperforming products
4. Country-Level Performance

Country-level analysis helps identify which markets contribute most to revenue.

This supports regional sales strategy and market prioritisation.

5. Purchase Timing

Revenue by day and hour helps understand when customers are most active.

This can support:

Marketing campaign timing
Customer support planning
Website operations
Sales promotion scheduling
6. Customer Behaviour

Customer-level analysis shows that customers can differ significantly in revenue contribution and order frequency.

This supports the need for customer segmentation.

7. One-Time vs Repeat Customers

Comparing one-time and repeat customers helps identify retention opportunities.

If repeat customers contribute a large share of revenue, the business should focus on converting one-time customers into repeat buyers and retaining high-value customers.

8. Outliers

High-value transactions and high-quantity purchases may represent wholesale behaviour or unusually large orders.

These should be considered carefully in future modelling and customer segmentation.

Files Created

The following notebook was created:

notebooks/03_exploratory_data_analysis.ipynb

The following chart images were created:

images/monthly_revenue_trend.png
images/top_10_products_revenue.png
images/top_10_countries_revenue.png
images/revenue_by_day.png
images/revenue_by_hour.png
images/customer_revenue_distribution.png
images/one_time_vs_repeat_customers.png
images/revenue_by_customer_type.png
images/top_20_customers_revenue.png

The following processed summary files were created:

data/processed/eda_monthly_revenue.csv
data/processed/eda_top_products.csv
data/processed/eda_top_countries.csv
data/processed/eda_revenue_by_day.csv
data/processed/eda_revenue_by_hour.csv
data/processed/eda_customer_revenue.csv
data/processed/eda_customer_type_summary.csv
data/processed/eda_revenue_by_customer_type.csv
Business Recommendations From EDA

Based on the initial EDA, the business should:

Monitor monthly revenue trends to identify seasonal patterns and weak sales periods.
Focus marketing and inventory planning around top revenue-generating products.
Prioritise high-performing countries or regions while investigating lower-performing markets.
Study repeat customers because they are likely to contribute strongly to total revenue.
Develop campaigns to convert one-time customers into repeat customers.
Treat high-value customers as a priority group for retention and loyalty strategies.