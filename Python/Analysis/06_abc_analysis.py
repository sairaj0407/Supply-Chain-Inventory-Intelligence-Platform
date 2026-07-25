import pandas as pd
import os

BASE_DIR=os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT=os.path.dirname(BASE_DIR)

DATA=os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

products=pd.read_csv(os.path.join(DATA,"products.csv"))
details=pd.read_csv(os.path.join(DATA,"order_details.csv"))

sales=details.groupby("product_id")["total_amount"].sum().reset_index()

sales=sales.sort_values(
"total_amount",
ascending=False
)

sales["CumSum"]=sales["total_amount"].cumsum()

sales["CumPer"]=100*sales["CumSum"]/sales["total_amount"].sum()

sales["ABC"]="C"

sales.loc[sales["CumPer"]<=80,"ABC"]="A"

sales.loc[
(sales["CumPer"]>80)&
(sales["CumPer"]<=95),
"ABC"
]="B"

print(sales.head(20))