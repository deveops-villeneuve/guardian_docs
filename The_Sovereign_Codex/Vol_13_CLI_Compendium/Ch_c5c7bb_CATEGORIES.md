---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_c5c7bb_CATEGORIES"
original_path: "Project_Documentations/18_Guardian_CLI/docs/CATEGORIES.md"
migration_date: "2026-01-31"
---

# Categories

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/docs/CATEGORIES.md`*

---

# Categorias e Diagramas - Guardian CLI (Go)

Diagramas de sequência Mermaid para os grupos de categorias do Guardian CLI.

---

## Visão Geral das Categorias

| Grupo | Categorias | Scanners |
|-------|:----------:|:--------:|
| Compute & Containers | 3 | 74 |
| Storage & Database | 2 | 57 |
| Security | 2 | 71 |
| Networking | 2 | 45 |
| AI/ML | 3 | 101 |
| Management | 3 | 175 |
| Business & Media | 4 | 55 |
| Specialized | 8 | 49 |
| **Total** | **29** | **627** |

---

## 1. Compute & Containers

**Categorias:** `compute`, `containers`, `end_user_computing`

```mermaid
sequenceDiagram
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant EC2 as EC2 Scanner
    participant ECS as ECS Scanner
    participant Lambda as Lambda Scanner

    CLI->>API: scan --category compute
    API->>SC: dispatch_scan(compute)

    par Parallel Scanning
        SC->>EC2: scan_instances()
        SC->>ECS: scan_clusters()
        SC->>Lambda: scan_functions()
    end

    SC-->>API: aggregated_results
    API-->>CLI: {status: complete, findings: 42}
```

---

## 2. Storage & Database

**Categorias:** `storage`, `database`

```mermaid
sequenceDiagram
    participant CLI as Guardian CLI
    participant SC as Scan Orchestrator
    participant S3 as S3 Scanner
    participant RDS as RDS Scanner
    participant DDB as DynamoDB Scanner

    CLI->>SC: scan --category storage,database

    par Storage
        SC->>S3: scan_buckets()
    end

    par Database
        SC->>RDS: scan_instances()
        SC->>DDB: scan_tables()
    end

    SC-->>CLI: {resources: 234, findings: 28}
```

---

## 3. Security & Identity

**Categorias:** `security`, `security_identity_compliance`

```mermaid
sequenceDiagram
    participant CLI as Guardian CLI
    participant SC as Scan Orchestrator
    participant IAM as IAM Scanner
    participant GD as GuardDuty
    participant KMS as KMS Scanner

    CLI->>SC: scan --category security

    SC->>IAM: scan_iam()
    Note over IAM: Users, Roles, MFA

    par Threat Detection
        SC->>GD: get_findings()
        SC->>KMS: scan_keys()
    end

    SC-->>CLI: {score: 78, critical: 3}
```

---

## 4. AI/ML & Analytics

**Categorias:** `machine_learning`, `gen_ai`, `analytics`

```mermaid
sequenceDiagram
    participant CLI as Guardian CLI
    participant SC as Scan Orchestrator
    participant SM as SageMaker
    participant BR as Bedrock
    participant ATH as Athena

    CLI->>SC: scan --category machine_learning,gen_ai

    SC->>SM: scan_sagemaker()
    SC->>BR: scan_bedrock()
    SC->>ATH: scan_workgroups()

    SC-->>CLI: {models: 12, findings: 5}
```

---

## 5. Management & DevOps

**Categorias:** `management`, `developer_tools`, `migration`

```mermaid
sequenceDiagram
    participant CLI as Guardian CLI
    participant SC as Scan Orchestrator
    participant CT as CloudTrail
    participant CW as CloudWatch
    participant CP as CodePipeline

    CLI->>SC: scan --category management

    SC->>CT: scan_trails()
    SC->>CW: scan_alarms()
    SC->>CP: scan_pipelines()

    SC-->>CLI: {compliant: 89%}
```

---

## Fluxo Geral

```mermaid
flowchart TB
    subgraph CLI["Guardian CLI (Go)"]
        CMD[guardian-cli scan]
    end

    subgraph Categories["29 Categories"]
        C1[compute: 49]
        C2[security: 71]
        C3[database: 30]
        C4[management: 121]
        C5[...more: 356]
    end

    subgraph Results["Output"]
        R1[JSON Report]
        R2[Console Output]
    end

    CMD --> C1 & C2 & C3 & C4 & C5
    C1 & C2 & C3 & C4 & C5 --> R1 & R2
```

---

## Comandos por Categoria

```bash
# Compute
guardian-cli scan --account ID --category compute

# Security
guardian-cli scan --account ID --category security,security_identity_compliance

# Database
guardian-cli scan --account ID --category database

# AI/ML
guardian-cli scan --account ID --category machine_learning,gen_ai

# All
guardian-cli scan --account ID --all
```
