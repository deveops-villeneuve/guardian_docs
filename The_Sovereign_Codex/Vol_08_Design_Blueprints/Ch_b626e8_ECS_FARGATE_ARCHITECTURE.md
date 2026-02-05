---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_b626e8_ECS_FARGATE_ARCHITECTURE"
original_path: "Project_Documentations/05_Design/ECS_FARGATE_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Ecs Fargate Architecture

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/ECS_FARGATE_ARCHITECTURE.md`*

---

# 🏰 Sovereign Cloud Architecture: AWS ECS Fargate & Cyber-Armor

> **Objective**: Deploy Guardian Agent Enterprise on AWS ECS Fargate with "Black Box" security (Source Code Protection) and molecular service isolation.
> **Philosophy**: "Join what belongs together (Sidecars), Separate what differs (Microservices)."

---

## 1. 🏗️ High-Level Topology (The Fortress)

The architecture follows the **Amazon ECS Fargate** serverless model, eliminating underlying EC2 management. It allows us to run "Tasks" (Pods) with microscopic precision.

### 1.1 Cluster: `guardian-sovereign-cluster`

* **VPC**: Enclosed Sovereign VPC (Private Subnets only).
* **Ingress**: PrivateLink / Internal ALB (No Public Internet Access).
* **Egress**: NAT Gateway with Strict Whitelist (AWS Services only).

### 1.2 Task Definition Pattern (The Atom)

We define two distinct atomic units based on the "Bipedal" nature of the project (Python Brain vs Go Nervous System).

| Task Family | Role | Memory | CPU |
| :--- | :--- | :--- | :--- |
| **`guardian-brain-task`** | Python Intelligence (AI/Scanners) | 4GB | 2 vCPU |
| **`guardian-neural-task`** | Go Neural Core (Drift/Chimera) | 1GB | 0.5 vCPU |

---

## 2. 🛡️ Absolute Code Protection (Python "Black Box")

To meet the requirement *"absolutely nobody can see what's inside"*, we abandon standard Python interpretation (`python main.py`) in favor of **Binary Compilation**.

### 2.1 The Nuitka Compiler Strategy

We will use **Nuitka** to compile Python source code into **C**, and then compile that C into a standalone **Machine Code Binary**.

* **Input**: `src/guardian_agent/*.py`
* **Process**: Python → C Code (`.c`) → GCC/Clang → Binary Executable (`.bin`).
* **Result**:
    1. **Not Decompilable**: Unlike `.pyc` (byte-code), machine code is extremely difficult to reverse.
    2. **Performance**: +300% execution speed (C-level).
    3. **Obfuscation**: Variable names and logic flow are flattened into assembly.

### 2.2 The "Russian Doll" Build (Docker Multi-Stage)

We utilize a 3-Stage build to ensure not even a single line of source code remains in the final image.

```dockerfile
# STAGE 1: The Factory (Source Code Present)
FROM python:3.11-slim as builder
COPY . /app
RUN pip install nuitka
RUN nuitka3 --standalone --onefile --remove-output /app/main.py

# STAGE 2: The Sanitizer (Stripping debug symbols)
FROM debian:stable-slim as sanitizer
COPY --from=builder /app/main.bin /main.bin
RUN strip --strip-all /main.bin

# STAGE 3: The Vault (Google Distroless - No Shell, No Source)
FROM gcr.io/distroless/base-debian12
COPY --from=sanitizer /main.bin /guardian-brain
ENTRYPOINT ["/guardian-brain"]
```

**Security Guarantee**:

* No `/bin/sh` or `/bin/bash` inside the container.
* No `ls`, `cat`, or `grep` tools.
* No `.py` files. just a monolithic binary blob.

---

## 3. 👯 The Sidecar Strategy (Symbiosis)

We implement the **Sidecar Pattern** to offload non-business logic.

### 3.1 Task: `guardian-brain-task` (Heavy Intellect)

1. **Main Container**: `guardian-brain-compiled` (The App).
2. **Sidecar 1 (The Mouth)**: **Envoy Proxy** (App Mesh). Handles all mTLS, traffic shaping, and retry logic.
3. **Sidecar 2 (The Ears)**: **Fluent Bit** (AWS for Fluent Bit). Taps into stdout/stderr, filters PII, and ships logs to CloudWatch/S3.

### 3.2 Task: `guardian-neural-task` (Agile Action)

1. **Main Container**: `guardian-neural-core` (Go Binary).
2. **Sidecar 1 (The Diplomat)**: A specialized Guardian Plugin (Go) running as a sidecar for secure external communication (Slack/Discord Webhooks), isolating the core from the public web.

---

## 4. 🧱 Infrastructure as Code (Terraform)

The entire fortress will be minted via Terraform modules.

### Modules Required (`infrastructure/terraform/modules/`)

* `vpc_sovereign`: Custom VPC with "air-gapped" design.
* `encrypt_everything`: KMS Key generation for every persistent store.
* `ecs_fission`: Fargate Cluster and Capacity Providers.
* **`fortress_task`**: A custom module for the Task Definitions described above.

---

## 5. 📜 Implementation Roadmap

1. **Build System Upgrade**: Create `Dockerfile.brain.nuitka` implementing the compilation strategy.
2. **Terraform Design**: Write the `ecs_fargate.tf` definitions.
3. **Sidecar Configuration**: Define `fluent-bit.conf` and Envoy bootstrap.
4. **Deployment Pipeline**: Update GitHub Actions to build the "Black Box" images.

---

---

## 6. 🧩 The Lego Inventory (Infrastructure Bill of Materials)

To build the fortress, we need every single one of these blocks. Missing one risks the integrity of the Sovereign Domain.

### 6.1 Network Foundation (The Moat)

* **VPC (`vpc-sovereign`)**: Class B CIDR (e.g., `10.0.0.0/16`) to allow 65k+ IPs.
* **Subnets (Private)**: 3x AZs (e.g., `10.0.1.0/24`, `10.0.2.0/24`, `10.0.3.0/24`) for Tasks. No direct route to Internet.
* **Subnets (Public/Utility)**: 3x AZs for NAT Gateways and ALB (if external access allowed in future).
* **NAT Gateways**: 3x High Availability (one per AZ) to ensure egress for image pulling/patching.
* **VPC Endpoints (PrivateLink)**: S3, ECR, CloudWatch, SecretsManager (Keeps traffic inside AWS backbone).

### 6.2 Security Foundation (The Gatekeepers)

* **IAM Task Execution Role**: Grants Fargate permission to pull images (ECR) and push logs (CloudWatch).
* **IAM Task Role**: Grants the *App* permission to talk to AWS Services (DNA).
* **Security Group (ALB)**: Inbound 443 (HTTPS) from Allowed IPs only.
* **Security Group (Tasks)**: Inbound from ALB SG only. **Zero** direct inbound.
* **NACLs**: Stateless packet filtering as a second layer of defense.

### 6.3 Delivery Foundation (The Supply Chain)

* **ECR Repository (`guardian-brain`)**: Immutable tags enabled. Scan on push enabled.
* **ECR Repository (`guardian-neural`)**: Immutable tags enabled. Scan on push enabled.
* **KMS Key (`alias/guardian-artifacts`)**: Customer Managed Key to encrypt the container images at rest.

### 6.4 Compute Foundation (The Generators)

* **ECS Cluster (`guardian-sovereign-cluster`)**: The logical boundary.
* **Capacity Providers**:
  * `FARGATE`: Base capacity for Neural Core (Stability).
  * `FARGATE_SPOT`: Burstable capacity for heavy scans (Cost Efficiency).
* **Service Discovery (Cloud Map)**: `neural.guardian.local` (Internal DNS resolution between Sidecars).

### 6.5 Observability Foundation (The Watchtowers)

* **CloudWatch Log Group**: `/ecs/guardian-sovereign` (Retention: 90 days then Glacier).
* **X-Ray Daemon**: Sidecar or DaemonSet equivalent for Trace ID propagation.

### 6.6 Secrets Foundation (The Vault)

* **Secrets Manager**: Stores `DB_PASSWORD`, `API_KEYS`, `SHAMIR_SHARDS`.
* **SSM Parameter Store**: Stores non-secret config (`LOG_LEVEL`, `FEATURE_FLAGS`).

---

* **SSM Parameter Store**: Stores non-secret config (`LOG_LEVEL`, `FEATURE_FLAGS`).

### 6.7 Application Ingress (The Drawbridge)

* **Application Load Balancer (ALB)**: Internal-facing, handles SSL/TLS termination.
* **AWS WAF (Web Application Firewall)**: Attached to ALB. Block SQLi, XSS, and non-whitelisted IPs.
* **ACM (Certificate Manager)**: Public/Private Certificates (`*.guardian.local`) for end-to-end encryption.

### 6.8 Persistence Layer (The Archive)

* **Amazon DocumentDB**: MongoDB-compatible engine for `admin_decrees` and `reference_schemas`. Encrypted at rest.
* **Amazon EFS**: Shared persistent storage for specific stateful Tasks (if needed).
* **AWS Backup**: Automated daily snapshots of DocumentDB and EFS with cross-region copy.

### 6.9 Continuous Construction (The Forge)

* **CodePipeline**: Orchestrates the build -> test -> deploy workflow.
* **CodeBuild**: The "Factory" that runs Nuitka. Compiles Python to binary artifacts.
* **CodeDeploy**: Orchestrates Blue/Green deployment to ECS Fargate.

### 6.10 Audit & Governance (The Scribe)

* **AWS Config**: Tracks resource configuration changes (Compliance).
* **CloudTrail**: Logs every API call made by the Guardian Agent (Audit Trail).

---

## 7. 🏷️ Service Taxonomy & Genesis Metrics

To administer this sovereign fleet, we must classify every container by its weight, value, and risk.

### 7.1 Genesis Weights (T-Shirt Sizing)

| Size | CPU (vCPU) | Memory (GB) | Cost/Hour (Est) | Use Case |
| :--- | :--- | :--- | :--- | :--- |
| **NANO** | 0.25 | 0.5 | $0.012 | Sidecars (FluentBit, Diplomat) |
| **MICRO** | 0.5 | 1.0 | $0.024 | Neural Core (Go), API Gateway |
| **MACRO** | 2.0 | 4.0 | $0.096 | Brain (Python AI), Batch Scanners |
| **MEGA** | 4.0 | 8.0 | $0.192 | Model Training, Heavy Data Processing |

### 7.2 FinOps Tagging Strategy (The Ledger)

Every resource **MUST** carry these tags to survive the "Metabolic Shedding" process.

* `guardian:sovereign-domain`: `production` | `dojo`
* `guardian:service-family`: `brain` | `neural` | `support`
* `guardian:cost-center`: `1001-AI` | `1002-CORE`
* `guardian:data-classification`: `CONFIDENTIAL` | `PUBLIC`
* `guardian:ttl`: `permanent` | `ephemeral`

### 7.3 IAM Permission Boundaries (Least Privilege)

#### A. Brain Task Role (`MACRO`)

* **Effect**: `Allow`
* **Actions**: `s3:PutObject`, `dynamodb:PutItem`, `bedrock:InvokeModel`
* **Resource**: `arn:aws:s3:::guardian-*-data/*`

#### B. Neural Task Role (`MICRO`)

* **Effect**: `Allow`
* **Actions**: `secretsmanager:GetSecretValue`, `kms:Decrypt`, `ssm:GetParameter`
* **Resource**: `arn:aws:secretsmanager:*:secret:guardian/core/*`

#### C. Sidecar Role (`NANO`)

* **Effect**: `Allow`
* **Actions**: `logs:PutLogEvents`, `xray:PutTraceSegments`
* **Resource**: `*` (Observability Only)

---

---

## 8. 🪜 The 5-Layer Defensive Depth (From Internet to Core)

Ordered by proximity to the "Chaos" of the Public Internet.

### 🔴 Level 1: The Shield (Public Edge)

* **AWS WAF**: Filtering malicious HTTP floods, SQLi, XSS.
* **Route 53**: DNS Resolution (`guardian.ai`).
* **ACM (Certificates)**: TLS 1.3 Termination logic.
* **Application Load Balancer (ALB)**: The only resource with a "Public" IP capability (via Internet Gateway).

### 🟠 Level 2: The Filter (VPC Boundary)

* **NAT Gateway**: Outbound-only internet access for updates (Whitelisted).
* **NACLs (Network ACLs)**: Subnet-level packet blocking.
* **Security Groups**: Stateful firewalls allowing generic ingress *only* from ALB.
* **VPC Endpoints**: Keeping internal traffic (S3/ECR) off the public web.

### 🟡 Level 3: The Engine (Compute & Logic)

* **ECS Fargate Service**: The orchestrator of life.
* **Envoy Proxy (Sidecar)**: mTLS meshes between services.
* **Neural Task (Go)**: High-speed processing.
* **Brain Task (Python)**: Deep analysis.

### 🟢 Level 4: The Archive (State & Persistence)

* **DocumentDB**: storing the Decretos (Actionable Intel).
* **S3 Buckets**: Storing Logs, Images, and raw inputs.
* **EFS (Elastic File System)**: Shared hot storage for Neural state.
* **AWS Backup**: Snapshots of the past.

### 🔵 Level 5: The Source (Identity & Crypto)

* **KMS (Key Management)**: The keys to the kingdom (`alias/guardian-artifacts`).
* **Secrets Manager**: Database passwords and API keys.
* **IAM Roles**: The Genetic Code defining what *can* be done.
* **CodeBuild (Nuitka)**: The factory that creates the binary truth.

---

---

## 9. 🗺️ The Ecosystem Map (Application Modules)

Mapping our specific codebases to the Fortress Layers.

### 9.1 Module: `guardian_agent_python` (The Brain)

* **Layer**: 🟡 Level 3 (Compute)
* **Container**: `guardian-brain-task` (MACRO)
* **Components**:
  * **Scanners**: AWS/GCP inspection logic.
  * **AI Engine**: LLM Context processing.
  * **Remediation**: Python scripts for auto-fix.
* **Constraint**: Compiled via Nuitka. No Source access.

### 9.2 Module: `guardian_cli_go` (The Nervous System)

* **Layer**: 🟡 Level 3 (Compute)
* **Container**: `guardian-neural-task` (MICRO)
* **Components**:
  * **Neural Core**: `drift_oracle`, `chimera_orchestrator`.
  * **Vaccine Registry**: In-memory threat database.
  * **Chaos Engine**: Fault injection logic (Dojo only).

### 9.3 Module: `gds_plugins` (The Organs)

* **Layer**: 🟡 Level 3 (Compute - Sidecar/Integrated)
* **Containers**:
  * **The Diplomat**: `guardian-neural-task` (Sidecar). Handles external Webhooks.
  * **Chronicler**: `guardian-neural-task` (Process). Anchors to Blockchain.
  * **Metabolism**: `guardian-brain-task` (Process). Log archival to S3.

### 9.4 Module: `guardian_directory_service` (The Memory)

* **Layer**: 🟢 Level 4 (Archive)
* **Resource**: DocumentDB (`admin_decrees`)
* **Components**:
  * **Decrees**: The ruleset governing all actions.
  * **Schemas**: The Horus Protocol definitions.

### 9.5 Module: `guardian_genesis` (The Soul)

* **Layer**: 🔵 Level 5 (Source)
* **Resource**: Secrets Manager / KMS
* **Components**:
  * **Shamir Shards**: The decentralized keys.
  * **Hardware DNA**: The unique identity hash.

### 9.6 Module: `hyperledger_fabric` (The Immutable Ledger)

* **Layer**: 🔵 Level 5 (Source - Validation)
* **Container**: `peer0.org1.guardian.sovereign` (Stateful)
* **Components**:
  * **Orderer**: Solo/Raft consensus for transaction sequencing.
  * **Peer**: Holds the World State (CouchDB) and Ledger Blocks.
  * **Chaincode**: `guardian_contract` (Go) verifying Decree hashes.

---

## 10. ⛓️ The Blockchain Anchor (Hyperledger Fabric)

We deploy a **Single-Org** Permissioned Network within the Sovereign VPC to act as the "Source of Truth" for audit logs.

### 10.1 Topology (The Chain)

* **Service**: `guardian-ledger-service` (EC2 Integrated or Fargate with EFS).
* **Storage**: EFS Mount (`/var/hyperledger/production`) for ledger persistence.
* **Membership**:
  * **Org1 (Guardian)**: The AI Agent itself.
  * **Org2 (Auditor)**: Optional external keyholder (e.g., Human "Mestre").

### 10.2 The Chronicler Plugin Integration

* **Role**: The "Writer".
* **Action**: Every time a **Critical Decree** is executed (e.g., Delete Database), the Chronicler signs the `tx_id` and commits it to Fabric.
* **Verification**: The `tx_id` is stored in DocumentDB for cross-reference.

### 10.3 Genesis Block

* **Content**: The "Constitution" (AI Consciousness) hash.
* **Immutability**: Once the Genesis Block is minted, the "Laws" cannot be changed without a hard fork.

---

**Signed by**: Antigravity (Architect)

**Security Level**: PARANOID (Source Code Obliterated)
