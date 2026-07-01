import pandas as pd
from pathlib import Path

# Paths
BASE_DIR = Path(__file__).resolve().parent.parent

ORDERS_PATH = BASE_DIR / "data" / "cleaned" / "orders.csv"
ITEMS_PATH = BASE_DIR / "data" / "cleaned" / "order_items.csv"
PAYMENTS_PATH = BASE_DIR / "data" / "cleaned" / "order_payments.csv"
REVIEWS_PATH = BASE_DIR / "data" / "cleaned" / "order_reviews.csv"
DIM_PAYMENT_PATH = BASE_DIR / "data" / "warehouse" / "DimPayment.csv"

OUTPUT_PATH = BASE_DIR / "data" / "warehouse" / "FactSales.csv"

OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)

# Extract
orders = pd.read_csv(ORDERS_PATH)
items = pd.read_csv(ITEMS_PATH)
payments = pd.read_csv(PAYMENTS_PATH)
reviews = pd.read_csv(REVIEWS_PATH)
dim_payment = pd.read_csv(DIM_PAYMENT_PATH)

# Date conversion
orders["order_purchase_timestamp"] = pd.to_datetime(
    orders["order_purchase_timestamp"]
)

orders["order_delivered_customer_date"] = pd.to_datetime(
    orders["order_delivered_customer_date"]
)

# Date Key
orders["date_key"] = (
    orders["order_purchase_timestamp"]
    .dt.strftime("%Y%m%d")
    .astype(int)
)

# Delivery Days
orders["delivery_days"] = (
    orders["order_delivered_customer_date"]
    - orders["order_purchase_timestamp"]
).dt.days

# Aggregate Payments
payments = (
    payments
    .groupby("order_id", as_index=False)
    .agg(
        payment_value=("payment_value", "sum"),
        payment_type=("payment_type", "first"),
        payment_installments=("payment_installments", "max"),
        payment_sequential=("payment_sequential", "max")
    )
)

# Assign Payment Key
payments = payments.merge(
    dim_payment,
    on=[
        "payment_type",
        "payment_installments",
        "payment_sequential"
    ],
    how="left"
)

# Aggregate Reviews
reviews = (
    reviews
    .groupby("order_id", as_index=False)
    .agg(
        review_score=("review_score", "mean")
    )
)

# Merge Order Items + Orders
fact_sales = items.merge(
    orders[
        [
            "order_id",
            "customer_id",
            "order_status",
            "date_key",
            "delivery_days"
        ]
    ],
    on="order_id",
    how="left"
)

# Merge Payments
fact_sales = fact_sales.merge(
    payments[
        [
            "order_id",
            "payment_key",
            "payment_value"
        ]
    ],
    on="order_id",
    how="left"
)

# Merge Reviews
fact_sales = fact_sales.merge(
    reviews,
    on="order_id",
    how="left"
)

# Final Table
fact_sales = fact_sales[
    [
        "order_id",
        "order_item_id",
        "customer_id",
        "product_id",
        "seller_id",
        "date_key",
        "payment_key",
        "price",
        "freight_value",
        "payment_value",
        "review_score",
        "delivery_days",
        "order_status"
    ]
]

# Load
fact_sales.to_csv(OUTPUT_PATH, index=False)

print("FactSales created successfully!")
print(f"Rows    : {len(fact_sales):,}")
print(f"Columns : {fact_sales.shape[1]}")
print(f"Saved to: {OUTPUT_PATH}")