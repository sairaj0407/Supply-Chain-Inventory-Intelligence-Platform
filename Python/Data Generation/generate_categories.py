import pandas as pd
import os

# Categories data
categories = [
    ("Electronics", "Electronic devices and accessories"),
    ("Furniture", "Home and office furniture"),
    ("Fashion", "Clothing and apparel"),
    ("Grocery", "Daily grocery items"),
    ("Home & Kitchen", "Kitchen and home essentials"),
    ("Beauty", "Beauty and personal care"),
    ("Sports", "Sports and fitness equipment"),
    ("Books", "Books and educational material"),
    ("Toys", "Toys and games"),
    ("Automotive", "Vehicle accessories"),
    ("Healthcare", "Healthcare products"),
    ("Office Supplies", "Office essentials"),
    ("Pet Supplies", "Pet food and accessories"),
    ("Footwear", "Shoes and sandals"),
    ("Jewelry", "Jewelry and accessories"),
    ("Baby Care", "Baby products"),
    ("Garden", "Gardening tools"),
    ("Stationery", "School and office stationery"),
    ("Appliances", "Home appliances"),
    ("Food & Beverage", "Packaged food and beverages")
]

# Create DataFrame
df = pd.DataFrame(
    categories,
    columns=["category_name", "description"]
)

# Output folder
output_folder = "../Dataset/Generated Data"
os.makedirs(output_folder, exist_ok=True)

# Save CSV
output_file = os.path.join(output_folder, "categories.csv")
df.to_csv(output_file, index=False)

print("categories.csv created successfully!")
print(df.head())