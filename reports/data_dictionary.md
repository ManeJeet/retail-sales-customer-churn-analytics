# Data Dictionary — Online Retail Dataset

## Dataset Overview

This project uses the Online Retail dataset from the UCI Machine Learning Repository.

The dataset contains transaction-level records for a UK-based online retail business between 1 December 2010 and 9 December 2011.

Each row represents one product line within an invoice.

## Columns

| Column | Description | Data Type | Example | Notes |
|---|---|---|---|---|
| InvoiceNo | Unique invoice number for each transaction | Text/Numeric | 536365 | Invoice numbers starting with C indicate cancellations |
| StockCode | Unique product/item code | Text | 85123A | Used to identify products |
| Description | Product description/name | Text | WHITE HANGING HEART T-LIGHT HOLDER | Some values may be missing |
| Quantity | Number of items purchased | Integer | 6 | Negative values may indicate cancellations or returns |
| InvoiceDate | Date and time of invoice | Datetime | 2010-12-01 08:26:00 | Used for time-series and churn analysis |
| UnitPrice | Price per item | Decimal | 2.55 | Zero or negative values need investigation |
| CustomerID | Unique customer identifier | Numeric/Text | 17850 | Missing values cannot be used for customer-level analysis |
| Country | Customer country | Text | United Kingdom | Used for geographic analysis |

## Important Notes

- The dataset is transaction-level, not customer-level.
- One invoice can contain multiple product rows.
- CustomerID is required for customer segmentation and churn analysis.
- Revenue will be calculated as `Quantity × UnitPrice`.
- Cancellations and returns need to be handled carefully during cleaning.
- Missing CustomerID rows may need to be removed for customer-level analysis.

## Planned Derived Columns

| New Column | Formula or Logic | Purpose |
|---|---|---|
| Revenue | Quantity × UnitPrice | Sales analysis |
| InvoiceMonth | Month extracted from InvoiceDate | Monthly revenue trends |
| IsCancelled | InvoiceNo starts with C | Identify cancelled orders |
| Recency | Days since last purchase | RFM analysis |
| Frequency | Number of purchases | RFM analysis |
| Monetary | Total customer spending | RFM analysis |
| ChurnFlag | No purchase in defined period | Churn prediction target |