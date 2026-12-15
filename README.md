# Terraform for DevOps — Hands-On Repository

A comprehensive, hands-on Terraform learning repository for DevOps Engineers. This repository covers Terraform fundamentals to advanced concepts through practical AWS infrastructure projects, reusable modules, and real-world examples.

Learn Infrastructure as Code (IaC) by building and managing AWS resources using Terraform.

---

## 📌 Table of Contents

- [Prerequisites](#-prerequisites)
- [Versions Used](#-versions-used)
- [Repository Structure](#-repository-structure)
- [What You'll Learn](#-what-youll-learn)
- [Terraform Installation](#-terraform-installation)
- [Terraform Commands](#-terraform-commands)
- [Managing Terraform State](#-managing-terraform-state)
- [Variables and Outputs](#-variables-and-outputs)
- [Terraform Workspaces](#-terraform-workspaces)
- [Terraform Testing](#-terraform-testing)
- [Debugging](#-debugging)
- [Getting Started](#-getting-started)

---

## 📋 Prerequisites

Before starting, make sure you have:

- Terraform >= 1.5.0 (Recommended: 1.14.x)
- AWS CLI installed and configured
- An AWS account (Free Tier works for most examples)
- Basic knowledge of AWS and Linux
- Git and GitHub

---

## 🛠️ Versions Used

| Tool | Version |
|---|---|
| Terraform | >= 1.5.0 |
| AWS Provider | ~> 6.0 |
| EKS Module | ~> 21.0 |
| VPC Module | ~> 5.0 |
| AWS CLI | Latest |

---

## 📁 Repository Structure

```text
terraform-for-devops/
│
├── terraform.tf
├── variables.tf
├── ec2.tf
├── s3.tf
├── dynamodb.tf
├── outputs.tf
├── script.sh
├── terra-key.pub
│
├── eks/
│   ├── provider.tf
│   ├── vpc.tf
│   └── eks.tf
│
├── aws_module_project/
│   ├── terraform.tf
│   ├── providers.tf
│   ├── main.tf
│   │
│   └── my_app_infra_module/
│       ├── variables.tf
│       ├── my_server.tf
│       ├── my_bucket.tf
│       ├── my_table.tf
│       └── my_outputs.tf
│
└── examples/
    ├── for_each.tf
    ├── validation.tf
    ├── lifecycle.tf
    ├── moved.tf
    ├── import.tf
    ├── check.tf
    ├── removed.tf
    │
    └── terraform_test/
```

---

## 📚 What You'll Learn

This repository covers the following Terraform concepts:

| Concept | File / Directory |
|---|---|
| Provider and Version Constraints | `terraform.tf` |
| Variables with Validation | `variables.tf`, `examples/validation.tf` |
| EC2 Instances | `ec2.tf` |
| Security Groups and Key Pairs | `ec2.tf` |
| EC2 User Data | `ec2.tf`, `script.sh` |
| S3 Bucket with Versioning and Encryption | `s3.tf` |
| DynamoDB Tables | `dynamodb.tf` |
| Terraform Outputs | `outputs.tf` |
| Reusable Terraform Modules | `aws_module_project/` |
| Multi-Environment Infrastructure | `aws_module_project/main.tf` |
| EKS Cluster | `eks/` |
| VPC for Kubernetes | `eks/vpc.tf` |
| for_each and Dynamic Blocks | `examples/for_each.tf` |
| Lifecycle Rules | `examples/lifecycle.tf` |
| Import Existing Resources | `examples/import.tf` |
| Resource Refactoring | `examples/moved.tf` |
| Continuous Assertions | `examples/check.tf` |
| Safe Resource Removal | `examples/removed.tf` |
| Terraform Testing Framework | `examples/terraform_test/` |

---

## 🚀 Terraform Installation

### 1. Install Terraform on Ubuntu/Linux

```bash
wget -O - https://apt.releases.hashicorp.com/gpg | \
sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg

echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
sudo tee /etc/apt/sources.list.d/hashicorp.list

sudo apt update

sudo apt install terraform
```

Verify installation:

```bash
terraform -v
```

### 2. Install Terraform on macOS

```bash
brew tap hashicorp/tap

brew install hashicorp/tap/terraform
```

### 3. Install Terraform on Windows

Download Terraform from the official website:

https://developer.hashicorp.com/terraform/install

Verify installation:

```powershell
terraform -version
```

---

## ⚙️ Terraform Commands

### 1. Initialize Terraform

```bash
terraform init
```

Initializes the working directory and downloads required providers and modules.

### 2. Format and Validate

```bash
terraform fmt

terraform validate
```

### 3. Preview Infrastructure Changes

```bash
terraform plan
```

### 4. Create Infrastructure

```bash
terraform apply
```

Skip interactive approval:

```bash
terraform apply -auto-approve
```

### 5. Destroy Infrastructure

```bash
terraform destroy
```

Skip interactive approval:

```bash
terraform destroy -auto-approve
```

**Note:** Always review the Terraform plan before applying or destroying infrastructure.

---

## 💾 Managing Terraform State

Terraform state maintains information about the infrastructure managed by Terraform.

### Useful State Commands

```bash
# List managed resources
terraform state list

# Display current state
terraform show

# Move a resource in state
terraform state mv <source> <destination>

# Remove a resource from Terraform state
terraform state rm <resource>
```

### Remote Backend (S3 + DynamoDB)

Example configuration:

```hcl
terraform {
  backend "s3" {
    bucket         = "my-terraform-state"
    key            = "global/s3/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}
```

This example demonstrates remote state storage and DynamoDB-based state locking. Ensure the backend resources exist before initialization.

---

## 🔧 Variables and Outputs

### Pass Variables Through CLI

```bash
terraform apply -var="instance_type=t3.small"
```

### Display All Outputs

```bash
terraform output
```

### Display a Specific Output

```bash
terraform output ec2_public_ip
```

---

## 🌍 Terraform Workspaces

Workspaces help manage multiple Terraform state instances within the same configuration.

```bash
# Create a development workspace
terraform workspace new dev

# Select production workspace
terraform workspace select prod

# List available workspaces
terraform workspace list
```

---

## 🧪 Terraform Testing

Terraform 1.6+ supports native testing through `.tftest.hcl` files.

Run tests:

```bash
terraform test
```

Tests help verify Terraform configurations and infrastructure logic.

---

## 🐛 Debugging Terraform

Enable detailed Terraform debug logs:

```bash
export TF_LOG=DEBUG
```

Save logs to a file:

```bash
terraform apply 2>&1 | tee debug.log
```

---

## 🏁 Getting Started

Follow these steps to get started with this repository:

**Step 1: Clone the repository**

```bash
git clone <YOUR_REPOSITORY_URL>
```

**Step 2: Navigate to the project**

```bash
cd terraform-for-devops
```

**Step 3: Configure AWS credentials**

```bash
aws configure
```

**Step 4: Initialize Terraform**

```bash
terraform init
```

**Step 5: Validate the configuration**

```bash
terraform fmt
terraform validate
```

**Step 6: Preview infrastructure**

```bash
terraform plan
```

**Step 7: Deploy infrastructure**

```bash
terraform apply
```

---

## 🔐 Security Best Practices

- Never commit AWS access keys or secret keys.
- Never commit Terraform state files.
- Add `.terraform/` to `.gitignore`.
- Never commit private SSH keys.
- Use IAM roles and least-privilege permissions.
- Prefer remote state storage for collaborative projects.
- Review Terraform plans before applying changes.
- Be careful with AWS resources that may incur charges.

---

## 📖 Official Documentation

- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS CLI Documentation](https://docs.aws.amazon.com/cli/)
- [Terraform Registry](https://registry.terraform.io/)

---

## 👨‍💻 Author

**Om Shankar**

GitHub: [@omshankar2002](https://github.com/omshankar2002)

---

⭐ If you find this repository useful, consider giving it a star!

**Happy Learning! 🚀**
