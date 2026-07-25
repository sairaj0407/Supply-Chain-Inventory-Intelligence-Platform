import pandas as pd
import random
import os
from faker import Faker

fake=Faker()

random.seed(42)

BASE_DIR=os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT=os.path.dirname(BASE_DIR)

DATASET=os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

order_details=pd.read_csv(
    os.path.join(DATASET,"order_details.csv")
)

reasons=[
"Damaged",
"Wrong Item",
"Late Delivery",
"Defective",
"Customer Changed Mind"
]

sample=order_details.sample(8000)

returns=[]

for i,row in sample.iterrows():

    returns.append({

        "order_detail_id":i+1,

        "return_date":fake.date_between(start_date="-2y",end_date="today"),

        "return_reason":random.choice(reasons),

        "return_quantity":random.randint(1,3),

        "refund_amount":round(row["total_amount"],2)

    })

df=pd.DataFrame(returns)

df.to_csv(
    os.path.join(DATASET,"returns.csv"),
    index=False
)

print(df.head())
print("Returns:",len(df))