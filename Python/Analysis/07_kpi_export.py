import pandas as pd
import os

BASE_DIR=os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT=os.path.dirname(BASE_DIR)

DATA=os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

details=pd.read_csv(os.path.join(DATA,"order_details.csv"))

kpi=pd.DataFrame({

"KPI":[
"Revenue",
"Orders",
"Quantity",
"Average Order"
],

"Value":[

details.total_amount.sum(),

details.order_id.nunique(),

details.quantity.sum(),

details.total_amount.mean()

]

})

kpi.to_csv(
os.path.join(DATA,"executive_kpi.csv"),
index=False
)

print(kpi)