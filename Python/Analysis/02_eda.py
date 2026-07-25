import pandas as pd
import matplotlib.pyplot as plt
import os

BASE_DIR=os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT=os.path.dirname(BASE_DIR)

DATA=os.path.join(PROJECT_ROOT,"Dataset","Generated Data")

orders=pd.read_csv(os.path.join(DATA,"orders.csv"))
details=pd.read_csv(os.path.join(DATA,"order_details.csv"))

sales=orders.merge(details,on="order_id")

sales["order_date"]=pd.to_datetime(sales["order_date"])

monthly=sales.groupby(
sales["order_date"].dt.to_period("M")
)["total_amount"].sum()

monthly.plot(figsize=(12,5))

plt.title("Monthly Revenue")

plt.ylabel("Revenue")

plt.grid()

plt.show()