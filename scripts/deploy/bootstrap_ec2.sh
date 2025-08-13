#!/bin/bash

# EC2 Bootstrap Script for Ecomm Insights
# This script sets up the EC2 instance for running Airflow

set -e

echo "Starting EC2 bootstrap for Ecomm Insights..."

# Update system packages
echo "Updating system packages..."
sudo yum update -y

# Install Docker
echo "Installing Docker..."
sudo yum install -y docker
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -a -G docker ec2-user

# Install Docker Compose
echo "Installing Docker Compose..."
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Install additional tools
echo "Installing additional tools..."
sudo yum install -y git python3-pip jq

# Create project directory
echo "Setting up project directory..."
mkdir -p /home/ec2-user/ecomm-insights
cd /home/ec2-user/ecomm-insights

# Clone repository (if using git)
# git clone <repository-url> .

# Set proper permissions
sudo chown -R ec2-user:ec2-user /home/ec2-user/ecomm-insights

# Create necessary directories
mkdir -p logs plugins

# Set up environment variables
cat > .env << EOF
AIRFLOW_UID=1000
AIRFLOW_GID=0
EOF

echo "EC2 bootstrap completed successfully!"
echo "Please SSH into the instance and run: cd ecomm-insights && docker-compose -f airflow/docker-compose.ec2.yml up -d"
