#!/usr/bin/env python3
"""
E-commerce Data Generator

This script generates sample e-commerce data for testing and development.
"""

import pandas as pd
import numpy as np
from faker import Faker
import random
from datetime import datetime, timedelta
import json
import os
from typing import List, Dict

# Initialize Faker
fake = Faker()

class EcommerceDataGenerator:
    def __init__(self, num_customers: int = 1000, num_products: int = 500):
        self.num_customers = num_customers
        self.num_products = num_products
        self.fake = Faker()
        
    def generate_customers(self) -> pd.DataFrame:
        """Generate customer data."""
        customers = []
        
        for i in range(self.num_customers):
            customer = {
                'customer_id': f'CUST_{i:06d}',
                'first_name': fake.first_name(),
                'last_name': fake.last_name(),
                'email': fake.email(),
                'phone': fake.phone_number(),
                'date_of_birth': fake.date_of_birth(minimum_age=18, maximum_age=80),
                'gender': random.choice(['M', 'F', 'O']),
                'region_id': f'REG_{random.randint(1, 50):03d}',
                'customer_segment': random.choice(['Bronze', 'Silver', 'Gold', 'Platinum']),
                'registration_date': fake.date_between(start_date='-2y', end_date='today'),
                'last_purchase_date': fake.date_between(start_date='-6m', end_date='today'),
                'total_orders': random.randint(0, 50),
                'total_spent': round(random.uniform(0, 5000), 2)
            }
            customers.append(customer)
        
        return pd.DataFrame(customers)
    
    def generate_products(self) -> pd.DataFrame:
        """Generate product data."""
        categories = ['Electronics', 'Clothing', 'Home & Garden', 'Books', 'Sports']
        brands = ['TechCorp', 'StyleBrand', 'HomeStyle', 'BookWorld', 'SportMax']
        
        products = []
        
        for i in range(self.num_products):
            category = random.choice(categories)
            product = {
                'product_id': f'PROD_{i:06d}',
                'product_name': f'{category} Product {i}',
                'product_description': fake.text(max_nb_chars=200),
                'category': category,
                'subcategory': f'{category} Sub {random.randint(1, 5)}',
                'brand': random.choice(brands),
                'supplier': f'Supplier {random.randint(1, 20)}',
                'unit_price': round(random.uniform(10, 1000), 2),
                'cost_price': round(random.uniform(5, 800), 2),
                'weight_kg': round(random.uniform(0.1, 10), 3),
                'dimensions_cm': f'{random.randint(10, 100)}x{random.randint(10, 100)}x{random.randint(10, 100)}',
                'color': random.choice(['Red', 'Blue', 'Green', 'Black', 'White']),
                'size': random.choice(['S', 'M', 'L', 'XL', 'XXL'])
            }
            products.append(product)
        
        return pd.DataFrame(products)
    
    def generate_orders(self, num_orders: int = 10000) -> pd.DataFrame:
        """Generate order data."""
        orders = []
        
        for i in range(num_orders):
            order_date = fake.date_between(start_date='-1y', end_date='today')
            quantity = random.randint(1, 5)
            unit_price = round(random.uniform(20, 500), 2)
            total_amount = quantity * unit_price
            
            order = {
                'order_id': f'ORD_{i:08d}',
                'order_date': order_date,
                'customer_id': f'CUST_{random.randint(0, self.num_customers-1):06d}',
                'product_id': f'PROD_{random.randint(0, self.num_products-1):06d}',
                'region_id': f'REG_{random.randint(1, 50):03d}',
                'quantity': quantity,
                'unit_price': unit_price,
                'total_amount': total_amount,
                'discount_amount': round(random.uniform(0, total_amount * 0.2), 2),
                'tax_amount': round(total_amount * 0.08, 2),
                'shipping_amount': round(random.uniform(5, 25), 2),
                'payment_method': random.choice(['Credit Card', 'PayPal', 'Bank Transfer']),
                'shipping_method': random.choice(['Standard', 'Express', 'Overnight']),
                'order_status': random.choice(['completed', 'shipped', 'delivered', 'pending']),
                'order_source': random.choice(['Website', 'Mobile App', 'Phone'])
            }
            orders.append(order)
        
        return pd.DataFrame(orders)
    
    def generate_regions(self) -> pd.DataFrame:
        """Generate region data."""
        regions = []
        
        for i in range(1, 51):
            region = {
                'region_id': f'REG_{i:03d}',
                'region_name': fake.city(),
                'country': fake.country(),
                'state_province': fake.state(),
                'city': fake.city(),
                'postal_code': fake.postcode(),
                'latitude': round(random.uniform(-90, 90), 6),
                'longitude': round(random.uniform(-180, 180), 6),
                'timezone': fake.timezone(),
                'currency': random.choice(['USD', 'EUR', 'GBP', 'CAD', 'AUD'])
            }
            regions.append(region)
        
        return pd.DataFrame(regions)
    
    def save_to_csv(self, df: pd.DataFrame, filename: str, output_dir: str = 'output'):
        """Save DataFrame to CSV file."""
        os.makedirs(output_dir, exist_ok=True)
        filepath = os.path.join(output_dir, filename)
        df.to_csv(filepath, index=False)
        print(f"Saved {filename} to {filepath}")
    
    def generate_all_data(self, output_dir: str = 'output'):
        """Generate all data types and save to CSV."""
        print("Generating e-commerce data...")
        
        # Generate data
        customers_df = self.generate_customers()
        products_df = self.generate_products()
        orders_df = self.generate_orders()
        regions_df = self.generate_regions()
        
        # Save to CSV
        self.save_to_csv(customers_df, 'customers.csv', output_dir)
        self.save_to_csv(products_df, 'products.csv', output_dir)
        self.save_to_csv(orders_df, 'orders.csv', output_dir)
        self.save_to_csv(regions_df, 'regions.csv', output_dir)
        
        print("Data generation completed!")
        
        # Print summary
        print(f"\nGenerated {len(customers_df)} customers")
        print(f"Generated {len(products_df)} products")
        print(f"Generated {len(orders_df)} orders")
        print(f"Generated {len(regions_df)} regions")

def main():
    """Main function."""
    generator = EcommerceDataGenerator(
        num_customers=1000,
        num_products=500
    )
    
    generator.generate_all_data()

if __name__ == "__main__":
    main()
