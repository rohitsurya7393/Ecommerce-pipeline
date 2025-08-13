-- Foreign Key Integrity Quality Checks
-- This query validates referential integrity between tables

-- Check if all customer_key in fact_orders exist in dim_customer
SELECT 
    'fact_orders_customer_fk_integrity' as check_name,
    COUNT(*) as orphan_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'All customer_key should reference valid customers' as description
FROM fact_orders fo
LEFT JOIN dim_customer c ON fo.customer_key = c.customer_key
WHERE c.customer_key IS NULL;

-- Check if all product_key in fact_orders exist in dim_product
SELECT 
    'fact_orders_product_fk_integrity' as check_name,
    COUNT(*) as orphan_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'All product_key should reference valid products' as description
FROM fact_orders fo
LEFT JOIN dim_product p ON fo.product_key = p.product_key
WHERE p.product_key IS NULL;

-- Check if all region_key in fact_orders exist in dim_region
SELECT 
    'fact_orders_region_fk_integrity' as check_name,
    COUNT(*) as orphan_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'All region_key should reference valid regions' as description
FROM fact_orders fo
LEFT JOIN dim_region r ON fo.region_key = r.region_key
WHERE r.region_key IS NULL;

-- Check if all date_key in fact_orders exist in dim_date
SELECT 
    'fact_orders_date_fk_integrity' as check_name,
    COUNT(*) as orphan_count,
    CASE 
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'All date_key should reference valid dates' as description
FROM fact_orders fo
LEFT JOIN dim_date d ON fo.order_date_key = d.date_key
WHERE d.date_key IS NULL;
