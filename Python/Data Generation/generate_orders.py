import pandas as pd
import random
import os
from faker import Faker
from datetime import timedelta

# ----------------------------------
# Initialization
# ----------------------------------

fake = Faker("en_IN")

random.seed(42)
Faker.seed(42)

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(BASE_DIR)

DATASET_FOLDER = os.path.join(
    PROJECT_ROOT,
    "Dataset",
    "Generated Data"
)

# ----------------------------------
# Load Existing Data
# ----------------------------------

customers = pd.read_csv(
    os.path.join(DATASET_FOLDER, "customers.csv")
)

warehouses = pd.read_csv(
    os.path.join(DATASET_FOLDER, "warehouses.csv")
)

# ----------------------------------
# Options
# ----------------------------------

payment_methods = [
    "UPI",
    "Credit Card",
    "Debit Card",
    "Net Banking",
    "Cash on Delivery"
]

# Weighted order status
order_status = random.choices

orders = []

# ----------------------------------
# Generate Orders
# ----------------------------------

for i in range(100000):

    customer_id = random.randint(1, len(customers))

    warehouse_id = random.randint(1, len(warehouses))

    order_date = fake.date_between(
        start_date="-3y",
        end_date="today"
    )

    required_date = order_date + timedelta(
        days=random.randint(2,7)
    )

    status = random.choices(
        population=[
            "Delivered",
            "Shipped",
            "Processing",
            "Cancelled",
            "Returned"
        ],
        weights=[
            75,
            10,
            8,
            5,
            2
        ],
        k=1
    )[0]

    payment = random.choice(payment_methods)

    orders.append({

        "customer_id": customer_id,

        "warehouse_id": warehouse_id,

        "order_date": order_date,

        "required_date": required_date,

        "order_status": status,

        "payment_method": payment

    })

df = pd.DataFrame(orders)

output = os.path.join(
    DATASET_FOLDER,
    "orders.csv"
)

df.to_csv(
    output,
    index=False
)

print(df.head())

print()

print("Orders Generated :", len(df))

print()

print("Saved :", output)