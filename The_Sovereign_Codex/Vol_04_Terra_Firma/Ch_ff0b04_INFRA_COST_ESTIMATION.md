---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_ff0b04_INFRA_COST_ESTIMATION"
original_path: "Project_Documentations/05_Design/INFRA_COST_ESTIMATION.md"
migration_date: "2026-01-31"
---

# Infra Cost Estimation

> *From 📙 O Território Físico | Source: `Project_Documentations/05_Design/INFRA_COST_ESTIMATION.md`*

---

# 💰 Infrastructure Cost Estimation (Monthly)

> **Context**: Estimates based on `us-east-1` (N. Virginia).
> **Architecture**: Split Stacks (`01_Osiris` hosting the backbone, `00_ISIS` as a symbiotic simulation layer).

---

## 🏛️ Stack 01: Osiris/Horus (The Sovereign Core)

**Critical Infrastructure**: Holds the State, Network, and Production Workloads.

### 1. Fixed Backpack (Base Cost)

The "Price of Sovereignty" - paid simply for existing.

| Service | Config | Monthly Cost | Notes |
| :--- | :--- | :--- | :--- |
| **NAT Gateway** | 3 AZs | $98.55 | Connectivity for private subnets. |
| **WAF Web ACL** | Shield | $10.00 | +$0.60 per million requests. |
| **VPC Endpoints**| Interface (x4) | $29.00 | S3, ECR, Logs, Secrets. |
| **DocumentDB** | `db.t3.medium` | $57.00 | Single Instance. |
| **EFS Storage** | 10GB | $3.00 | Ledger Persistence. |
| **Security** | KMS + Secrets | $6.00 | Encryption & Keys. |
| **Subtotal** | | **~$203.55** | *Fixed Baseline* |

### 2. Variable Compute (Production)

Workloads running 24/7.

| Service | Size | Scale | Monthly (Fargate Spot Mix) |
| :--- | :--- | :--- | :--- |
| **Brain** (Singleton) | 2vCPU/4GB | 1 | ~$72.00 (On-Demand recommended) |
| **Neural** (Elastic) | 0.5vCPU/1GB | 3-10 | ~$30.00 (Mix 3 base + Spot scale) |
| **Ledger** (Anchor) | 2vCPU/4GB | 1 | ~$22.00 (Spot feasible for Peer) |
| **Subtotal** | | | **~$124.00** |

### 🔴 Total Osiris (Est): ~$327.55 / mês

---

## 🔮 Stack 00: ISIS (The Mirror World)

**Symbiotic Layer**: Leverages Osiris's Network/VPC. **Zero Overhead**.

### 1. The "Ghost" State (Idle)

When `desired_count = 0`.

* **Cost**: **$0.00**
* *Note*: Reuses Osiris NAT/VPC. No duplicated infrastructure fees.

### 2. The Simulation (Active)

When triggered (e.g., 48h Simulation Cycle).

* **Task**: "Heavy Lifter" (4 vCPU, 8GB RAM).
* **Strategy**: 100% FARGATE_SPOT (~70% savings).

| Duration | Cost per Hour | Total Event Cost |
| :--- | :--- | :--- |
| **1 Hour** | $0.052 (Spot) | $0.05 |
| **24 Hours** | $1.25 (Spot) | $1.25 |
| **1 Week** | $8.75 (Spot) | $8.75 |

### 🟢 Total ISIS: On-Demand (Pay-as-you-Simulate)

---

## 📊 Grand Strategy

1. **Osiris (Production)**:
    * **Focus**: Stability.
    * **Cost Driver**: Network (NAT) & Database.
    * **Optimization**: Use Savings Plans for Compute.

2. **ISIS (R&D)**:
    * **Focus**: High Compute / Burst.
    * **Cost Driver**: None (purely variable).
    * **Optimization**: Already optimized by design (Spot + Shared VPC).
