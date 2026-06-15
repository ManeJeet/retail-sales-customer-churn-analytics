# Data Cleaning Report — Online Retail Dataset

## Purpose

The purpose of this report is to document the data cleaning steps applied to the Online Retail dataset before analysis, segmentation, modelling, and dashboard creation.

## Raw Dataset

The raw dataset contains transaction-level retail records. Each row represents a product line within an invoice.

Main columns include:

- Invoice number
- Product code
- Product description
- Quantity
- Invoice date
- Unit price
- Customer ID
- Country

## Main Data Quality Issues Found

The following issues were identified during dataset understanding:

1. Missing CustomerID values
2. Duplicate rows
3. Cancelled invoices
4. Negative quantity values
5. Zero or negative unit prices
6. Date column requiring datetime conversion
7. Revenue column not available in the raw data

## Cleaning Decisions

### 1. Standardised Column Names

Column names were converted to lowercase snake_case format to make them easier to use in Python and SQL.

Example:

- `InvoiceNo` became `invoice_no`
- `StockCode` became `stock_code`
- `InvoiceDate` became `invoice_date`
- `UnitPrice` became `unit_price`
- `CustomerID` became `customer_id`

### 2. Removed Missing CustomerID Rows

Rows without CustomerID were removed because this project focuses on customer-level analysis.

CustomerID is required for:

- Customer segmentation
- RFM analysis
- Churn definition
- Churn prediction
- Customer-level dashboarding

### 3. Removed Duplicate Rows

Duplicate rows were removed to avoid overstating revenue, quantity sold, product performance, and customer purchase frequency.

### 4. Removed Cancelled Invoices

Invoices starting with `C` were marked as cancelled invoices and removed from the cleaned dataset.

This project focuses on completed purchases, so cancelled transactions were excluded.

### 5. Removed Invalid Quantity Values

Rows with quantity less than or equal to zero were removed.

These rows may represent returns, cancellations, or adjustments and would distort sales analysis.

### 6. Removed Invalid Unit Price Values

Rows with unit price less than or equal to zero were removed.

A valid completed sale should have a positive unit price.

### 7. Converted Invoice Date

The invoice date column was converted to datetime format so that time-based analysis can be performed.

### 8. Created Revenue Column

A new revenue column was created using:

```text
revenue = quantity × unit_price