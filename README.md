# Terraform: create 2 EC2 instances

This Terraform config creates **2 EC2 instances** in the **default VPC**, using the latest **Amazon Linux 2023** AMI, plus a security group.

## Prerequisites

- Terraform installed (`terraform -version`)
- AWS credentials configured (one of these):
  - `aws configure` (AWS CLI), or
  - environment variables (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, optional `AWS_SESSION_TOKEN`), or
  - an AWS SSO / profile setup you normally use

## Quick start (PowerShell)

From this folder:

```powershell
copy terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

To destroy:

```powershell
terraform destroy
```

## SSH access (optional)

By default, **no inbound ports** are opened.

If you want SSH:

1. Ensure you have an existing EC2 key pair name in AWS (EC2 → Key pairs)
2. Edit `terraform.tfvars` and set:
   - `key_name`
   - `ssh_allowed_cidrs` (recommended: your public IP with `/32`)

Example:

```hcl
key_name          = "my-keypair"
ssh_allowed_cidrs = ["203.0.113.10/32"]
```

After `terraform apply`, Terraform will output the instances' public IPs and DNS names.

