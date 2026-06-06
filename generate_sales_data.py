import pandas as pd
import numpy as np
from datetime import datetime, timedelta
import random
import os

np.random.seed(42)
random.seed(42)

# ── Configuration ──────────────────────────────────
N_ORDERS = 5000

REGIONS    = ['North', 'South', 'East', 'West']
CATEGORIES = ['Electronics', 'Clothing', 'Furniture',
              'Office Supplies', 'Sports']
PRODUCTS = {
    'Electronics':     ['Laptop', 'Mobile Phone', 'Tablet',
                        'Headphones', 'Smart Watch'],
    'Clothing':        ['T-Shirt', 'Jeans', 'Jacket',
                        'Formal Shirt', 'Saree'],
    'Furniture':       ['Office Chair', 'Study Table', 'Bookshelf',
                        'Sofa', 'Wardrobe'],
    'Office Supplies': ['Pen Set', 'Notebook', 'Stapler',
                        'Printer Paper', 'Marker Set'],
    'Sports':          ['Cricket Bat', 'Football', 'Yoga Mat',
                        'Dumbbells', 'Badminton Set']
}
SALESPEOPLE = [
    'Arjun Sharma', 'Priya Patel', 'Rahul Verma',
    'Sneha Reddy', 'Vikram Singh', 'Anita Nair',
    'Rohan Mehta', 'Divya Krishnan'
]
UNIT_PRICES = {
    'Laptop': 65000,      'Mobile Phone': 18000,  'Tablet': 25000,
    'Headphones': 3500,   'Smart Watch': 12000,
    'T-Shirt': 599,       'Jeans': 1499,          'Jacket': 2999,
    'Formal Shirt': 1299, 'Saree': 3500,
    'Office Chair': 8500, 'Study Table': 6500,    'Bookshelf': 4500,
    'Sofa': 22000,        'Wardrobe': 18000,
    'Pen Set': 299,       'Notebook': 199,        'Stapler': 450,
    'Printer Paper': 350, 'Marker Set': 299,
    'Cricket Bat': 2500,  'Football': 800,        'Yoga Mat': 699,
    'Dumbbells': 1800,    'Badminton Set': 1200
}

# ── Generate Orders ────────────────────────────────
start_date = datetime(2023, 1, 1)
end_date   = datetime(2024, 12, 31)

rows = []
for order_id in range(1001, 1001 + N_ORDERS):
    region      = random.choice(REGIONS)
    category    = random.choice(CATEGORIES)
    product     = random.choice(PRODUCTS[category])
    salesperson = random.choice(SALESPEOPLE)
    quantity    = random.randint(1, 10)
    unit_price  = UNIT_PRICES[product]
    discount    = random.choice([0, 0, 0, 5, 10, 15, 20])
    revenue     = round(quantity * unit_price * (1 - discount/100), 2)
    order_date  = start_date + timedelta(
        days=random.randint(0, (end_date - start_date).days))
    cost_price  = round(unit_price * 0.6, 2)
    profit      = round(revenue - (cost_price * quantity), 2)

    rows.append({
        'order_id':    order_id,
        'order_date':  order_date.strftime('%Y-%m-%d'),
        'region':      region,
        'category':    category,
        'product':     product,
        'salesperson': salesperson,
        'quantity':    quantity,
        'unit_price':  unit_price,
        'discount_pct': discount,
        'revenue':     revenue,
        'cost':        round(cost_price * quantity, 2),
        'profit':      profit
    })

df = pd.DataFrame(rows)

# ── Save ───────────────────────────────────────────
df.to_csv('sales_data.csv', index=False)

print("✅ Sales data generated!")
print(f"   Total orders  : {len(df):,}")
print(f"   Date range    : {df['order_date'].min()} to {df['order_date'].max()}")
print(f"   Total revenue : ₹{df['revenue'].sum():,.0f}")
print(f"   Total profit  : ₹{df['profit'].sum():,.0f}")
print(f"   Categories    : {df['category'].nunique()}")
print(f"   Salespeople   : {df['salesperson'].nunique()}")
print("\nSample rows:")
print(df.head(3).to_string())