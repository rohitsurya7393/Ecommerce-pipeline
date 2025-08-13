-- Upsert Fact Orders
-- This query updates or inserts records in the fact orders table

INSERT INTO fact_orders (
    order_id,
    order_date_key,
    customer_key,
    product_key,
    region_key,
    quantity,
    unit_price,
    total_amount,
    discount_amount,
    tax_amount,
    shipping_amount,
    payment_method,
    shipping_method,
    order_status,
    order_source
)
SELECT 
    o.order_id,
    d.date_key,
    c.customer_key,
    p.product_key,
    r.region_key,
    o.quantity,
    o.unit_price,
    o.total_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.payment_method,
    o.shipping_method,
    o.order_status,
    o.order_source
FROM staging_orders o
JOIN dim_date d ON o.order_date = d.full_date
JOIN dim_customer c ON o.customer_id = c.customer_id
JOIN dim_product p ON o.product_id = p.product_id
JOIN dim_region r ON o.region_id = r.region_id
ON CONFLICT (order_id) 
DO UPDATE SET
    order_date_key = EXCLUDED.order_date_key,
    customer_key = EXCLUDED.customer_key,
    product_key = EXCLUDED.product_key,
    region_key = EXCLUDED.region_key,
    quantity = EXCLUDED.quantity,
    unit_price = EXCLUDED.unit_price,
    total_amount = EXCLUDED.total_amount,
    discount_amount = EXCLUDED.discount_amount,
    tax_amount = EXCLUDED.tax_amount,
    shipping_amount = EXCLUDED.shipping_amount,
    payment_method = EXCLUDED.payment_method,
    shipping_method = EXCLUDED.shipping_method,
    order_status = EXCLUDED.order_status,
    order_source = EXCLUDED.order_source,
    updated_at = CURRENT_TIMESTAMP;
