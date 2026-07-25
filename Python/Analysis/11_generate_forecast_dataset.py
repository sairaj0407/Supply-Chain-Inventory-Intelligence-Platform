import pandas as pd
import numpy as np
from sklearn.linear_model import LinearRegression
import os

# ==========================================================
# Project Paths
# ==========================================================
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(BASE_DIR)

DATA = os.path.join(PROJECT_ROOT, "Dataset", "Generated Data")

# ==========================================================
# Load Data
# ==========================================================
details = pd.read_csv(os.path.join(DATA, "order_details.csv"))

# ==========================================================
# Create Monthly Index
# (Assumes rows are in chronological order)
# ==========================================================
details["Row"] = np.arange(len(details))

# Approximate month grouping (adjust 500 if needed)
ROWS_PER_MONTH = 500

details["Month_Index"] = details["Row"] // ROWS_PER_MONTH

monthly = (
    details.groupby("Month_Index")["quantity"]
    .sum()
    .reset_index()
)

# ==========================================================
# Train Forecast Model
# ==========================================================
X = monthly[["Month_Index"]]
y = monthly["quantity"]

model = LinearRegression()
model.fit(X, y)

# ==========================================================
# Forecast Next 12 Months
# ==========================================================
future_index = np.arange(
    len(monthly),
    len(monthly) + 12
).reshape(-1, 1)

prediction = model.predict(future_index)

prediction = np.maximum(prediction, 0)

# ==========================================================
# Future Month Labels
# ==========================================================
future_dates = pd.date_range(
    start="2026-01-01",
    periods=12,
    freq="MS"
)

forecast = pd.DataFrame({
    "Month": future_dates,
    "Forecast_Quantity": prediction.round().astype(int)
})

forecast.to_csv(
    os.path.join(DATA, "forecast_dataset.csv"),
    index=False
)

print("\nforecast_dataset.csv created successfully.")
print(forecast)