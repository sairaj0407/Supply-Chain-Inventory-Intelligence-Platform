import pandas as pd
import random
import os
from datetime import timedelta

random.seed(42)

BASE_DIR=os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT=os.path.dirname(BASE_DIR)

DATASET=os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

orders=pd.read_csv(os.path.join(DATASET,"orders.csv"))

transport=["Road","Air","Rail","Sea"]

status=["Delivered","In Transit","Delayed"]

shipments=[]

for order_id,row in orders.iterrows():

    ship_date=pd.to_datetime(row["order_date"])+timedelta(days=random.randint(1,2))

    delivery=ship_date+timedelta(days=random.randint(2,7))

    shipments.append({

        "order_id":order_id+1,

        "warehouse_id":row["warehouse_id"],

        "shipment_date":ship_date.date(),

        "delivery_date":delivery.date(),

        "transport_mode":random.choice(transport),

        "transport_cost":round(random.uniform(50,500),2),

        "delivery_status":random.choice(status),

        "delay_days":random.randint(0,5)

    })

df=pd.DataFrame(shipments)

df.to_csv(
    os.path.join(DATASET,"shipments.csv"),
    index=False
)

print(df.head())
print("Shipments:",len(df))