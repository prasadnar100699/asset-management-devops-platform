# Terraform Configuration

## Overview
This directory contains the Terraform configuration files for managing the infrastructure of the Asset Management Application. Terraform is used to provision and manage cloud resources in a consistent and repeatable manner.

---

## Directory Structure
- `environments/`
  - Contains environment-specific configurations (e.g., `dev`, `staging`, `prod`).
- `global/`
  - Shared configurations such as providers, variables, and versions.
- `modules/`
  - Reusable Terraform modules for resources like VPC, ECS, RDS, etc.

---

## Usage

### Prerequisites
- Install [Terraform](https://www.terraform.io/downloads.html).
- Configure your cloud provider credentials (e.g., AWS, Azure, GCP).

### Steps
1. **Initialize Terraform**:
   ```bash
   terraform init
   ```
2. **Plan Changes**:
   ```bash
   terraform plan -var-file=environments/<environment>/terraform.tfvars
   ```
3. **Apply Changes**:
   ```bash
   terraform apply -var-file=environments/<environment>/terraform.tfvars
   ```
4. **Destroy Resources** (if needed):
   ```bash
   terraform destroy -var-file=environments/<environment>/terraform.tfvars
   ```

---

## Best Practices
- Use environment-specific variable files for isolation.
- Modularize resources for reusability.
- Follow the principle of least privilege for IAM roles.
- Use remote state storage for collaboration.

---

## Contact
For any questions or issues, please contact the repository maintainers.