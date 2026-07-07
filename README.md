# GCS Archive System — Infrastructure as Code

Terraform-managed Google Cloud Storage archive solution for enterprise-style data retention.

## Features
- Multi-region (US) Nearline storage bucket
- Automated lifecycle rules: Coldline after 10 days, delete after 30 days
- Object versioning enabled
- 7-day bucket retention policy
- Fully reproducible via Terraform (Infrastructure as Code)

## Tech Stack
- Terraform (HCL)
- Google Cloud Storage
- Google Cloud SDK (gcloud)

## Usage
```bash
terraform init
terraform plan
terraform apply
```

## Author
Samereh Gheibi — github.com/samerehgheibi
