# Production Serverless API with RDS PostgreSQL

## Architecture

- API Gateway (HTTP API)
- Lambda (inside VPC)
- RDS PostgreSQL (private subnet)
- Cognito JWT authentication
- Secrets Manager for DB credentials
- Remote Terraform state (S3 + DynamoDB)

## Deploy

cd terraform
terraform init
terraform apply -var-file=environments/dev.tfvars

## Test

Obtain Cognito JWT token, then:

curl -H "Authorization: Bearer <TOKEN>" https://<api-url>/users
# serverless-rds-terraform
# serverless-rds-terraform
