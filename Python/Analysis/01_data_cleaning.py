import pandas as pd
import os

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(BASE_DIR)

DATA = os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

files = [
"categories.csv",
"customers.csv",
"inventory.csv",
"order_details.csv",
"orders.csv",
"products.csv",
"returns.csv",
"shipments.csv",
"suppliers.csv",
"warehouses.csv"
]

for file in files:

    df = pd.read_csv(os.path.join(DATA,file))

    print("="*60)
    print(file)
    print(df.shape)
    print(df.isnull().sum())
    print(df.duplicated().sum())

    df.drop_duplicates(inplace=True)

    df.fillna(method="ffill",inplace=True)

    df.to_csv(os.path.join(DATA,file),index=False)

print("Cleaning Completed")