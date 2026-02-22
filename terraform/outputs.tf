output "rds_endpoint" {
  value = module.rds.db_endpoint
}

output "lambda_function_arn" {
  value = module.lambda.lambda_function_arn
}

output "api_gateway_url" {
  value = module.api_gateway.api_endpoint
}
