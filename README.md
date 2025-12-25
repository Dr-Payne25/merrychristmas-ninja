# merrychristmas.ninja

Christmas card and gift site infrastructure.

## Structure

```
merrychristmas.ninja/
├── /                    # Public Christmas card (everyone)
└── /momsgift2025/       # Mom's photo gallery (login required)
```

## Setup

1. Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars`
2. Fill in Cognito values from christmas2025 project
3. Run `terraform init` then `terraform apply`

## Deployment

```bash
# Sync frontend files to S3
aws s3 sync frontend/ s3://merrychristmas-ninja-site/ --delete

# Invalidate CloudFront cache
aws cloudfront create-invalidation --distribution-id XXXXX --paths "/*"
```

## Color Theme

Blue + Silver Christmas (different from girlfriend's green/red site)

