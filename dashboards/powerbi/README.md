# Power BI Dashboards

This directory contains Power BI dashboard files for e-commerce analytics.

## Overview

The dashboards provide comprehensive insights into:
- Sales performance and trends
- Customer behavior and segmentation
- Product performance analysis
- Regional sales analysis
- Order fulfillment metrics

## Dashboard Files

- `ecomm_sales_dashboard.pbix` - Main sales dashboard
- `customer_analytics.pbix` - Customer insights dashboard
- `product_performance.pbix` - Product analysis dashboard

## Data Sources

The dashboards connect to the following data sources:
- PostgreSQL database (fact_orders, dim_customer, dim_product, dim_region)
- S3 data lake (raw and processed data)
- Real-time streaming data (if configured)

## Setup Instructions

1. **Install Power BI Desktop** (free version available)
2. **Open the .pbix file** in Power BI Desktop
3. **Update data source connections** to point to your environment
4. **Refresh data** to load the latest information
5. **Publish to Power BI Service** (optional, requires Power BI Pro license)

## Data Refresh Schedule

- **Sales Dashboard**: Daily at 6 AM
- **Customer Analytics**: Daily at 6 AM
- **Product Performance**: Daily at 6 AM

## Customization

The dashboards can be customized by:
- Adding new visualizations
- Modifying filters and slicers
- Creating new calculated measures
- Adjusting color schemes and layouts

## Troubleshooting

### Common Issues

1. **Connection Errors**: Verify database credentials and network access
2. **Data Not Loading**: Check if the ETL pipeline has completed successfully
3. **Performance Issues**: Consider using DirectQuery for large datasets

### Support

For dashboard issues, contact the data engineering team.
