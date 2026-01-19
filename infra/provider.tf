terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket         = "tofu-postgres-state-072929378948-eu-central-1"
    dynamodb_table = "tofu-postgres-Lock"
    key            = "prod/rds/terraform.tfstate"
    region         = "eu-central-1"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region
}