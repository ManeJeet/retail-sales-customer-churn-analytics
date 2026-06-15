import pandas as pd


def clean_online_retail_data(input_path: str, output_path: str) -> pd.DataFrame:
    """
    Clean the Online Retail dataset and save the cleaned version.

    Parameters
    ----------
    input_path : str
        Path to the raw Excel dataset.

    output_path : str
        Path where the cleaned CSV file will be saved.

    Returns
    -------
    pd.DataFrame
        Cleaned Online Retail dataframe.
    """

    # Load raw data
    df_raw = pd.read_excel(input_path)

    # Create a working copy so raw data is not changed
    df = df_raw.copy()

    # Standardise column names
    df.columns = (
        df.columns
        .str.strip()
        .str.lower()
        .str.replace(" ", "_")
    )

    # Rename columns for readability
    df = df.rename(columns={
        "invoiceno": "invoice_no",
        "stockcode": "stock_code",
        "invoicedate": "invoice_date",
        "unitprice": "unit_price",
        "customerid": "customer_id"
    })

    # Remove rows without customer_id
    df = df.dropna(subset=["customer_id"])

    # Clean customer_id format
    df["customer_id"] = df["customer_id"].astype(int).astype(str)

    # Convert invoice and stock codes to text
    df["invoice_no"] = df["invoice_no"].astype(str)
    df["stock_code"] = df["stock_code"].astype(str)

    # Remove duplicate rows
    df = df.drop_duplicates()

    # Create cancellation flag
    df["is_cancelled"] = df["invoice_no"].str.startswith("C")

    # Remove cancelled invoices
    df = df[df["is_cancelled"] == False]

    # Keep valid completed transactions only
    df = df[df["quantity"] > 0]
    df = df[df["unit_price"] > 0]

    # Fill missing product descriptions if any remain
    df["description"] = df["description"].fillna("Unknown")

    # Convert invoice date to datetime
    df["invoice_date"] = pd.to_datetime(df["invoice_date"])

    # Create revenue column
    df["revenue"] = df["quantity"] * df["unit_price"]

    # Create date features
    df["invoice_year"] = df["invoice_date"].dt.year
    df["invoice_month"] = df["invoice_date"].dt.month
    df["invoice_day"] = df["invoice_date"].dt.day
    df["invoice_day_name"] = df["invoice_date"].dt.day_name()
    df["invoice_hour"] = df["invoice_date"].dt.hour
    df["invoice_year_month"] = df["invoice_date"].dt.to_period("M").astype(str)

    # Reorder columns
    df = df[
        [
            "invoice_no",
            "stock_code",
            "description",
            "quantity",
            "invoice_date",
            "invoice_year",
            "invoice_month",
            "invoice_day",
            "invoice_day_name",
            "invoice_hour",
            "invoice_year_month",
            "unit_price",
            "revenue",
            "customer_id",
            "country",
            "is_cancelled"
        ]
    ]

    # Save cleaned dataset
    df.to_csv(output_path, index=False)

    return df


if __name__ == "__main__":
    input_file = "data/raw/online_retail.xlsx"
    output_file = "data/processed/cleaned_online_retail.csv"

    cleaned_df = clean_online_retail_data(input_file, output_file)

    print("Cleaning completed successfully.")
    print(f"Cleaned rows: {cleaned_df.shape[0]}")
    print(f"Cleaned columns: {cleaned_df.shape[1]}")
    print(f"Cleaned file saved to: {output_file}")