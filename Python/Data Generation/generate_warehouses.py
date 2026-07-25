import pandas as pd
import random
import os

random.seed(42)

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(BASE_DIR)

DATASET_FOLDER = os.path.join(
    PROJECT_ROOT,
    "Dataset",
    "Generated Data"
)

os.makedirs(DATASET_FOLDER, exist_ok=True)

warehouse_data = [
    ("Mumbai Central Warehouse", "Mumbai", "Maharashtra"),
    ("Pune Distribution Center", "Pune", "Maharashtra"),
    ("Delhi Logistics Hub", "New Delhi", "Delhi"),
    ("Bengaluru Warehouse", "Bengaluru", "Karnataka"),
    ("Hyderabad Fulfillment Center", "Hyderabad", "Telangana"),
    ("Chennai Warehouse", "Chennai", "Tamil Nadu"),
    ("Kolkata Distribution Hub", "Kolkata", "West Bengal"),
    ("Ahmedabad Warehouse", "Ahmedabad", "Gujarat"),
    ("Jaipur Warehouse", "Jaipur", "Rajasthan"),
    ("Lucknow Distribution Center", "Lucknow", "Uttar Pradesh"),
    ("Nagpur Logistics Hub", "Nagpur", "Maharashtra"),
    ("Indore Warehouse", "Indore", "Madhya Pradesh"),
    ("Bhopal Warehouse", "Bhopal", "Madhya Pradesh"),
    ("Kochi Fulfillment Center", "Kochi", "Kerala"),
    ("Bhubaneswar Warehouse", "Bhubaneswar", "Odisha"),
    ("Patna Distribution Center", "Patna", "Bihar"),
    ("Guwahati Warehouse", "Guwahati", "Assam"),
    ("Surat Warehouse", "Surat", "Gujarat"),
    ("Visakhapatnam Logistics Hub", "Visakhapatnam", "Andhra Pradesh"),
    ("Chandigarh Warehouse", "Chandigarh", "Chandigarh")
]

warehouses = []

for warehouse_name, city, state in warehouse_data:

    capacity = random.randint(5000, 25000)

    utilization = round(random.uniform(55, 95), 2)

    manager = f"Manager {random.randint(1,50)}"

    warehouses.append({

        "warehouse_name": warehouse_name,

        "city": city,

        "state": state,

        "capacity": capacity,

        "current_utilization": utilization,

        "manager_name": manager

    })

df = pd.DataFrame(warehouses)

output = os.path.join(DATASET_FOLDER, "warehouses.csv")

df.to_csv(output, index=False)

print(df.head())

print(f"\nWarehouses Generated : {len(df)}")

print(f"\nSaved to : {output}")