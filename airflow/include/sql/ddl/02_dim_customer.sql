-- Customer Dimension Table
-- This table stores customer information

CREATE TABLE IF NOT EXISTS dim_customer (
    customer_key SERIAL PRIMARY KEY,
    customer_id VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    gender VARCHAR(10),
    region_key INTEGER REFERENCES dim_region(region_key),
    customer_segment VARCHAR(50),
    registration_date DATE NOT NULL,
    last_purchase_date DATE,
    total_orders INTEGER DEFAULT 0,
    total_spent DECIMAL(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_dim_customer_email ON dim_customer(email);
CREATE INDEX IF NOT EXISTS idx_dim_customer_region ON dim_customer(region_key);
CREATE INDEX IF NOT EXISTS idx_dim_customer_segment ON dim_customer(customer_segment);
CREATE INDEX IF NOT EXISTS idx_dim_customer_active ON dim_customer(is_active);

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_dim_customer_updated_at 
    BEFORE UPDATE ON dim_customer 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();
