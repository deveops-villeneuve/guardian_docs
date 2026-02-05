---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_abadc0_SCANNERS_TABLE"
original_path: "src/cli/docs/SCANNERS_TABLE.md"
migration_date: "2026-01-31"
---

# Scanners Table

> *From 📁 Miscellaneous | Source: `src/cli/docs/SCANNERS_TABLE.md`*

---

# Tabela de Scanners - Guardian CLI

Tabela simplificada de todos os scanners organizados por categoria.

## Visão Geral

| Grupo | Categorias | Scanners | % Total |
|-------|------------|----------|---------|
| 🖥️ Compute & Containers | 3 | 74 | 12% |
| 💾 Storage & Database | 2 | 57 | 9% |
| 🔒 Security | 2 | 71 | 11% |
| 🌐 Networking | 2 | 45 | 7% |
| 🤖 AI/ML | 3 | 101 | 16% |
| 📊 Management | 3 | 175 | 28% |
| 📺 Business & Media | 4 | 55 | 9% |
| 🔧 Specialized | 8 | 49 | 8% |
| **Total** | **29** | **627** | **100%** |

---

## Tabela Detalhada por Categoria

### Compute & Containers

| Categoria | Scanners | Serviços Principais |
|-----------|:--------:|---------------------|
| `compute` | 49 | EC2, Lambda, Batch, Lightsail, AppRunner, AutoScaling |
| `containers` | 15 | ECS, EKS, ECR, Fargate |
| `end_user_computing` | 10 | WorkSpaces, AppStream |

### Storage & Database

| Categoria | Scanners | Serviços Principais |
|-----------|:--------:|---------------------|
| `storage` | 27 | S3, EBS, EFS, FSx, Glacier, Backup |
| `database` | 30 | RDS, DynamoDB, ElastiCache, Redshift, Neptune |

### Security & Identity

| Categoria | Scanners | Serviços Principais |
|-----------|:--------:|---------------------|
| `security` | 43 | IAM, GuardDuty, SecurityHub, WAF, Shield, Detective |
| `security_identity_compliance` | 28 | KMS, Secrets Manager, ACM, SSO, Cognito |

### Networking & Integration

| Categoria | Scanners | Serviços Principais |
|-----------|:--------:|---------------------|
| `network` | 22 | VPC, CloudFront, Route53, ELB, DirectConnect |
| `app_integration` | 23 | EventBridge, SNS, SQS, Step Functions, MQ |

### AI/ML & Analytics

| Categoria | Scanners | Serviços Principais |
|-----------|:--------:|---------------------|
| `machine_learning` | 64 | SageMaker, Rekognition, Comprehend, Polly, Textract |
| `gen_ai` | 7 | Bedrock, Q Business, Q Apps |
| `analytics` | 30 | Athena, EMR, Kinesis, QuickSight, OpenSearch |

### Management & DevOps

| Categoria | Scanners | Serviços Principais |
|-----------|:--------:|---------------------|
| `management` | 121 | CloudWatch, CloudTrail, Config, CloudFormation, Orgs |
| `developer_tools` | 39 | CodeCommit, CodeBuild, CodePipeline, CodeDeploy |
| `migration` | 15 | DMS, MGN, Application Discovery, DataSync |

### Business & Media

| Categoria | Scanners | Serviços Principais |
|-----------|:--------:|---------------------|
| `business_applications` | 21 | Connect, WorkMail, WorkDocs, Chime |
| `business_productivity` | 8 | WorkMail, WorkDocs |
| `media` | 18 | MediaConvert, MediaLive, IVS, Elastic Transcoder |
| `marketplace` | 8 | Marketplace Catalog, Metering |

### Specialized Services

| Categoria | Scanners | Serviços Principais |
|-----------|:--------:|---------------------|
| `iot` | 18 | IoT Core, IoT Analytics, Greengrass |
| `blockchain` | 3 | Managed Blockchain, QLDB |
| `game_tech` | 4 | GameLift |
| `location` | 6 | Location Service |
| `satellite` | 2 | Ground Station |
| `resilience` | 6 | Backup, DRS, Resilience Hub |
| `financial` | 5 | FinSpace |
| `supply_chain` | 2 | Supply Chain |
| `mobile` | 7 | Amplify, Cognito |
| `uncategorized` | 5 | Outros |

---

## Comandos Rápidos por Categoria

```bash
# Compute
guardian scan run --account <ID> --category compute

# Security
guardian scan run --account <ID> --category security,security_identity_compliance

# Database
guardian scan run --account <ID> --category database

# Networking
guardian scan run --account <ID> --category network

# AI/ML
guardian scan run --account <ID> --category machine_learning,gen_ai

# All
guardian scan run --account <ID> --all
```

---

## Legenda de Criticidade

| Nível | Descrição | Exemplo |
|-------|-----------|---------|
| 🔴 CRITICAL | Requer ação imediata | IAM root sem MFA |
| 🟠 HIGH | Risco elevado | S3 público com dados |
| 🟡 MEDIUM | Atenção necessária | Encryption desabilitada |
| 🟢 LOW | Melhoria recomendada | Tags ausentes |
