-- Region Dimension Table
-- This table stores geographical region information

CREATE TABLE IF NOT EXISTS dim_region (
    region_key SERIAL PRIMARY KEY,
    region_id VARCHAR(10) UNIQUE NOT NULL,
    region_name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    timezone VARCHAR(50),
    currency VARCHAR(3),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_dim_region_country ON dim_region(country);
CREATE INDEX IF NOT EXISTS idx_dim_region_state ON dim_region(state_province);
CREATE INDEX IF NOT EXISTS idx_dim_region_city ON dim_region(city);
CREATE INDEX IF NOT EXISTS idx_dim_region_active ON dim_region(is_active);

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_dim_region_updated_at 
    BEFORE UPDATE ON dim_region 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();
