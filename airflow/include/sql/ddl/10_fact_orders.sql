-- Fact Orders Table
-- This table stores order transaction data

CREATE TABLE IF NOT EXISTS fact_orders (
    order_key SERIAL PRIMARY KEY,
    order_id VARCHAR(20) UNIQUE NOT NULL,
    order_date_key INTEGER REFERENCES dim_date(date_key),
    customer_key INTEGER REFERENCES dim_customer(customer_key),
    product_key INTEGER REFERENCES dim_product(product_key),
    region_key INTEGER REFERENCES dim_region(region_key),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    total_amount DECIMAL(15, 2) NOT NULL,
    discount_amount DECIMAL(10, 2) DEFAULT 0.00,
    tax_amount DECIMAL(10, 2) DEFAULT 0.00,
    shipping_amount DECIMAL(10, 2) DEFAULT 0.00,
    payment_method VARCHAR(50),
    shipping_method VARCHAR(50),
    order_status VARCHAR(20) NOT NULL,
    order_source VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_fact_orders_date ON fact_orders(order_date_key);
CREATE INDEX IF NOT EXISTS idx_fact_orders_customer ON fact_orders(customer_key);
CREATE INDEX IF NOT EXISTS idx_fact_orders_product ON fact_orders(product_key);
CREATE INDEX IF NOT EXISTS idx_fact_orders_region ON fact_orders(region_key);
CREATE INDEX IF NOT EXISTS idx_fact_orders_status ON fact_orders(order_status);

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_fact_orders_updated_at 
    BEFORE UPDATE ON fact_orders 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();
