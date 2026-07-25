import pandas as pd
import os

BASE_DIR=os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT=os.path.dirname(BASE_DIR)

DATA=os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

inventory=pd.read_csv(os.path.join(DATA,"inventory.csv"))

print(inventory.describe())

print()

print(inventory.nlargest(10,"inventory_value"))

print()

print(inventory.nsmallest(10,"inventory_value"))