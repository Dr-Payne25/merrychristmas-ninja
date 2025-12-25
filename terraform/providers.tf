# Terraform providers for merrychristmas.ninja

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Default provider (us-west-2)
provider "aws" {
  region = var.aws_region
}

# US-East-1 provider for ACM certificates (CloudFront requirement)
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}

