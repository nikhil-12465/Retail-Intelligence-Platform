import pandas as pd
from pathlib import Path

# Paths
BASE_DIR = Path(__file__).resolve().parent.parent

SELLERS_PATH = BASE_DIR / "data" / "cleaned" / "sellers.csv"
OUTPUT_PATH = BASE_DIR / "data" / "warehouse" / "DimSeller.csv"

OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)

# Extract
sellers = pd.read_csv(SELLERS_PATH)

# Transform
dim_seller = sellers[
    [
        "seller_id",
        "seller_zip_code_prefix",
        "seller_city",
        "seller_state"
    ]
]

# Load
dim_seller.to_csv(OUTPUT_PATH, index=False)

print("DimSeller created successfully!")
print(f"Rows    : {len(dim_seller):,}")
print(f"Columns : {dim_seller.shape[1]}")
print(f"Saved to: {OUTPUT_PATH}")