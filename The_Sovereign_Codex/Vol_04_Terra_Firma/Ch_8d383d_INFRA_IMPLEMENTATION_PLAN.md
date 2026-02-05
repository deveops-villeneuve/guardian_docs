---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_8d383d_INFRA_IMPLEMENTATION_PLAN"
original_path: "Project_Documentations/05_Design/INFRA_IMPLEMENTATION_PLAN.md"
migration_date: "2026-01-31"
---

# Infra Implementation Plan

> *From 📙 O Território Físico | Source: `Project_Documentations/05_Design/INFRA_IMPLEMENTATION_PLAN.md`*

---

# 🏗️ Infrastructure Implementation Plan (Terraform & Nuitka)

> **Objective**: Implement the "Sovereign Cloud Architecture" defined in `ECS_FARGATE_ARCHITECTURE.md` using Terraform for Infrastructure as Code and Docker for "Black Box" artifact generation.
> **Philosophy**: Modular, Commented, and strictly following the 5-Layer Defensive Depth.

---

## 1. 🏭 Continuous Construction (The Forge)

Before we deploy infrastructure, we must build the "Black Box" artifacts.

### 1.1 The Nuitka Compiler (Pipeline)

* **File**: `docker/Dockerfile.brain.nuitka`
* **Goal**: Compile `src/guardian_agent_python/` into a monolithic binary.
* **Module**: `Brain (Python)`

```dockerfile
# STEP 1: COMPILATION
FROM python:3.11-slim as builder
WORKDIR /app
COPY . .
# Comments: Nuitka converts Python -> C -> Binary.
# --standalone: Embeds all dependencies.
# --onefile: Creates a single executable.
RUN pip install nuitka
RUN nuitka3 --standalone --onefile --remove-output --output-dir=/build src/guardian_agent/main.py
 
# STEP 2: DISTROLESS (The Vault)
FROM gcr.io/distroless/base-debian12
COPY --from=builder /build/main.bin /guardian-brain
ENTRYPOINT ["/guardian-brain"]
```

---

## 2. 🧱 Terraform Modules (The Lego Blocks)

We will create a `modules/` directory to enforce the "Lego Inventory" strategy.

### 2.1 Layer 1: Public Edge (The Shield)

* **Module**: `modules/edge_security`
* **Resources**:
  * `aws_wafv2_web_acl`: The firewall rules (SQLi, XSS, RateLimit).
  * `aws_route53_record`: DNS records.
  * `aws_acm_certificate`: TLS 1.3 certificates.

### 2.2 Layer 2: Network (The Filter)

* **Module**: `modules/sovereign_network`
* **Resources**:
  * `aws_vpc`: The isolated IP block.
  * `aws_subnet`: Private subnets (x3) and Public Utility subnets (x3).
  * `aws_nat_gateway`: Whitelisted egress.
  * `aws_vpc_endpoint`: Interface endpoints for S3/ECR/CloudWatch.

### 2.3 Layer 3: Compute (The Engine)

* **Module**: `modules/fargate_cluster`
* **Resources**:
  * `aws_ecs_cluster`: The logic container.
  * `aws_ecs_capacity_provider`: FARGATE & FARGATE_SPOT strategies.

* **Module**: `modules/task_definition` (Reusable)
* **Inputs**: `cpu`, `memory`, `image_url`, `sidecars` (list).
* **Resources**:
  * `aws_ecs_task_definition`: The "Atom" definition.
  * Configures Envoy and FluentBit sidecars automatically.

### 2.4 Layer 4: State (The Archive)

* **Module**: `modules/encrypted_storage`
* **Resources**:
  * `aws_docdb_cluster`: Encrypted DocumentDB.
  * `aws_efs_file_system`: Encrypted EFS (for Hyperledger).
  * `aws_backup_plan`: Daily automated snapshots.

### 2.5 Layer 5: Source (The Identity)

* **Module**: `modules/iam_dna`
* **Resources**:
  * `aws_iam_role`: Granular permissions (Brain vs Neural).
  * `aws_kms_key`: The master encryption keys.
  * `aws_secretsmanager_secret`: Storage for API Keys and Shards.

---

## 3. ⛓️ Hyperledger Integration (The Anchor)

Implementation of the "Immutable Ledger" module.

### 3.1 Infrastructure

* **Terraform Resource**: `aws_ecs_service` named `guardian-ledger`.
* **Storage**: Mounts `modules/encrypted_storage` EFS volume to `/var/hyperledger`.

### 3.2 Configuration (Genesis)

1. **Generate Crypto Material**: Use `cryptogen` tool locally to create Org1/Org2 certs.
2. **Create Genesis Block**: Use `configtxgen` to mint the "Constitution".
3. **Deploy**: Upload headers to Secrets Manager -> Fargate Task bootstraps the net.

---

## 4. 📜 Execution Steps (The Script)

1. **`terraform init`**: Download providers.
2. **`terraform apply -target=module.sovereign_network`**: Establish the Perimeter.
3. **`terraform apply -target=module.iam_dna`**: Establish Identity.
4. **`codebuild_start_build`**: Trigger Nuitka build for Brain/Neural images.
5. **`terraform apply -target=module.encrypted_storage`**: Create persistence.
6. **`terraform apply -target=module.fargate_cluster`**: Ignite the engine.
7. **`terraform apply`**: Deploy the Services (Tasks).

---

**Status**: Ready for Implementation.
**Approved By**: Antigravity (Architect)
