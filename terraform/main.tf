# ------------------------
# Modules
# ------------------------

module "vpc" {
  source          = "./modules/vpc"
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnet_cidrs
  private_subnets = var.private_subnet_cidrs
}

module "rds" {
  source          = "./modules/rds"
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets
  db_name         = var.db_name
  db_username     = var.db_username
  db_password     = var.db_password
  instance_class  = var.db_instance_class

  lambda_sg_id    = module.lambda.lambda_sg_id
}

module "iam" {
  source           = "./modules/iam"
  lambda_role_name = var.lambda_role_name
}

module "lambda" {
  source = "./modules/lambda"

  environment       = "dev"
  zip_path          = "deploy.zip"
  lambda_role_arn   = module.iam.lambda_role_arn
  private_subnets   = module.vpc.private_subnets
  vpc_id            = module.vpc.vpc_id
  db_host           = module.rds.db_endpoint
  db_name           = var.db_name
  db_username       = var.db_username
  db_password       = var.db_password
}

module "api_gateway" {
  source              = "./modules/api_gateway"
  lambda_function_arn = module.lambda.lambda_function_arn
}

# ------------------------
# CloudWatch Logs Endpoint
# ------------------------

resource "aws_vpc_endpoint" "logs" {
  vpc_id            = module.vpc.vpc_id
  service_name      = "com.amazonaws.${var.region}.logs"
  vpc_endpoint_type = "Interface"

  subnet_ids = module.vpc.private_subnets

  security_group_ids = [
    module.lambda.lambda_sg_id
  ]

  private_dns_enabled = true
}
resource "aws_security_group" "logs_endpoint_sg" {
  name   = "logs-endpoint-sg"
  vpc_id = module.vpc.vpc_id
}

resource "aws_security_group_rule" "lambda_to_logs_endpoint" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = module.lambda.lambda_sg_id
  source_security_group_id = module.lambda.lambda_sg_id
}
