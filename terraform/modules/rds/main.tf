
#########################
# modules/rds/main.tf
#########################

# ------------------------
# RDS Security Group
# ------------------------
resource "aws_security_group" "rds_sg" {
  name        = "${var.db_name}-sg"
  description = "RDS security group for ${var.db_name}"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# ------------------------
# Lambda → RDS Ingress Rule
# ------------------------
resource "aws_security_group_rule" "lambda_to_rds" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rds_sg.id
  source_security_group_id = var.lambda_sg_id
}

# ------------------------
# RDS Subnet Group
# ------------------------
resource "aws_db_subnet_group" "this" {
  name        = "${var.db_name}-subnet-group"
  subnet_ids  = var.private_subnets
  description = "Subnet group for ${var.db_name}"
}

# ------------------------
# RDS Instance
# ------------------------
resource "aws_db_instance" "this" {
  identifier             = "${var.db_name}-instance"
  allocated_storage      = 20
  engine                 = "postgres"
  engine_version         = "15.14"
  instance_class         = var.instance_class
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  port                   = 5432
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  db_subnet_group_name   = aws_db_subnet_group.this.name
  multi_az               = false
  publicly_accessible    = false
  skip_final_snapshot    = true
  deletion_protection    = false

  tags = {
    Name = var.db_name
  }
}

# ------------------------
# Outputs
# ------------------------
output "db_endpoint" {
  value = aws_db_instance.this.endpoint
}

output "rds_sg_id" {
  value = aws_security_group.rds_sg.id
}