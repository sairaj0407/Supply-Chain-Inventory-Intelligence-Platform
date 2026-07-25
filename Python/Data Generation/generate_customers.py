import pandas as pd
import random
import os
from faker import Faker
from datetime import datetime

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

os.makedirs(DATASET_FOLDER, exist_ok=True)

segments = [
    "Consumer",
    "Corporate",
    "Home Office"
]

customers = []

for _ in range(10000):

    join_date = fake.date_between(
        start_date="-5y",
        end_date="today"
    )

    customers.append({

        "customer_name": fake.name(),

        "gender": random.choice(
            ["Male", "Female"]
        ),

        "age": random.randint(18,75),

        "city": fake.city(),

        "state": fake.state(),

        "country": "India",

        "customer_segment": random.choice(segments),

        "join_date": join_date

    })

df = pd.DataFrame(customers)

output = os.path.join(
    DATASET_FOLDER,
    "customers.csv"
)

df.to_csv(
    output,
    index=False
)

print(df.head())

print(f"\nCustomers Generated : {len(df)}")

print(f"\nSaved to : {output}")