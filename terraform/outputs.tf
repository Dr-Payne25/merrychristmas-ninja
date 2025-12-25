# Outputs for merrychristmas.ninja infrastructure

output "website_url" {
  description = "Main website URL"
  value       = "https://${var.domain_name}"
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID (for cache invalidation)"
  value       = aws_cloudfront_distribution.website.id
}

output "cloudfront_domain_name" {
  description = "CloudFront domain name"
  value       = aws_cloudfront_distribution.website.domain_name
}

output "website_bucket_name" {
  description = "S3 bucket name for website files"
  value       = aws_s3_bucket.website.id
}

output "photos_bucket_name" {
  description = "S3 bucket name for photos"
  value       = aws_s3_bucket.photos.id
}

output "photos_bucket_url" {
  description = "S3 bucket URL for photos"
  value       = "https://${aws_s3_bucket.photos.bucket_regional_domain_name}"
}

