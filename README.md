# Assignment 3 – Terraform Practice (Haseeb Ahmad)

This repository contains a Terraform configuration that provisions three AWS resources:

| # | Resource | Terraform resource | Details |
|---|----------|--------------------|---------|
| 1 | **EC2 instance** | `aws_instance.web` | Amazon Linux 2023, `t3.micro`, Apache web server installed via user-data |
| 2 | **MySQL RDS instance** | `aws_db_instance.mysql` | MySQL 8.0, `db.t3.micro`, 20 GB, private (reachable only from the EC2 security group) |
| 3 | **S3 bucket** | `aws_s3_bucket.assets` | Globally-unique name, versioning, AES-256 encryption, public access blocked |

## Files
- `providers.tf` – Terraform version, AWS & random providers, default tags
- `variables.tf` – input variables (region, names, instance sizes)
- `main.tf` – VPC lookup, security groups, EC2, RDS and S3 resources
- `outputs.tf` – values printed after `terraform apply`

## Usage
```bash
terraform init      # download providers
terraform validate  # check syntax
terraform plan      # preview changes
terraform apply     # create resources
terraform output    # show outputs
terraform destroy   # delete everything when finished
```
