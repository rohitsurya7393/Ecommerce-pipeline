# Infrastructure as Code

This directory contains Terraform configurations for deploying the ecomm-insights platform on AWS.

## Overview

The infrastructure includes:
- VPC with public and private subnets
- EC2 instance for running Apache Airflow
- S3 bucket for data storage
- Security groups and IAM roles
- Networking components (Internet Gateway, Route Tables)

## Prerequisites

1. **AWS CLI configured** with appropriate credentials
2. **Terraform** installed (version >= 1.0)
3. **AWS Key Pair** created for EC2 access

## Quick Start

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Review the plan**:
   ```bash
   terraform plan
   ```

3. **Apply the configuration**:
   ```bash
   terraform apply
   ```

4. **Access Airflow**:
   - The output will show the Airflow webserver URL
   - Default credentials: `airflow` / `airflow`

## Configuration

### Variables

Key variables can be customized in `terraform.tfvars`:

```hcl
aws_region        = "us-east-1"
environment       = "dev"
ec2_instance_type = "t3.medium"
ec2_key_name     = "your-key-pair-name"
```

### Environment-specific Configurations

Create environment-specific variable files:
- `terraform.tfvars.dev`
- `terraform.tfvars.prod`

## Architecture

```
Internet Gateway
       ↓
   Public Subnet (10.0.1.0/24)
       ↓
   Airflow EC2 Instance
       ↓
   Private Subnet (10.0.2.0/24)
       ↓
   S3 Bucket (Data Storage)
```

## Security

- EC2 instance is in public subnet for easy access
- Security group allows SSH (22), HTTP (80), HTTPS (443), and Airflow (8080)
- IAM role provides minimal S3 access permissions
- S3 bucket has versioning and encryption enabled

## Cost Optimization

- Uses t3.medium instance type (suitable for development)
- S3 lifecycle policies can be added for cost optimization
- Consider using Spot instances for non-production workloads

## Cleanup

To destroy all resources:
```bash
terraform destroy
```

**Warning**: This will delete all data in S3 buckets and terminate EC2 instances.

## Troubleshooting

### Common Issues

1. **AMI not found**: Update the `ec2_ami` variable with a valid AMI ID for your region
2. **Key pair not found**: Ensure the key pair exists in your AWS account
3. **Permission denied**: Verify your AWS credentials have the necessary permissions

### Logs

- EC2 instance logs: Check CloudWatch Logs
- Terraform logs: Use `TF_LOG=DEBUG terraform apply`

## Next Steps

After infrastructure deployment:
1. Deploy Airflow using the provided docker-compose file
2. Configure Airflow connections to S3 and databases
3. Upload and test DAGs
4. Set up monitoring and alerting
