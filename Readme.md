# Infrastructure Provisioning using Terraform on AWS

Provisioned AWS infrastructure using Terraform (Infrastructure as Code) by automating the creation of networking, compute, storage, and IAM resources. Configured a remote backend using Amazon S3 and DynamoDB for secure state management and state locking.

---

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to provision AWS infrastructure automatically.

The infrastructure includes:

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Security Group
- EC2 Instance
- S3 Bucket
- IAM Role
- Remote Backend (S3 + DynamoDB)

---

## Architecture

```
                Terraform

                    │
                    ▼

        AWS Infrastructure

        ├── VPC
        │
        ├── Public Subnet
        │
        ├── Internet Gateway
        │
        ├── Route Table
        │
        ├── Security Group
        │
        ├── EC2 Instance
        │
        ├── IAM Role
        │
        └── S3 Bucket


Terraform Backend

S3 Bucket
│
└── terraform.tfstate

DynamoDB
│
└── State Lock
```

---

# Technologies Used

- Terraform
- AWS CLI
- Amazon EC2
- Amazon VPC
- Amazon S3
- IAM
- DynamoDB

---

# Prerequisites

- AWS Account
- AWS CLI Installed
- Terraform Installed
- IAM User with AdministratorAccess

---

# Project Structure

```
terraform-aws-infrastructure/
│
├── backend.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── main.tf
├── outputs.tf
├── versions.tf
├── README.md
└── .gitignore
```

---

# File Description

## backend.tf

Configures Terraform Remote Backend using

- Amazon S3
- DynamoDB

---

## provider.tf

Configures AWS Provider.

---

## variables.tf

Contains all Terraform variables.

---

## terraform.tfvars

Stores variable values.

Example

```hcl
aws_region = "us-east-1"

instance_type = "t2.micro"

bucket_name = "prakash-app-bucket-853696860046"
```

---

## main.tf

Creates

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Security Group
- EC2 Instance
- IAM Role
- S3 Bucket

---

## outputs.tf

Displays useful information after deployment.

Example

- EC2 Public IP
- Instance ID
- VPC ID
- Bucket Name

---

# Step 1 Clone Repository

```bash
git clone https://github.com/<username>/terraform-aws-infrastructure.git

cd terraform-aws-infrastructure
```

---

# Step 2 Configure AWS CLI

```bash
aws configure
```

Provide

```
Access Key
Secret Key
Region
Output format
```

---

# Step 3 Create Backend S3 Bucket

```bash
aws s3 mb s3://terraform-demo-state-1-bucket-12345
```

---

# Step 4 Create DynamoDB Table

```bash
aws dynamodb create-table \
  --table-name terraform-lock \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region us-east-1
```

---

# Step 5 Initialize Terraform

```bash
terraform init
```

---

# Step 6 Validate Configuration

```bash
terraform validate
```

---

# Step 7 Generate Execution Plan

```bash
terraform plan
```

---

# Step 8 Provision Infrastructure

```bash
terraform apply
```

Type

```
yes
```

---

# Step 9 Verify Resources

Check AWS Console

- EC2
- VPC
- S3
- IAM
- DynamoDB

---

# Step 10 View Outputs

```bash
terraform output
```

Example

```
instance_id

public_ip

bucket_name

vpc_id
```

---

# Step 11 View Terraform State

```bash
terraform state list
```

---

# Step 12 Destroy Infrastructure

```bash
terraform destroy
```

---

# Resources Created

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Route Table Association
- Security Group
- EC2 Instance
- IAM Role
- S3 Bucket
- Remote Backend
- DynamoDB Table

---

# Features

- Infrastructure as Code (IaC)
- Remote State Management
- State Locking
- Modular Terraform Configuration
- Automated AWS Resource Provisioning
- Version Controlled Infrastructure
- Reusable Terraform Variables

---

# Learning Outcomes

- Terraform Basics
- AWS Infrastructure Provisioning
- Remote Backend Configuration
- State Management
- IAM Resource Creation
- Networking using VPC
- EC2 Deployment
- Infrastructure Automation

---

# Future Improvements

- Auto Scaling Group
- Application Load Balancer
- NAT Gateway
- CloudWatch Monitoring
- GitHub Actions CI/CD
- Terraform Modules
- Route53