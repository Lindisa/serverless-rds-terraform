# -------------------------------
# Lambda Security Group
# -------------------------------
resource "aws_security_group" "lambda_sg" {
  name   = "lambda-sg"
  vpc_id = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# -------------------------------
# S3 Bucket for Lambda Deployment
# -------------------------------
resource "aws_s3_bucket" "lambda_bucket" {
  bucket = "docits-lambda-deploy-${var.environment}"
}

# -------------------------------
# Upload Lambda Zip to S3
# -------------------------------
resource "aws_s3_object" "lambda_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "deploy.zip"
  source = var.zip_path
  etag   = filemd5(var.zip_path)
}

# -------------------------------
# Lambda Layer (psycopg2)
# -------------------------------
resource "aws_lambda_layer_version" "psycopg2_layer" {
  layer_name          = "psycopg2-layer"
  filename            = "psycopg2-layer.zip"
  compatible_runtimes = ["python3.11"]
}

# -------------------------------
# Lambda Function
# -------------------------------
resource "aws_lambda_function" "this" {
  function_name = "my_lambda"
  handler       = "app.lambda_handler"
  runtime       = "python3.11"
  timeout       = 15
  memory_size = 256
  role          = var.lambda_role_arn

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.lambda_zip.key

  source_code_hash = filebase64sha256(var.zip_path)

  architectures = ["arm64"]

  # Attach the Layer
  layers = [aws_lambda_layer_version.psycopg2_layer.arn]

  vpc_config {
  subnet_ids         = var.private_subnets
  security_group_ids = [aws_security_group.lambda_sg.id]
  }

  environment {
    variables = {
      DB_HOST = split(":", var.db_host)[0]
      DB_PORT = "5432"
      DB_NAME = var.db_name
      DB_USER = var.db_username
      DB_PASS = var.db_password
    }
  }
}
resource "aws_lambda_permission" "apigw_invoke" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.this.function_name
  principal     = "apigateway.amazonaws.com"
}

# -------------------------------
# Outputs
# -------------------------------
output "lambda_function_arn" {
  value = aws_lambda_function.this.arn
}

output "lambda_sg_id" {
  value = aws_security_group.lambda_sg.id
}