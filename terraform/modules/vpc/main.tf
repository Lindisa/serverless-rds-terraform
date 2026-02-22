resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
}

# -----------------------
# Public Subnets
# -----------------------
resource "aws_subnet" "public" {
  for_each = {
    for idx, cidr in var.public_subnets :
    cidr => {
      cidr = cidr
      az   = data.aws_availability_zones.available.names[idx]
    }
  }

  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = true
}

# -----------------------
# Private Subnets
# -----------------------
resource "aws_subnet" "private" {
  for_each = {
    for idx, cidr in var.private_subnets :
    cidr => {
      cidr = cidr
      az   = data.aws_availability_zones.available.names[idx]
    }
  }

  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az
}

data "aws_availability_zones" "available" {
  state = "available"
}




