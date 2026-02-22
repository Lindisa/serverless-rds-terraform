terraform {
  backend "s3" {
    bucket         = "docits-terraform-state-bucket"
    key            = "serverless-rds/terraform.tfstate"
    region         = "af-south-1"
    use_lockfile   = true
  }
}

