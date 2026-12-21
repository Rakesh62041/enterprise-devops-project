# Phase 07 — Infrastructure Provisioning with Terraform

Provisioned AWS networking infrastructure using Terraform.

## Resources
- 1 custom VPC (10.70.0.0/16)
- 2 public subnets and 2 private subnets
- 1 Internet Gateway
- 1 public and 1 private route table
- 4 route table associations
- 1 web security group

## Implementation
- Terraform resources, variables, outputs, AWS provider and Availability Zone data source.
- Terraform init, validate, plan and apply.
- AWS CLI verification; 13 AWS resources created.

## Terraform state — important clarification
Phase 07 uses **local Terraform state** in the working directory. State and plan files are excluded by .gitignore and are not committed.

This repository does **not** configure an S3 backend or remote state locking. Do not claim use_lockfile = true.

NAT Gateway was excluded to avoid additional AWS charges. Private subnets currently have no outbound internet route.

Region: us-east-1