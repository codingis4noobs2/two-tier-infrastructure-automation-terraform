# 🏗️ Two-Tier AWS Infrastructure with Terraform

This project provisions a highly available two-tier architecture on AWS using Terraform. It demonstrates Infrastructure as Code (IaC), modular Terraform design, networking, load balancing, auto scaling, database provisioning, DNS, CDN integration, and security best practices.

## Prerequisites

### Option 1: AWS CloudShell (Recommended)

AWS CloudShell already includes:

* AWS CLI
* Git

Open CloudShell from the AWS Console and continue with the deployment steps.

### Option 2: Local/Remote Machine

1. AWS CLI
   https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html

2. Terraform
   https://developer.hashicorp.com/terraform/install

Configure AWS credentials:

```bash
aws configure
```

OR

```bash
aws login # if you are on aws cloudshell, it provides temp. credentials
```

Verify access:

```bash
aws sts get-caller-identity
```

---

## Deployment

Update `variables.tfvars`:

```hcl
RDS-PWD     = "your-secure-password"
DOMAIN-NAME = "your-domain.com"
```

Initialize Terraform:

```bash
terraform init
```

Review the execution plan:

```bash
terraform plan -var-file=variables.tfvars
```

Deploy the infrastructure:

```bash
terraform apply -var-file=variables.tfvars
```

---

## Cleanup

Destroy all created resources:

```bash
terraform destroy
```

---

## AWS Services Used

* VPC
* Public & Private Subnets
* Internet Gateway
* Route Tables
* Security Groups
* IAM
* EC2
* Auto Scaling Group
* Application Load Balancer (ALB)
* Amazon RDS
* Amazon S3
* Route 53
* CloudFront
* AWS Certificate Manager (ACM)
* AWS WAF

---

## Notes

Before deployment:

* Update `variables.tfvars` with your domain and database password.
* Ensure the AWS account has permissions to create all required resources.
* Review Terraform plans before applying changes.
