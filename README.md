# Ecomm Insights

A comprehensive e-commerce data analytics platform built with Apache Airflow, Terraform, and modern data engineering practices.

![Architecture Diagram](ecom.png)

## Overview

This project provides end-to-end data pipeline solutions for e-commerce analytics, including:
- Data extraction, transformation, and loading (ETL) pipelines
- Infrastructure as Code (IaC) for cloud deployment
- Data quality monitoring and validation
- Interactive dashboards and reporting

## Architecture

- **Infrastructure**: Terraform-managed AWS resources
- **Orchestration**: Apache Airflow for workflow management
- **Data Processing**: SQL-based transformations with data quality checks
- **Deployment**: Automated CI/CD pipelines with GitHub Actions

## Quick Start

1. **Setup Infrastructure**:
   ```bash
   cd infra
   terraform init
   terraform plan
   terraform apply
   ```

2. **Deploy Airflow**:
   ```bash
   cd airflow
   docker-compose -f docker-compose.ec2.yml up -d
   ```

3. **Generate Sample Data**:
   ```bash
   cd scripts/generator
   pip install -r requirements.txt
   python generate_orders.py
   ```

## Project Structure

- `infra/` - Terraform infrastructure definitions
- `airflow/` - Apache Airflow DAGs and configurations
- `scripts/` - Utility scripts for data generation and deployment
- `dashboards/` - BI dashboard configurations
- `.github/` - CI/CD workflow definitions

## Contributing

Please read our contributing guidelines and ensure all code follows our standards.

## License

MIT License - see LICENSE file for details.
