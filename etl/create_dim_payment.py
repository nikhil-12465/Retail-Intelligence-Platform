import pandas as pd
from pathlib import Path

# Paths
BASE_DIR = Path(__file__).resolve().parent.parent

PAYMENTS_PATH = BASE_DIR / "data" / "cleaned" / "order_payments.csv"
OUTPUT_PATH = BASE_DIR / "data" / "warehouse" / "DimPayment.csv"

OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)

# Extract
payments = pd.read_csv(PAYMENTS_PATH)

# Transform
dim_payment = (
    payments[
        [
            "payment_type",
            "payment_installments",
            "payment_sequential"
        ]
    ]
    .drop_duplicates()
    .sort_values(
        by=[
            "payment_type",
            "payment_installments",
            "payment_sequential"
        ]
    )
    .reset_index(drop=True)
)

# Generate surrogate key
dim_payment.insert(
    0,
    "payment_key",
    range(1, len(dim_payment) + 1)
)

# Load
dim_payment.to_csv(OUTPUT_PATH, index=False)

print("DimPayment created successfully!")
print(f"Rows    : {len(dim_payment):,}")
print(f"Columns : {dim_payment.shape[1]}")
print(f"Saved to: {OUTPUT_PATH}")