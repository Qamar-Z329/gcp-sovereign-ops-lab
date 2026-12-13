# Sovereign Cloud Operations & SRE Guide

This guide documents how the `gcp-sovereign-ops-lab` environment relates to sovereign cloud expectations for regulated and public-sector workloads in Germany, alongside practical 2nd-level SRE and incident response habits.

## 1. Sovereign Cloud & Security Context

> **Lab Scope Note:** This repository is a hands-on GCP lab simulation designed to practice sovereign operational habits. A full production sovereign cloud environment (such as a sovereign Google Cloud Dedicated model operated within Germany under frameworks like BSI C5, C3A, or SecNumCloud) involves stricter organizational, legal, operational boundary, and key-management controls than a standalone lab project.

Key pillars reflected in this lab:

- **Data Residency & Network Isolation:** Resources are kept in `europe-west3` (Frankfurt) inside a custom VPC (`sov-lab-vpc`) and private subnet (`sov-lab-private-subnet`) with `sov-lab-vm` having **no external IP**.
- **Zero-Trust Administrative Access:** SSH access is routed through Identity-Aware Proxy (`35.235.240.0/20`) rather than exposing port `22` to the public internet.
- **Compute Integrity & Auditability:** Shielded VM settings protect boot/kernel integrity, while Cloud Audit Logs and standalone SQL queries (`sql/audit_and_triage_queries.sql`) support traceability of administrative and access actions.
- **IAM & Encryption Awareness:**
  - **IAM Least Privilege:** Grant only the minimal roles needed for deployment, IAP tunneling, and log/monitoring inspection rather than broad owner/editor permissions.
  - **Encryption & Key Control:** Data is encrypted in transit (TLS) and at rest; in regulated or sovereign environments, customer/sovereign control over encryption keys (such as CMEK, external key management, or HSM-backed controls) is critical so access remains governed under strict compliance rules.

## 2. SLIs, SLOs, SLAs & Error Budgets (2nd-Level Support View)

- **SLI (Service Level Indicator):** A concrete metric measuring service health—for example, successful SSH/IAP reachability, API error rate, or VM CPU/health check availability.
- **SLO (Service Level Objective):** The internal reliability target for an SLI over a rolling window (for example, `99.9%` monthly availability).
- **SLA (Service Level Agreement):** The external commitment/contract with customers (often tied to remedies or escalation terms) and is typically looser than internal SLOs so teams catch issues early.
- **Error Budget:** `100% - SLO` (for example, `0.1%` allowed unavailability). It helps balance feature/infrastructure changes against reliability: if error budget is healthy, controlled changes proceed; if it runs low or burns fast, focus shifts to stability, remediation, and root-cause fixes.

## 3. Blameless Postmortem Template

Use this structure after a notable incident or recurring alert (such as sustained high CPU or network reachability failure):

- **Incident Summary & Severity:** Date/time window, affected components (`europe-west3`, `sov-lab-vm`, firewall/IAP, monitoring), and customer/service impact.
- **SLO / Error Budget Impact:** Duration of degradation or alert burn and whether error budget thresholds were affected.
- **Timeline (UTC/CET):** Key events from first alert/symptom to triage start, mitigation, and recovery.
- **Root Cause & Contributing Factors:** Technical root cause and any process, configuration, or tooling gaps (avoiding individual blame).
- **What Went Well & Where We Got Lucky:** Effective runbooks, telemetry, or quick isolation; anything that worked only by chance.
- **Action Items (Preventive & Corrective):** Concrete tasks with clear owners and follow-up tracking (for example, adding a diagnostic check, tuning alert thresholds, or tightening IAM/firewall rules).
## 4. Sovereign Encryption, Dedicated Cloud & Future Lab Expansion

- **Dedicated vs. Public Cloud & Key Control:** While this lab uses standard GCP resources in `europe-west3` for hands-on practice, sovereign cloud models for regulated/public-sector workloads (such as Google Cloud Dedicated setups operating under German governance and frameworks like BSI C5, C3A, or SecNumCloud) place stronger emphasis on localized operations, strict access boundaries, and customer/sovereign control over encryption keys—including Customer-Managed Encryption Keys (CMEK), External Key Management (EKM), and Hardware Security Modules (HSMs).
- **Future Lab Expansion Ideas:** To mirror broader production and SRE environments over time, this lab can be extended with **GKE** (containerized workloads and pod/node diagnostics), **Cloud Storage** (object storage lifecycle, IAM/access controls, and audit log export targets), and **Ansible / CI-CD with policy-as-code & security scanning** to automate configuration hardening and pipeline checks.