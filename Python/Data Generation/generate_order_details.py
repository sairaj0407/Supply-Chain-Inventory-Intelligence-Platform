import pandas as pd
import random
import os

random.seed(42)

# -----------------------------------
# Paths
# -----------------------------------

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(BASE_DIR)

DATASET_FOLDER = os.path.join(
    PROJECT_ROOT,
    "Dataset",
    "Generated Data"
)

# -----------------------------------
# Load Data
# -----------------------------------

orders = pd.read_csv(
    os.path.join(DATASET_FOLDER, "orders.csv")
)

products = pd.read_csv(
    os.path.join(DATASET_FOLDER, "products.csv")
)

# -----------------------------------
# Generate Order Details
# -----------------------------------

order_details = []

for order_id in range(1, len(orders) + 1):

    # Each order contains 1–5 products
    items = random.randint(1, 5)

    selected_products = products.sample(items)

    for _, product in selected_products.iterrows():

        quantity = random.randint(1, 10)

        unit_price = float(product["selling_price"])

        discount = random.choice([0, 5, 10, 15, 20])

        total_amount = round(
            quantity *
            unit_price *
            (1 - discount / 100),
            2
        )

        order_details.append({

            "order_id": order_id,

            "product_id": product.name + 1,

            "quantity": quantity,

            "unit_price": unit_price,

            "discount": discount,

            "total_amount": total_amount

        })

df = pd.DataFrame(order_details)

output = os.path.join(
    DATASET_FOLDER,
    "order_details.csv"
)

df.to_csv(
    output,
    index=False
)

print(df.head())

print()

print("Order Details Generated :", len(df))

print()

print("Saved :", output)