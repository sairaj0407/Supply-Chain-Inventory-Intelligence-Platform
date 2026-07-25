import pandas as pd
import random
import os

random.seed(42)

# -----------------------------
# Load Categories
# -----------------------------
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(BASE_DIR)

dataset_path = os.path.join(
    PROJECT_ROOT,
    "Dataset",
    "Generated Data"
)

categories = pd.read_csv(
    os.path.join(dataset_path, "categories.csv")
)

# -----------------------------
# Category-wise Products
# -----------------------------

product_catalog = {

"Electronics":[
"Smartphone","Laptop","Tablet","Smartwatch","Bluetooth Speaker",
"Power Bank","Headphones","Monitor","Keyboard","Mouse"],

"Furniture":[
"Office Chair","Dining Table","Sofa","Bookshelf","Wardrobe",
"Study Table","TV Unit","Coffee Table","Bed","Cabinet"],

"Fashion":[
"T-Shirt","Jeans","Jacket","Shirt","Dress",
"Hoodie","Shorts","Kurta","Sweater","Blazer"],

"Grocery":[
"Rice","Wheat Flour","Sugar","Salt","Tea",
"Coffee","Cooking Oil","Pulses","Spices","Biscuits"],

"Home & Kitchen":[
"Pressure Cooker","Mixer","Dinner Set","Knife Set",
"Storage Box","Pan","Bottle","Gas Stove","Cookware","Water Filter"],

"Beauty":[
"Face Wash","Shampoo","Soap","Conditioner",
"Lipstick","Perfume","Moisturizer","Sunscreen","Body Lotion","Serum"],

"Sports":[
"Cricket Bat","Football","Basketball","Yoga Mat","Dumbbells",
"Tennis Racket","Skipping Rope","Helmet","Sports Bag","Cycling Gloves"],

"Books":[
"Novel","Dictionary","Programming Book","Science Book","History Book",
"Mathematics Book","Story Book","Magazine","Comics","Workbook"],

"Toys":[
"Remote Car","Puzzle","Building Blocks","Action Figure",
"Teddy Bear","Doll","Board Game","Drone Toy","Toy Train","Robot Toy"],

"Automotive":[
"Car Cover","Engine Oil","Tyre Inflator","Helmet","Car Vacuum",
"Seat Cover","Car Polish","Bike Gloves","GPS Tracker","Tool Kit"],

"Healthcare":[
"Thermometer","Blood Pressure Monitor","First Aid Kit","Mask",
"Sanitizer","Vitamin Tablets","Pulse Oximeter","Bandage","Glucometer","Pain Relief Spray"],

"Office Supplies":[
"Notebook","Pen","Printer Paper","Stapler","Calculator",
"File Folder","Marker","Desk Organizer","Diary","Sticky Notes"],

"Pet Supplies":[
"Dog Food","Cat Food","Pet Shampoo","Pet Toy","Pet Bed",
"Leash","Food Bowl","Pet Carrier","Pet Brush","Litter Box"],

"Footwear":[
"Running Shoes","Sandals","Formal Shoes","Sneakers","Slippers",
"Boots","Flip Flops","Sports Shoes","Loafers","Heels"],

"Jewelry":[
"Ring","Necklace","Bracelet","Earrings","Pendant",
"Chain","Anklet","Watch","Bangle","Brooch"],

"Baby Care":[
"Baby Diaper","Baby Lotion","Baby Powder","Baby Bottle","Baby Wipes",
"Baby Soap","Baby Shampoo","Baby Blanket","Baby Toy","Baby Oil"],

"Garden":[
"Garden Hose","Flower Pot","Shovel","Watering Can","Grass Cutter",
"Plant Seeds","Garden Gloves","Pruner","Fertilizer","Garden Chair"],

"Stationery":[
"Pencil","Eraser","Sharpener","Scale","Sketch Book",
"Color Box","Compass Box","Glue","Scissors","Highlighter"],

"Appliances":[
"Refrigerator","Microwave","Washing Machine","Air Conditioner",
"Vacuum Cleaner","Water Heater","Ceiling Fan","Iron","Air Purifier","Juicer"],

"Food & Beverage":[
"Soft Drink","Juice","Chocolate","Cookies","Chips",
"Noodles","Energy Drink","Ice Cream","Milk","Yogurt"]

}

brands = [
"Samsung","Apple","Sony","LG","HP","Dell","Lenovo",
"Boat","Nike","Adidas","Puma","Nestle","Amul",
"Britannia","Tata","Reliance","Philips","Bosch",
"Godrej","Havells"
]

products=[]

for _ in range(5000):

    row = categories.sample(1).iloc[0]

    category = row["category_name"]

    category_id = row.name + 1

    product = random.choice(product_catalog[category])

    brand = random.choice(brands)

    cost = random.randint(100,5000)

    selling = round(cost * random.uniform(1.10,1.60),2)

    weight = round(random.uniform(0.1,15),2)

    shelf = random.randint(30,1095)

    products.append({

        "product_name":f"{brand} {product}",

        "category_id":category_id,

        "supplier_id":random.randint(1,250),

        "brand":brand,

        "cost_price":cost,

        "selling_price":selling,

        "weight_kg":weight,

        "shelf_life_days":shelf,

        "status":"Active"

    })

df=pd.DataFrame(products)

output=os.path.join(dataset_path,"products.csv")

df.to_csv(output,index=False)

print(df.head())

print("\nProducts Generated :",len(df))

print("\nSaved :",output)