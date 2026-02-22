# -------------------------------
# Lambda Deployment
# -------------------------------
variable "zip_path" {
  description = "Path to the Lambda deployment zip file"
  type        = string
}

variable "environment" {
  description = "Deployment environment name (e.g. dev, prod)"
  type        = string
}

# -------------------------------
# Networking
# -------------------------------
variable "vpc_id" {
  description = "VPC ID where Lambda will be deployed"
  type        = string
}

variable "private_subnets" {
  description = "Private subnet IDs for Lambda VPC config"
  type        = list(string)
}

# -------------------------------
# IAM Role
# -------------------------------
variable "lambda_role_arn" {
  description = "IAM Role ARN for Lambda execution"
  type        = string
}

# -------------------------------
# RDS Database Config
# -------------------------------
variable "db_host" {
  description = "RDS endpoint"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_username" {
  type = string
}
variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}