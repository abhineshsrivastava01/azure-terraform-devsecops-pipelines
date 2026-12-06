# Azure Terraform DevSecOps CI/CD Pipelines

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-DevSecOps-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/features/actions)
[![Terraform](https://img.shields.io/badge/Terraform-IaC_Pipelines-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Security](https://img.shields.io/badge/Checkov_%26_tfsec-Shift_Left-00D2FF?style=for-the-badge&logo=security&logoColor=white)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

Reusable multi-stage **DevSecOps CI/CD pipeline templates** for provisioning and governing **Azure Landing Zones** with **Terraform**. Implements automated `validate`, `security-scan`, `cost-estimation`, `apply`, and scheduled `drift-detection` stages.

---

## Pipeline Architecture

```mermaid
flowchart LR
    PR[Pull Request] --> VAL[Stage 1: Validate & Lint]
    VAL --> SEC[Stage 2: Security Scan - tfsec & Checkov]
    SEC --> COST[Stage 3: FinOps Cost Estimation]
    COST --> PLAN[Terraform Plan]
    PLAN --> GATE{RBAC Approval Gate}
    GATE -->|dev / uat / prod| APPLY[Stage 4: Terraform Apply]
    CRON[Nightly Schedule] --> DRIFT[Stage 5: Drift Detection]
```

---

## Repository Structure

```text
azure-terraform-devsecops-pipelines/
├── .github/
│   └── workflows/
│       ├── terraform-ci-cd.yml        # End-to-end 5-stage DevSecOps workflow
│       └── drift-detection.yml        # Scheduled Landing Zone drift detection
├── pipelines/
│   ├── validate.yml                   # Reusable fmt, validate & tflint template
│   ├── security-scan.yml              # Reusable Checkov & tfsec IaC security gate
│   ├── cost-estimation.yml            # Reusable Infracost FinOps estimation
│   └── apply.yml                      # Environment-gated Terraform apply
├── scripts/
│   ├── validate-landing-zone.ps1      # Pre-flight Azure MG/Sub/RBAC validator
│   └── check-rbac-policies.py         # Policy & RBAC compliance verifier
├── .gitignore
├── LICENSE
└── README.md
```

---

## Quick Start

```bash
# Run local pre-flight validation
pwsh ./scripts/validate-landing-zone.ps1 -Environment dev

# Run RBAC and Azure Policy compliance check
python ./scripts/check-rbac-policies.py --env dev
```

---

## Author

**Abhinesh Srivastava** — DevSecOps Engineer & Cloud Solutions Architect  
[GitHub](https://github.com/abhineshsrivastava01) · [LinkedIn](https://www.linkedin.com/in/abhinesh-srivastav-7a60b83b9/) · `abhineshsrivastav5@gmail.com`
