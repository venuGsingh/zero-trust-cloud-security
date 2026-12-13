# Zero Trust Enterprise Cloud Security

[![Zero Trust](https://img.shields.io/badge/Zero_Trust-NIST_800--207-EF4444?style=for-the-badge&logo=shield&logoColor=white)](#)
[![Entra ID](https://img.shields.io/badge/Microsoft_Entra_ID-PIM_%26_CA-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](#)
[![Terraform](https://img.shields.io/badge/Terraform-Security_Baselines-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Python](https://img.shields.io/badge/CSPM-Compliance_Reporter-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)

Identity-first Zero Trust cloud security architecture integrating Microsoft Entra ID Conditional Access & Privileged Identity Management (PIM), OIDC workload identity federation, Key Vault RBAC & automated secrets lifecycle, micro-segmentation via NSG/Private Link, CSPM posture assessment, and automated compliance reporting.

---

## Zero Trust Security Architecture

```mermaid
graph TD
    USER["User / Engineer"] -->|"MFA + Device Compliance"| CA["Entra ID Conditional Access"]
    CA -->|"Just-In-Time Elevation"| PIM["Privileged Identity Management"]
    CI["CI/CD & Workloads"] -->|"OIDC Federation (No Secrets)"| WI["Managed / Workload Identity"]
    PIM -->|"RBAC Scoped Access"| KV["Key Vault (RBAC + Purge Protection)"]
    WI -->|"Private Endpoint Only"| KV
    NET["Micro-Segmented Subnets (NSG + ASG)"] -->|"Threat Telemetry"| CSPM["Defender for Cloud / CSPM"]
    CSPM --> REP["Automated Security Compliance Reporter"]
```

---

## Repository Structure

```text
zero-trust-cloud-security/
├── terraform/
│   ├── key_vault_secrets.tf         # RBAC-enforced private Key Vault & rotation policy
│   ├── micro_segmentation.tf        # Zero-trust deny-all & tier-based NSG rules
│   ├── workload_identity_oidc.tf    # Secretless GitHub Actions OIDC federated identity
│   └── terraform.tfvars.example
├── policies/
│   └── entra_conditional_access_baseline.json
├── scripts/
│   └── cspm_compliance_report.py    # Automated Zero Trust security posture scorer
├── .gitignore
└── README.md
```

---

## Quick Start

```bash
# 1. Validate Zero Trust Terraform modules
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init -backend=false && terraform validate

# 2. Generate CSPM & Zero Trust posture compliance report
python3 ../scripts/cspm_compliance_report.py
```

---

> **Author:** Venu Gopal · [GitHub](https://github.com/venuGsingh) · [LinkedIn](https://www.linkedin.com/in/venu-gopal-4335a1aa/)
