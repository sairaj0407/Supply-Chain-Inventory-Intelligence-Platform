import pandas as pd
import random
import os

random.seed(42)

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(BASE_DIR)

DATASET = os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

products = pd.read_csv(os.path.join(DATASET,"products.csv"))
warehouses = pd.read_csv(os.path.join(DATASET,"warehouses.csv"))

inventory=[]

for warehouse_id in range(1,len(warehouses)+1):

    sample_products = products.sample(1500)

    for _,product in sample_products.iterrows():

        current_stock=random.randint(20,500)

        minimum_stock=random.randint(10,50)

        reorder_point=minimum_stock+random.randint(5,30)

        safety_stock=random.randint(10,50)

        maximum_stock=current_stock+random.randint(100,500)

        inventory_value=round(
            current_stock*product["cost_price"],2
        )

        inventory.append({

            "warehouse_id":warehouse_id,

            "product_id":product.name+1,

            "current_stock":current_stock,

            "minimum_stock":minimum_stock,

            "maximum_stock":maximum_stock,

            "reorder_point":reorder_point,

            "safety_stock":safety_stock,

            "inventory_value":inventory_value,

            "last_updated":"2026-01-01"

        })

df=pd.DataFrame(inventory)

df.to_csv(
    os.path.join(DATASET,"inventory.csv"),
    index=False
)

print(df.head())
print("Inventory:",len(df))