---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_6e22fb_ATDD_INTEGRATION_EC2"
original_path: "Project_Documentations/03_Testing/01_integration/ATDD_INTEGRATION_EC2.md"
migration_date: "2026-01-31"
---

# Atdd Integration Ec2

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/01_integration/ATDD_INTEGRATION_EC2.md`*

---

# 🧪 ATDD: Integration - EC2

> **Layer**: integration
> **Component**: EC2
> **Status**: 🟢 Verified (Reverse Engineered)

## 🎯 Objective

Verify the granular scanning logic for AWS EC2 components, ensuring robustness against mock environment variances (Moto) and correct resource attribute extraction.

## 📋 Scenarios

### 1. Granular Sub-Scanners

- **Empty Region**: Scan should succeed returning empty lists (no crash) when no instances exist.
- **Volumes**: Create EBS volume with Tags -> Verify Scanner finds it by size/tag.
- **Snapshots**: Create Snapshot -> Verify Scanner identifies it by SnapshotId or Description.
- **AMIs (Images)**: Create Custom AMI -> Verify Scanner lists it in `images` array.
- **Security Groups**: Create SG -> Verify presence in scan output.

### 2. Orchestration

- **Regional Scan**: Execute `EC2Scanner(session).scan(regions=[...])` to verify the full aggregation of sub-scanner results into a unified dictionary.

### 3. Resilience

- **Moto Quirks**: Tests must be resilient to default Moto artifacts (e.g., default VPCs) by searching for specific test-created IDs rather than assuming zero-state.
