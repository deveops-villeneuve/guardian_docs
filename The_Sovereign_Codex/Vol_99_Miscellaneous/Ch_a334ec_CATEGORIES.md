---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_a334ec_CATEGORIES"
original_path: "src/cli/docs/CATEGORIES.md"
migration_date: "2026-01-31"
---

# Categories

> *From 📁 Miscellaneous | Source: `src/cli/docs/CATEGORIES.md`*

---

# Categorias e Diagramas de Sequência

Diagramas de sequência Mermaid para cada grupo de categorias do Guardian CLI.

---

## 1. Compute & Containers

**Categorias:** `compute`, `containers`, `end_user_computing`

### Tabela de Serviços

| Categoria | Serviços | Count |
|-----------|----------|-------|
| compute | EC2, Lambda, ECS, EKS, Batch, Lightsail | 49 |
| containers | ECS, EKS, ECR, Fargate, AppRunner | 15 |
| end_user_computing | WorkSpaces, AppStream | 10 |

### Diagrama de Sequência

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant EC2 as EC2 Scanner
    participant ECS as ECS Scanner
    participant EKS as EKS Scanner
    participant Lambda as Lambda Scanner
    participant DB as MongoDB

    CLI->>API: POST /scan {category: "compute"}
    API->>SC: dispatch_scan(compute)

    par Parallel Scanning
        SC->>EC2: scan_instances()
        EC2-->>SC: instances, security_groups, volumes
        SC->>ECS: scan_clusters()
        ECS-->>SC: clusters, services, tasks
        SC->>EKS: scan_clusters()
        EKS-->>SC: clusters, nodegroups
        SC->>Lambda: scan_functions()
        Lambda-->>SC: functions, configs
    end

    SC->>DB: store_findings()
    SC-->>API: scan_results
    API-->>CLI: {status: complete, findings: [...]}
```

---

## 2. Storage & Database

**Categorias:** `storage`, `database`

### Tabela de Serviços

| Categoria | Serviços | Count |
|-----------|----------|-------|
| storage | S3, EBS, EFS, FSx, Glacier, Backup | 27 |
| database | RDS, DynamoDB, ElastiCache, Redshift, Neptune | 30 |

### Diagrama de Sequência

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant S3 as S3 Scanner
    participant RDS as RDS Scanner
    participant DDB as DynamoDB Scanner
    participant EC as ElastiCache Scanner
    participant DB as MongoDB

    CLI->>API: POST /scan {category: "storage,database"}
    API->>SC: dispatch_scan([storage, database])

    par Storage Scanning
        SC->>S3: scan_buckets()
        Note over S3: Check encryption, ACLs, policies
        S3-->>SC: buckets, policies, findings
    end

    par Database Scanning
        SC->>RDS: scan_instances()
        Note over RDS: Check encryption, backups
        RDS-->>SC: instances, snapshots
        SC->>DDB: scan_tables()
        DDB-->>SC: tables, encryption_status
        SC->>EC: scan_clusters()
        EC-->>SC: clusters, replication
    end

    SC->>DB: store_all_findings()
    SC-->>API: aggregated_results
    API-->>CLI: {resources: 234, findings: 42}
```

---

## 3. Security & Identity

**Categorias:** `security`, `security_identity_compliance`

### Tabela de Serviços

| Categoria | Serviços | Count |
|-----------|----------|-------|
| security | IAM, GuardDuty, SecurityHub, WAF, Shield | 43 |
| security_identity_compliance | KMS, Secrets Manager, ACM, SSO | 28 |

### Diagrama de Sequência

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant IAM as IAM Scanner
    participant GD as GuardDuty Scanner
    participant SH as SecurityHub Scanner
    participant KMS as KMS Scanner
    participant SM as SecretsManager Scanner
    participant DB as MongoDB

    CLI->>API: POST /scan {category: "security"}
    API->>SC: dispatch_security_scan()

    SC->>IAM: scan_iam()
    Note over IAM: Users, Roles, Policies, MFA
    IAM-->>SC: iam_findings

    par Threat Detection
        SC->>GD: get_findings()
        GD-->>SC: threat_findings
        SC->>SH: get_standards_status()
        SH-->>SC: compliance_status
    end

    par Encryption Services
        SC->>KMS: scan_keys()
        Note over KMS: Key rotation, policies
        KMS-->>SC: key_findings
        SC->>SM: scan_secrets()
        SM-->>SC: secrets_findings
    end

    SC->>DB: store_security_findings()
    SC-->>API: security_posture_report
    API-->>CLI: {score: 78, critical: 3, high: 12}
