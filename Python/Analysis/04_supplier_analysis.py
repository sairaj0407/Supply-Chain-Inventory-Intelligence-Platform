import pandas as pd
import os

BASE_DIR=os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT=os.path.dirname(BASE_DIR)

DATA=os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

suppliers=pd.read_csv(os.path.join(DATA,"suppliers.csv"))

print(suppliers.describe())

print()

print(suppliers.sort_values("supplier_rating",ascending=False).head(10))