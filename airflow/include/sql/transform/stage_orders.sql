-- Stage Orders Data
-- This query stages raw order data for further processing

INSERT INTO staging_orders (
    order_id,
    order_date,
    customer_id,
    product_id,
    region_id,
    quantity,
    unit_price,
    total_amount,
    discount_amount,
    tax_amount,
    shipping_amount,
    payment_method,
    shipping_method,
    order_status,
    order_source,
    created_at
)
SELECT 
    o.order_id,
    o.order_date,
    o.customer_id,
    o.product_id,
    o.region_id,
    o.quantity,
    o.unit_price,
    o.total_amount,
    COALESCE(o.discount_amount, 0.00) as discount_amount,
    COALESCE(o.tax_amount, 0.00) as tax_amount,
    COALESCE(o.shipping_amount, 0.00) as shipping_amount,
    o.payment_method,
    o.shipping_method,
    o.order_status,
    o.order_source,
    CURRENT_TIMESTAMP as created_at
FROM raw_orders o
WHERE o.order_date >= CURRENT_DATE - INTERVAL '1 day'
  AND o.order_status IN ('completed', 'shipped', 'delivered')
  AND o.total_amount > 0;
