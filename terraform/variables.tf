# -------------------------------
# AWS Region
# -------------------------------
variable "region" {
  description = "AWS region to deploy resources into"
  type        = string
}

# -------------------------------
# VPC Networking
# -------------------------------
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDR blocks"
  type        = list(string)
}

# -------------------------------
# RDS Database Config
# -------------------------------
variable "db_name" {
  description = "Database name"
  type        = string
}
variable "db_username" {
  description = "Database username"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}

# -------------------------------
# Lambda Deployment
# -------------------------------
variable "lambda_zip_path" {
  description = "Path to Lambda deployment zip"
  type        = string
}

variable "lambda_role_name" {
  description = "IAM role name for Lambda execution"
  type        = string
}