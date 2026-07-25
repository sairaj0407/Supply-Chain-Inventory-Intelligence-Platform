import pandas as pd
from sklearn.linear_model import LinearRegression
import numpy as np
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
)["quantity"].sum().reset_index()

monthly["Month"]=range(len(monthly))

X=monthly[["Month"]]

y=monthly["quantity"]

model=LinearRegression()

model.fit(X,y)

future=np.arange(len(monthly),len(monthly)+12)

pred=model.predict(future.reshape(-1,1))

forecast=pd.DataFrame({

"Month":future,

"Forecast":pred

})

print(forecast)