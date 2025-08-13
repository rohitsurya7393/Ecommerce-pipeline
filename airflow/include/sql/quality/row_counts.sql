-- Row Count Quality Checks
-- This query validates expected row counts for data quality

-- Check if fact_orders has data for today
SELECT 
    'fact_orders_today' as check_name,
    COUNT(*) as actual_count,
    CASE 
        WHEN COUNT(*) > 0 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'Expected orders for today' as description
FROM fact_orders fo
JOIN dim_date d ON fo.order_date_key = d.date_key
WHERE d.full_date = CURRENT_DATE;

-- Check if dimension tables have minimum expected records
SELECT 
    'dim_customer_min_count' as check_name,
    COUNT(*) as actual_count,
    CASE 
        WHEN COUNT(*) >= 100 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'Minimum 100 customers expected' as description
FROM dim_customer;

SELECT 
    'dim_product_min_count' as check_name,
    COUNT(*) as actual_count,
    CASE 
        WHEN COUNT(*) >= 50 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'Minimum 50 products expected' as description
FROM dim_product;

SELECT 
    'dim_region_min_count' as check_name,
    COUNT(*) as actual_count,
    CASE 
        WHEN COUNT(*) >= 10 THEN 'PASS'
        ELSE 'FAIL'
    END as status,
    'Minimum 10 regions expected' as description
FROM dim_region;