```

---

## 4. Networking & Integration

**Categorias:** `network`, `app_integration`

### Tabela de Serviços

| Categoria | Serviços | Count |
|-----------|----------|-------|
| network | VPC, CloudFront, Route53, ELB, DirectConnect | 22 |
| app_integration | EventBridge, SNS, SQS, Step Functions | 23 |

### Diagrama de Sequência

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant VPC as VPC Scanner
    participant R53 as Route53 Scanner
    participant ELB as ELB Scanner
    participant EB as EventBridge Scanner
    participant SQS as SQS Scanner
    participant DB as MongoDB

    CLI->>API: POST /scan {category: "network"}
    API->>SC: dispatch_network_scan()

    SC->>VPC: scan_vpcs()
    Note over VPC: Subnets, NACLs, Security Groups
    VPC-->>SC: vpc_config, sg_findings

    par DNS & Load Balancing
        SC->>R53: scan_zones()
        R53-->>SC: zones, records
        SC->>ELB: scan_load_balancers()
        ELB-->>SC: albs, nlbs, listeners
    end

    par Integration Services
        SC->>EB: scan_event_buses()
        EB-->>SC: rules, targets
        SC->>SQS: scan_queues()
        SQS-->>SC: queues, policies
    end

    SC-->>API: network_topology
    API-->>CLI: {vpcs: 5, subnets: 20, findings: 8}
```

---

## 5. AI/ML & Analytics

**Categorias:** `machine_learning`, `gen_ai`, `analytics`

### Tabela de Serviços

| Categoria | Serviços | Count |
|-----------|----------|-------|
| machine_learning | SageMaker, Rekognition, Comprehend, Transcribe | 64 |
| gen_ai | Bedrock, Q Business, Q Apps | 7 |
| analytics | Athena, EMR, Kinesis, QuickSight, OpenSearch | 30 |

### Diagrama de Sequência

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant SM as SageMaker Scanner
    participant BR as Bedrock Scanner
    participant ATH as Athena Scanner
    participant KIN as Kinesis Scanner
    participant DB as MongoDB

    CLI->>API: POST /scan {category: "machine_learning,gen_ai"}
    API->>SC: dispatch_ml_scan()

    SC->>SM: scan_sagemaker()
    Note over SM: Notebooks, Endpoints, Models
    SM-->>SC: ml_resources

    SC->>BR: scan_bedrock()
    Note over BR: Models, Guardrails
    BR-->>SC: genai_config

    par Analytics
        SC->>ATH: scan_workgroups()
        ATH-->>SC: workgroups, queries
        SC->>KIN: scan_streams()
        KIN-->>SC: streams, shards
    end

    SC->>DB: store_ml_findings()
    SC-->>API: ml_security_report
    API-->>CLI: {models: 12, endpoints: 8, findings: 5}
```

---

## 6. Management & DevOps

**Categorias:** `management`, `developer_tools`, `migration`

### Tabela de Serviços

| Categoria | Serviços | Count |
|-----------|----------|-------|
| management | CloudWatch, CloudTrail, Config, CloudFormation | 121 |
| developer_tools | CodeCommit, CodeBuild, CodePipeline, CodeDeploy | 39 |
| migration | DMS, MGN, Application Discovery | 15 |

### Diagrama de Sequência

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant CT as CloudTrail Scanner
    participant CW as CloudWatch Scanner
    participant CFG as Config Scanner
    participant CP as CodePipeline Scanner
    participant DB as MongoDB

    CLI->>API: POST /scan {category: "management"}
    API->>SC: dispatch_management_scan()

    SC->>CT: scan_trails()
    Note over CT: Logging, multi-region, encryption
    CT-->>SC: trail_config

    par Monitoring
        SC->>CW: scan_alarms()
        CW-->>SC: alarms, metrics
        SC->>CFG: scan_rules()
        CFG-->>SC: compliance_rules
    end

    SC->>CP: scan_pipelines()
    Note over CP: Stages, actions, artifacts
    CP-->>SC: pipeline_config

    SC->>DB: store_governance_findings()
    SC-->>API: governance_report
    API-->>CLI: {trails: 3, alarms: 45, compliant: 89%}
```

