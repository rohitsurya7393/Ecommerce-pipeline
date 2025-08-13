output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = aws_subnet.private.id
}

output "airflow_instance_id" {
  description = "ID of the Airflow EC2 instance"
  value       = aws_instance.airflow.id
}

output "airflow_public_ip" {
  description = "Public IP address of the Airflow EC2 instance"
  value       = aws_instance.airflow.public_ip
}

output "airflow_public_dns" {
  description = "Public DNS name of the Airflow EC2 instance"
  value       = aws_instance.airflow.public_dns
}

output "airflow_webserver_url" {
  description = "URL for Airflow webserver"
  value       = "http://${aws_instance.airflow.public_ip}:8080"
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket for data storage"
  value       = aws_s3_bucket.data.bucket
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket for data storage"
  value       = aws_s3_bucket.data.arn
}

output "security_group_id" {
  description = "ID of the security group for Airflow"
  value       = aws_security_group.airflow.id
}

output "iam_role_arn" {
  description = "ARN of the IAM role for EC2"
  value       = aws_iam_role.ec2_role.arn
}

output "availability_zone" {
  description = "Availability zone used for resources"
  value       = var.availability_zone
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_cidr" {
  description = "CIDR block of the public subnet"
  value       = aws_subnet.public.cidr_block
}

output "private_subnet_cidr" {
  description = "CIDR block of the private subnet"
  value       = aws_subnet.private.cidr_block
}
