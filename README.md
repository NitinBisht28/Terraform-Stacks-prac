# Terraform Stacks on AWS using HCP Terraform

This repository demonstrates how to manage AWS infrastructure using **Terraform Stacks** with **HCP Terraform**.

The project is organized into independent Terraform configurations that are orchestrated through a Terraform Stack.

---

## Architecture

```text
                  ┌─────────────────────────────┐
                  │      remote-backend         │
                  │  (Bootstrap Remote Backend) │
                  └─────────────┬───────────────┘
                                │
                    Creates S3 Backend Bucket
                                │
                                ▼
                Remote Terraform State Backend
                    (S3 + use_lockfile = true)
                                │
             ┌──────────────────┴──────────────────┐
             ▼                                     ▼
         VPC Configuration                   ECS Configuration
             │                                     │
             └──────────────┬──────────────────────┘
                            ▼
                  Terraform Stack (HCP)
```

---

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

---

## Project Components

### `remote-backend`

This configuration bootstraps the Terraform remote backend by provisioning an **Amazon S3 bucket** for storing Terraform state.

The backend uses Terraform's native S3 locking mechanism:

```hcl
use_lockfile = true
```

This configuration is executed **once** before deploying the remaining infrastructure.

---

### `vpc`

Contains the Terraform configuration for provisioning AWS networking resources.

The configuration stores its Terraform state in the remote S3 backend created by `remote-backend`.

---

### `ecs`

Contains the Terraform configuration for provisioning Amazon ECS resources using a reusable Terraform module.

Like the VPC configuration, it stores its Terraform state in the same remote S3 backend.

---

### `stack`

Contains the Terraform Stack configuration used by **HCP Terraform** to orchestrate deployments of the VPC and ECS Terraform configurations.

---

## Deployment Workflow

### Step 1 – Bootstrap the Remote Backend

```bash
cd remote-backend
terraform init
terraform apply
```

This provisions the Amazon S3 bucket used as the remote Terraform backend.

---

### Step 2 – Configure the Backend

Both the **VPC** and **ECS** configurations are configured to use the S3 backend:

- Remote Terraform state stored in Amazon S3
- Native state locking using `use_lockfile = true`

---

### Step 3 – Deploy Using HCP Terraform

Connect the repository to an HCP Terraform Stack.

Stack working directory:

```text
stack/
```

The Stack orchestrates the deployment of:

- VPC
- ECS

---

## Technologies Used

- Terraform
- Terraform Stacks
- HCP Terraform
- AWS
- Amazon S3
- Amazon VPC
- Amazon ECS

---

## Learning Objectives

This project demonstrates:

- Terraform Stacks
- HCP Terraform
- Component-based deployments
- Terraform Modules
- Remote Backend Bootstrapping
- Remote State Management
- Native S3 State Locking (`use_lockfile`)
- AWS Infrastructure as Code

---

## Prerequisites

- Terraform 1.13+
- AWS Account
- HCP Terraform Account
- GitHub Repository