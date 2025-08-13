-- Not Nulls Quality Checks
-- This query validates that required fields are not null

-- Check critical fields in fact_orders
SELECT 
    'fact_orders_order_id_not_null' as check_name,
    COUNT(*) as null_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'order_id should not be null' as description
FROM fact_orders 
WHERE order_id IS NULL;

SELECT 
    'fact_orders_customer_key_not_null' as check_name,
    COUNT(*) as null_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'customer_key should not be null' as description
FROM fact_orders 
WHERE customer_key IS NULL;

SELECT 
    'fact_orders_product_key_not_null' as check_name,
    COUNT(*) as null_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'product_key should not be null' as description
FROM fact_orders 
WHERE product_key IS NULL;

-- Check critical fields in dimension tables
SELECT 
    'dim_customer_email_not_null' as check_name,
    COUNT(*) as null_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'customer email should not be null' as description
FROM dim_customer 
WHERE email IS NULL;

SELECT 
    'dim_product_name_not_null' as check_name,
    COUNT(*) as null_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'product name should not be null' as description
FROM dim_product 
WHERE product_name IS NULL;
