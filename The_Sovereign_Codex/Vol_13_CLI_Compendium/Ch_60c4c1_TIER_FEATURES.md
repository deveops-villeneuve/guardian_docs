---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_60c4c1_TIER_FEATURES"
original_path: "Project_Documentations/18_Guardian_CLI/TIER_FEATURES.md"
migration_date: "2026-01-31"
---

# Tier Features

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/TIER_FEATURES.md`*

---

# Guardian Agent Enterprise - Tier Features & Licensing

The Guardian CLI operates on a **Tiered Feature Flag** system. Capabilities are unlocked based on the user's license tier configured in `~/.guardian/config.yaml`.

## Tier Overview

| Tier | Codename | Target Audience | Key Capabilities |
| :--- | :--- | :--- | :--- |
| **FREE** | *Initiate* | Developers, Students | Read-Only Scans, Basic Reports, Public Cloud Scanners (S3/EC2 basics). |
| **PRO** | *Guardian* | DevOps, SREs | **Write Access (Limited)**, Advanced Scans (PCI-DSS/CIS), Authorize/Revoke IP, List IAM/Infra. |
| **ENTERPRISE** | *Architect* | SecOps, Large Orgs | **Full Autonomy**, Automated Remediation ("Fix It"), Mass Provisioning, Data Sovereignty (Encrypted Buckets), Forensics. |

## Feature Matrix

### 1. Identity & Access Management (IAM)

| Feature | Command | Free | Pro | Ent |
| :--- | :--- | :---: | :---: | :---: |
| List Users/Roles | `iam list-users` | ❌ | ✅ | ✅ |
| Get User Details | `iam get-user` | ❌ | ✅ | ✅ |
| Create User/Key | `iam create-user` | ❌ | ❌ | ✅ |
| Delete User/Key | `iam delete-user` | ❌ | ❌ | ✅ |
| Create Role/Policy| `iam create-role` | ❌ | ❌ | ✅ |

### 2. Infrastructure Skills

| Feature | Command | Free | Pro | Ent |
| :--- | :--- | :---: | :---: | :---: |
| **S3** List Buckets | `s3 list` | ❌ | ✅ | ✅ |
| **S3** Secure Bucket | `s3 create-secure` | ❌ | ❌ | ✅ |
| **S3** Block Public | `s3 remediate-public` | ❌ | ❌ | ✅ |
| **EC2** Firewall Allow | `ec2 authorize-ip` | ❌ | ✅ | ✅ |
| **EC2** Firewall Block | `ec2 revoke-ip` | ❌ | ✅ | ✅ |
| **EC2** Quarantine | `ec2 quarantine` | ❌ | ❌ | ✅ |
| **RDS** Snapshot | `rds snapshot` | ❌ | ❌ | ✅ |

### 3. Automated Remediation (Meta-Skill)

| Feature | Command | Free | Pro | Ent |
| :--- | :--- | :---: | :---: | :---: |
| Remediation Engine | `fix` | ❌ | ❌ | ✅ |

> **Note:** The `fix` command is the bridge between the **Horus** (Detection) and **Isis** (Correction) protocols. It allows for "One-Command Heals" of detected vulnerabilities.

## Configuration

To change your tier (for testing or activation):

```yaml
# ~/.guardian/config.yaml
guardian:
  tier: "enterprise" # Options: free, pro, enterprise
```
