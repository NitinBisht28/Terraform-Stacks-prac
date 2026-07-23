# Terraform Stacks on AWS using HCP Terraform

This repository demonstrates how to manage AWS infrastructure using **Terraform Stacks** with **HCP Terraform**.

The project is organized into independent Terraform configurations that are orchestrated through a Terraform Stack.

## Architecture

```
                  ┌─────────────────────────────┐
                  │    remote-backend           │
                  │ (Bootstrap Remote Backend)  │
                  └─────────────┬───────────────┘
                                │
              Creates S3 Bucket & DynamoDB Table
                                │
                                ▼
                 Remote Terraform State Backend
                                │
             ┌──────────────────┴──────────────────┐
             ▼                                     ▼
         VPC Configuration                   ECS Configuration
             │                                     │
             └──────────────┬──────────────────────┘
                            ▼
                  Terraform Stack (HCP)
```

## Repository Structure

```text
terraform/
├── ecs/
│   ├── backend.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   ├── terraform.tfvars
│   └── modules/
│       └── ecs/
│
├── remote-backend/
│   ├── providers.tf
│   └── s3.tf
│
├── stack/
│   ├── providers.tfcomponent.hcl
│   ├── resource.tfcomponent.hcl
│   └── devv.tfdeploy.hcl
│
└── vpc/
    ├── backend.tf
    ├── main.tf
    ├── outputs.tf
    └── variables.tf
```

## Project Components

### `remote-backend`

This configuration bootstraps the Terraform remote backend.

It provisions:

- Amazon S3 Bucket for Terraform state
- DynamoDB Table for state locking (if configured)

This is executed **only once** before deploying the remaining infrastructure.

---

### `vpc`

Creates the AWS networking infrastructure.

---

### `ecs`

Creates the ECS infrastructure using a reusable Terraform module.

---

### `stack`

Contains the Terraform Stack configuration used by **HCP Terraform** to orchestrate deployments of the VPC and ECS configurations.

## Deployment Workflow

### Step 1

Deploy the remote backend.

```bash
cd remote-backend
terraform init
terraform apply
```

This creates the S3 backend used by the remaining configurations.

---

### Step 2

Deploy the Stack from HCP Terraform.

The Stack orchestrates:

- VPC
- ECS

Both configurations use the remote S3 backend created during the bootstrap step.

## Technologies

- Terraform
- Terraform Stacks
- HCP Terraform
- AWS
- Amazon S3
- Amazon ECS
- Amazon VPC

## Learning Objectives

This repository demonstrates:

- Terraform Stacks
- HCP Terraform
- Component-based deployments
- Remote backend bootstrapping
- Terraform modules
- AWS infrastructure provisioning
- Remote state management