---

## 7. Business & Media

**Categorias:** `business_applications`, `business_productivity`, `media`, `marketplace`

### Tabela de Serviços

| Categoria | Serviços | Count |
|-----------|----------|-------|
| business_applications | Connect, WorkMail, WorkDocs | 21 |
| business_productivity | WorkMail, WorkDocs | 8 |
| media | MediaConvert, MediaLive, IVS | 18 |
| marketplace | Marketplace Catalog, Metering | 8 |

### Diagrama de Sequência

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant CON as Connect Scanner
    participant WM as WorkMail Scanner
    participant MC as MediaConvert Scanner
    participant IVS as IVS Scanner
    participant DB as MongoDB

    CLI->>API: POST /scan {category: "business_applications,media"}
    API->>SC: dispatch_business_scan()

    par Business Apps
        SC->>CON: scan_connect_instances()
        CON-->>SC: instances, queues
        SC->>WM: scan_organizations()
        WM-->>SC: orgs, users
    end

    par Media Services
        SC->>MC: scan_jobs()
        MC-->>SC: job_templates
        SC->>IVS: scan_channels()
        IVS-->>SC: channels, streams
    end

    SC->>DB: store_business_findings()
    SC-->>API: business_report
    API-->>CLI: {apps: 15, media_channels: 8}
```

---

## 8. IoT & Specialized

**Categorias:** `iot`, `blockchain`, `game_tech`, `location`, `satellite`, `resilience`

### Tabela de Serviços

| Categoria | Serviços | Count |
|-----------|----------|-------|
| iot | IoT Core, IoT Analytics, Greengrass | 18 |
| blockchain | Managed Blockchain, QLDB | 3 |
| game_tech | GameLift | 4 |
| location | Location Service | 6 |
| satellite | Ground Station | 2 |
| resilience | Backup, DRS, Resilience Hub | 6 |

### Diagrama de Sequência

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as API Gateway
    participant SC as Scan Orchestrator
    participant IOT as IoT Scanner
    participant BC as Blockchain Scanner
    participant GL as GameLift Scanner
    participant BK as Backup Scanner
    participant DB as MongoDB

    CLI->>API: POST /scan {category: "iot,resilience"}
    API->>SC: dispatch_specialized_scan()

    SC->>IOT: scan_things()
    Note over IOT: Things, Policies, Certificates
    IOT-->>SC: iot_inventory

    SC->>BC: scan_networks()
    BC-->>SC: blockchain_config

    SC->>GL: scan_fleets()
    GL-->>SC: game_fleets

    SC->>BK: scan_backup_plans()
    Note over BK: Backup plans, vaults, recovery
    BK-->>SC: backup_status

    SC->>DB: store_specialized_findings()
    SC-->>API: specialized_report
    API-->>CLI: {iot_things: 150, backup_plans: 5}
```

---

## Resumo Visual - Fluxo Geral

```mermaid
flowchart TB
    subgraph CLI["Guardian CLI"]
        CMD[guardian scan run]
    end

    subgraph API["API Gateway :8000"]
        GW[FastAPI Router]
    end

    subgraph Orchestrator["Scan Orchestrator"]
        SO[Orchestrator]
    end

    subgraph Scanners["29 Categories / 627+ Scanners"]
        direction LR
        S1[Compute<br/>49]
        S2[Security<br/>71]
        S3[Database<br/>30]
        S4[ML/AI<br/>71]
        S5[Management<br/>121]
        S6[...<br/>285+]
    end

    subgraph Storage["Data Layer"]
        MG[(MongoDB)]
        RD[(Redis Cache)]
    end

    CMD --> GW
    GW --> SO
    SO --> S1 & S2 & S3 & S4 & S5 & S6
    S1 & S2 & S3 & S4 & S5 & S6 --> MG
    SO --> RD
    MG --> GW
    GW --> CMD
```
