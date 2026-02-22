# Serverless RDS Connectivity using AWS Lambda & Terraform

## Architecture

![Architecture](docs/serverless_rds_architecture.png)

## Overview
This project demonstrates how to securely connect an AWS Lambda function to a private RDS PostgreSQL instance within a VPC using Terraform.

### Components
- API Gateway
- AWS Lambda (Python 3.11)
- Lambda Layer (psycopg2)
- Amazon RDS (PostgreSQL)
- VPC (Private Subnets)
- Security Groups
- IAM Roles
- CloudWatch Logs

## Request Flow
Client → API Gateway → Lambda (Private Subnet) → RDS (Private)

The Lambda function executes a test SQL query (`SELECT version();`) and returns the database engine version.

## Challenges Encountered
- Lambda package size exceeded 250MB limit due to native PostgreSQL dependencies
- Lambda timed out when attempting DB connection inside VPC
- Security Group egress restricted outbound TCP traffic
- Terraform state drift during SG rule modification

## Solutions Implemented
- Used Lambda Layer to separate native psycopg2 dependencies
- Updated Lambda SG to allow outbound traffic on required ports
- Imported existing SG rules into Terraform state

## Outcome
Lambda successfully connects to a private RDS instance and returns PostgreSQL engine details via API Gateway without exposing the database publicly.
