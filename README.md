# GCP Sovereign Operations Lab (`thales-lab`)

A modular Terraform infrastructure lab provisioning a sovereign-style Google Cloud environment in `europe-west3` (Frankfurt), designed around strict network isolation, Shielded compute, Identity-Aware Proxy (IAP) access, and proactive Cloud Monitoring.

## Overview & Sovereign Cloud Alignment

Regulated and public-sector workloads in Germany require strict data residency, minimal attack surface, and auditable access controls. This lab demonstrates those foundational principles on Google Cloud:

- **Regional Data Residency (`europe-west3`):** All network, compute, and monitoring resources are deployed in Frankfurt (`europe-west3`) using a custom VPC (`sov-lab-vpc`) and isolated private subnet (`sov-lab-private-subnet`, `auto_create_subnetworks = false`).
- **Zero Public Exposure:** The compute instance (`sov-lab-vm`) runs strictly on a private IP (`10.10.1.2/32`) with **no external/public IP address** and **Shielded VM** enabled.
- **Zero-Trust SSH via IAP:** Direct public SSH is eliminated. Inbound TCP port `22` is restricted exclusively to Google's Identity-Aware Proxy range (`35.235.240.0/20`) via the managed `allow-iap-ssh` firewall rule.
- **Proactive Observability:** A Cloud Monitoring alert policy (`sov-lab-high-cpu-policy`) monitors sustained high CPU utilization on `sov-lab-vm` to support fast 2nd-level incident detection and triage.

## Repository Structure

```text
gcp-sovereign-ops-lab/
├── docs/
│   ├── network_reachability_triage.md  # Layer-by-layer network & TLS/DNS debugging guide
│   └── sovereign_and_sre_guide.md      # Sovereign context, SLOs & postmortem template
├── modules/
│   ├── compute/              # Shielded Compute Engine VM without external IP
│   ├── network/              # Custom VPC, private subnet, and IAP SSH firewall rule
│   └── observability/        # Cloud Monitoring alert policy for high CPU
├── scripts/
│   └── health_check.sh       # Automated Linux & network triage script
├── sql/
│   └── audit_and_triage_queries.sql  # SQL queries for audit, IAP access & error triage
├── main.tf                   # Root module orchestration
├── variables.tf              # Input variable definitions
├── outputs.tf                # Root outputs (VPC name, private subnet ID)
├── terraform.tfvars.example  # Sample input variables template
└── README.md                 # Project documentation & troubleshooting log