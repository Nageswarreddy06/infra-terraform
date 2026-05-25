# Infrastructure-as-Code (IaC) Configuration Architecture — Terraform

## 📌 Project Overview
Designed and engineered declarative infrastructure-as-code (IaC) configuration templates using Terraform to automate the provisioning of core cloud network layers and compute resources. This implementation eliminates configuration drift, establishing repeatable environments directly matching enterprise production lifecycle standards.

## 🛠 Tech Stack & Tools
* **IaC Engine:** Terraform CLI
* **Cloud Architecture Provider:** AWS (Amazon Web Services DSL Syntax)
* **Source Control:** Git & GitHub

## 🌐 Architectural Components Provisioned
* **Virtual Private Cloud (VPC):** Established an isolated networking boundary space (`10.0.0.0/16`) to securely run application modules.
* **Network Security Firewall (Security Group):** Configured ingress security rules allowing web application traffic on port `5000` (Flask API Backend) and strict internal routing on database port `3306` (MySQL).
* **Compute Layer (EC2 Instance):** Provisioned a micro Linux virtual machine architecture pinned to specific Amazon Machine Images (AMI) for immutable hosting capacity.

## 📁 How to Validate This Blueprint Locally

### 1. Initialize the Directory
Download the required provider plugin tools and configure the working workspace backend:
```bash
terraform init
Generate and Verify the Execution Plan
Run a dry-run execution preview to validate syntax, resource mapping, and environmental adjustments:
terraform plan
