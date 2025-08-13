-- Upsert Dimension Tables
-- This query updates or inserts records in dimension tables

-- Upsert customers
INSERT INTO dim_customer (
    customer_id, first_name, last_name, email, phone, 
    date_of_birth, gender, region_key, customer_segment,
    registration_date, last_purchase_date
)
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.phone,
    c.date_of_birth,
    c.gender,
    r.region_key,
    c.customer_segment,
    c.registration_date,
    c.last_purchase_date
FROM staging_customers c
LEFT JOIN dim_region r ON c.region_id = r.region_id
ON CONFLICT (customer_id) 
DO UPDATE SET
    first_name = EXCLUDED.first_name,
    last_name = EXCLUDED.last_name,
    email = EXCLUDED.email,
    phone = EXCLUDED.phone,
    date_of_birth = EXCLUDED.date_of_birth,
    gender = EXCLUDED.gender,
    region_key = EXCLUDED.region_key,
    customer_segment = EXCLUDED.customer_segment,
    last_purchase_date = EXCLUDED.last_purchase_date,
    updated_at = CURRENT_TIMESTAMP;

-- Upsert products
INSERT INTO dim_product (
    product_id, product_name, product_description, category,
    subcategory, brand, supplier, unit_price, cost_price
)
SELECT 
    p.product_id,
    p.product_name,
    p.product_description,
    p.category,
    p.subcategory,
    p.brand,
    p.supplier,
    p.unit_price,
    p.cost_price
FROM staging_products p
ON CONFLICT (product_id) 
DO UPDATE SET
    product_name = EXCLUDED.product_name,
    product_description = EXCLUDED.product_description,
    category = EXCLUDED.category,
    subcategory = EXCLUDED.subcategory,
    brand = EXCLUDED.brand,
    supplier = EXCLUDED.supplier,
    unit_price = EXCLUDED.unit_price,
    cost_price = EXCLUDED.cost_price,
    updated_at = CURRENT_TIMESTAMP;
