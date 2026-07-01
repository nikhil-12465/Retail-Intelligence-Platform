import pandas as pd
from pathlib import Path

# Paths
BASE_DIR = Path(__file__).resolve().parent.parent

PRODUCTS_PATH = BASE_DIR / "data" / "cleaned" / "products.csv"
CATEGORY_PATH = BASE_DIR / "data" / "cleaned" / "product_category_name.csv"
OUTPUT_PATH = BASE_DIR / "data" / "warehouse" / "DimProduct.csv"

OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)

# Extract
products = pd.read_csv(PRODUCTS_PATH)
category = pd.read_csv(CATEGORY_PATH)

# Transform
dim_product = products.merge(
    category,
    on="product_category_name",
    how="left"
)

dim_product = dim_product[
    [
        "product_id",
        "product_category_name_english",
        "product_name_lenght",
        "product_description_lenght",
        "product_photos_qty",
        "product_weight_g",
        "product_length_cm",
        "product_height_cm",
        "product_width_cm"
    ]
]

dim_product.rename(columns={
    "product_category_name_english": "product_category_name",
    "product_name_lenght": "product_name_length",
    "product_description_lenght": "product_description_length"
}, inplace=True)

# Load
dim_product.to_csv(OUTPUT_PATH, index=False)

print("DimProduct created successfully!")
print(f"Rows    : {len(dim_product):,}")
print(f"Columns : {dim_product.shape[1]}")
print(f"Saved to: {OUTPUT_PATH}")