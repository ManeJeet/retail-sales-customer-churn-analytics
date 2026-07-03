# Retail Sales and Customer Churn Analytics

## Project Overview

This project analyses retail transaction data to understand sales performance, customer behaviour, product trends, and customer churn risk.

The aim is to build an end-to-end analytics project that demonstrates practical skills in Python, SQL, customer segmentation, machine learning, dashboard preparation, and business reporting.

## Business Problem

Retail businesses need to identify high-value customers, understand sales trends, and detect customers who may stop purchasing.

This project uses transaction data to answer important business questions and support customer retention decisions.

## Main Business Questions

1. Which customers generate the most revenue?
2. Which customers are most likely to churn?
3. Which products generate the highest sales?
4. Which countries or regions perform best?
5. Which customer segments should the business target?
6. What actions can improve customer retention and sales?

## Tools Used

- Python
- pandas
- NumPy
- Matplotlib
- scikit-learn
- SQL
- Power BI
- GitHub

## Project Structure

```text
project_retail_churn/
│
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
├── src/
├── sql/
├── dashboard/
├── reports/
├── images/
├── models/
├── README.md
├── requirements.txt
└── .gitignore
```

## Project Workflow

1. Define the business problem
2. Select and understand the dataset
3. Create a data dictionary
4. Clean the raw dataset using Python
5. Save the cleaned dataset
6. Perform SQL analysis
7. Conduct exploratory data analysis
8. Segment customers using RFM analysis
9. Define customer churn
10. Build a churn prediction model
11. Prepare dashboard-ready datasets
12. Build a Power BI dashboard
13. Write business recommendations
14. Prepare final case study and interview answers

## Current Status

- Project setup completed
- Dataset selected
- Dataset understanding completed
- Data dictionary completed
- Data cleaning completed
- SQL analysis completed
- Exploratory data analysis completed
- Customer segmentation using RFM analysis completed
- Customer segment files saved in `data/processed/`

Next step: Churn definition and churn prediction modelling

## Completed Files So Far

- `notebooks/03_exploratory_data_analysis.ipynb`
- `reports/eda_findings.md`
- `images/monthly_revenue_trend.png`
- `images/top_10_products_revenue.png`
- `images/top_10_countries_revenue.png`
- `images/revenue_by_day.png`
- `images/revenue_by_hour.png`
- `images/customer_revenue_distribution.png`
- `notebooks/04_customer_segmentation_rfm.ipynb`
- `reports/customer_segmentation_report.md`
- `data/processed/rfm_table.csv`
- `data/processed/customer_segments.csv`
- `data/processed/retail_data_with_customer_segments.csv`
- `data/processed/rfm_segment_summary.csv`
- `images/rfm_customer_count_by_segment.png`
- `images/rfm_revenue_by_segment.png`
- `images/rfm_segment_distribution.png`

## Key Cleaning Steps Completed

- Standardised column names using lowercase snake_case format
- Removed rows with missing CustomerID
- Converted CustomerID into a clean text format
- Converted invoice numbers and stock codes into text format
- Removed duplicate rows
- Created a cancellation flag for invoices starting with `C`
- Removed cancelled invoices
- Removed rows with zero or negative quantity
- Removed rows with zero or negative unit price
- Filled missing product descriptions where required
- Converted invoice date to datetime format
- Created revenue column using `quantity × unit_price`
- Created date features such as year, month, day, day name, hour, and year-month
- Saved the cleaned dataset as a CSV file

## Dataset

This project uses the Online Retail dataset from the UCI Machine Learning Repository.

The dataset contains transaction-level records for a UK-based online retail business. Each row represents one product line within an invoice.

Main columns include:

- Invoice number
- Product code
- Product description
- Quantity
- Invoice date
- Unit price
- Customer ID
- Country

## Cleaned Dataset

The cleaned dataset is stored here:

```text
data/processed/cleaned_online_retail.csv
```

This cleaned dataset will be used for:

- SQL analysis
- Exploratory data analysis
- Customer segmentation
- Churn prediction
- Dashboard creation

## Data Cleaning Summary

The raw dataset contained missing customer IDs, duplicate rows, cancelled invoices, negative quantities, and invalid prices.

The cleaning process focused on keeping valid completed customer purchases only. Rows without CustomerID were removed because this project focuses on customer-level analysis, segmentation, and churn prediction.

Cancelled invoices and invalid transactions were removed to avoid distorting revenue and customer behaviour analysis.

## Next Stage: SQL Analysis

The next stage of the project is SQL analysis.

In this stage, the cleaned dataset will be loaded into a SQL database and analysed using business-focused SQL queries.

The SQL analysis will answer questions such as:

- What is the total revenue?
- What is the monthly revenue trend?
- Which customers generate the most revenue?
- Which products generate the highest revenue?
- Which countries contribute most to sales?
- Which customers purchase most frequently?
- What is the average order value?
- How can customers be ranked by spending?

## Expected Final Outputs

By the end of this project, the final outputs will include:

- Cleaned dataset
- Data dictionary
- SQL analysis queries
- Exploratory data analysis notebook
- Customer segmentation analysis
- Churn prediction model
- Dashboard-ready datasets
- Power BI dashboard
- Final business recommendations
- Portfolio case study
- Resume bullet points
- Interview answer bank

## Skills Demonstrated

This project demonstrates the following skills:

- Business problem understanding
- Data cleaning
- Data validation
- Python programming
- pandas data manipulation
- Feature engineering
- SQL analysis
- Exploratory data analysis
- Customer segmentation
- Machine learning preparation
- Dashboard planning
- Business communication
- GitHub project documentation

## How to Run the Data Cleaning Script

From the project root folder, run:

```bash
python src/data_cleaning.py
```

The script reads the raw Excel file from:

```text
data/raw/online_retail.xlsx
```

and saves the cleaned CSV file to:

```text
data/processed/cleaned_online_retail.csv
```

## Project Status

This project is currently in progress.

Completed stages:

- Project setup
- Business problem definition
- Dataset understanding
- Data dictionary
- Data cleaning

## Upcoming stages:

- Churn prediction
- Dashboard creation
- Final case study