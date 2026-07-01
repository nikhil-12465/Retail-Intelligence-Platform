import pandas as pd
from pathlib import Path

# Paths
BASE_DIR = Path(__file__).resolve().parent.parent

ORDERS_PATH = BASE_DIR / "data" / "cleaned" / "orders.csv"
OUTPUT_PATH = BASE_DIR / "data" / "warehouse" / "DimDate.csv"

OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)

# Extract
orders = pd.read_csv(ORDERS_PATH)

# Transform
orders["order_purchase_timestamp"] = pd.to_datetime(
    orders["order_purchase_timestamp"]
)

dim_date = pd.DataFrame({
    "full_date": orders["order_purchase_timestamp"].dt.date
}).drop_duplicates().sort_values("full_date").reset_index(drop=True)

dim_date["date_key"] = (
    pd.to_datetime(dim_date["full_date"])
    .dt.strftime("%Y%m%d")
    .astype(int)
)

dim_date["day"] = pd.to_datetime(dim_date["full_date"]).dt.day
dim_date["month"] = pd.to_datetime(dim_date["full_date"]).dt.month
dim_date["month_name"] = pd.to_datetime(dim_date["full_date"]).dt.month_name()
dim_date["quarter"] = pd.to_datetime(dim_date["full_date"]).dt.quarter
dim_date["year"] = pd.to_datetime(dim_date["full_date"]).dt.year
dim_date["week"] = pd.to_datetime(dim_date["full_date"]).dt.isocalendar().week
dim_date["weekday"] = pd.to_datetime(dim_date["full_date"]).dt.day_name()
dim_date["is_weekend"] = pd.to_datetime(dim_date["full_date"]).dt.weekday >= 5

dim_date = dim_date[
    [
        "date_key",
        "full_date",
        "day",
        "month",
        "month_name",
        "quarter",
        "year",
        "week",
        "weekday",
        "is_weekend",
    ]
]

# Load
dim_date.to_csv(OUTPUT_PATH, index=False)

print("DimDate created successfully!")
print(f"Rows    : {len(dim_date):,}")
print(f"Columns : {dim_date.shape[1]}")
print(f"Saved to: {OUTPUT_PATH}")