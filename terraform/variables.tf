# Variables for merrychristmas.ninja infrastructure

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-west-2"
}

variable "domain_name" {
  description = "Primary domain name"
  type        = string
  default     = "merrychristmas.ninja"
}

variable "bucket_name" {
  description = "S3 bucket name for static site"
  type        = string
  default     = "merrychristmas-ninja-site"
}

variable "photos_bucket_name" {
  description = "S3 bucket name for photo storage"
  type        = string
  default     = "merrychristmas-ninja-photos"
}

# Cognito settings (reusing from christmas2025)
variable "cognito_user_pool_id" {
  description = "Existing Cognito User Pool ID from christmas2025"
  type        = string
}

variable "cognito_client_id" {
  description = "Existing Cognito App Client ID from christmas2025"
  type        = string
}

