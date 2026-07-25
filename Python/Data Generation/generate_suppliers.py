import pandas as pd
import random
import os
from faker import Faker

fake = Faker()

# Make output reproducible
random.seed(42)
Faker.seed(42)

countries = {
    "India": ["Mumbai", "Pune", "Delhi", "Bengaluru", "Hyderabad", "Chennai"],
    "USA": ["New York", "Chicago", "Dallas", "Los Angeles"],
    "Germany": ["Berlin", "Munich", "Hamburg"],
    "China": ["Shanghai", "Beijing", "Shenzhen"],
    "Japan": ["Tokyo", "Osaka"],
    "Singapore": ["Singapore"],
    "UAE": ["Dubai", "Abu Dhabi"]
}

suppliers = []

for i in range(250):
    country = random.choice(list(countries.keys()))
    city = random.choice(countries[country])

    suppliers.append({
        "supplier_name": fake.company(),
        "contact_person": fake.name(),
        "phone": fake.phone_number(),
        "email": fake.company_email(),
        "country": country,
        "city": city,
        "lead_time_days": random.randint(2, 30),
        "supplier_rating": round(random.uniform(3.0, 5.0), 2),
        "defect_rate": round(random.uniform(0.1, 5.0), 2)
    })

df = pd.DataFrame(suppliers)

# Save file
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(BASE_DIR)

output_folder = os.path.join(PROJECT_ROOT, "Dataset", "Generated Data")
os.makedirs(output_folder, exist_ok=True)

output_file = os.path.join(output_folder, "suppliers.csv")

df.to_csv(output_file, index=False)

print(f"Created {len(df)} suppliers")
print(df.head())
print(f"\nSaved to:\n{output_file}")