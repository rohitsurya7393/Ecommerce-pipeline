-- Product Dimension Table
-- This table stores product information

CREATE TABLE IF NOT EXISTS dim_product (
    product_key SERIAL PRIMARY KEY,
    product_id VARCHAR(20) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    category VARCHAR(100) NOT NULL,
    subcategory VARCHAR(100),
    brand VARCHAR(100),
    supplier VARCHAR(100),
    unit_price DECIMAL(10, 2) NOT NULL,
    cost_price DECIMAL(10, 2),
    weight_kg DECIMAL(8, 3),
    dimensions_cm VARCHAR(50),
    color VARCHAR(50),
    size VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_dim_product_category ON dim_product(category);
CREATE INDEX IF NOT EXISTS idx_dim_product_brand ON dim_product(brand);
CREATE INDEX IF NOT EXISTS idx_dim_product_supplier ON dim_product(supplier);
CREATE INDEX IF NOT EXISTS idx_dim_product_active ON dim_product(is_active);

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_dim_product_updated_at 
    BEFORE UPDATE ON dim_product 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();
