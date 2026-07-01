import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

customers = pd.read_csv(BASE_DIR / "data" / "cleaned" / "customers.csv")

dim_customer = customers[
    [
        "customer_id",
        "customer_unique_id",
        "customer_zip_code_prefix",
        "customer_city",
        "customer_state"
    ]
]

dim_customer.to_csv(
    BASE_DIR / "data" / "warehouse" / "DimCustomer.csv",
    index=False
)

print("DimCustomer created successfully!")