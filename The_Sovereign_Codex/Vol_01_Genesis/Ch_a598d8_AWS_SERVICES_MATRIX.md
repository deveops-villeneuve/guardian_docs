---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_a598d8_AWS_SERVICES_MATRIX"
original_path: "Project_Documentations/14_Genesis/Canvas/AWS_SERVICES_MATRIX.md"
migration_date: "2026-01-31"
---

# Aws Services Matrix

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Canvas/AWS_SERVICES_MATRIX.md`*

---

# ☁️ AWS Services Access Matrix

> Matriz de serviços AWS por tier e categoria

**Fase**: AWS (Primeira Fase)
**Total de Scanners**: 412+

---

## 📊 Matrix por Tier

### Legenda
- ✅ Acesso completo
- 🧪 Sandbox (LocalStack)
- 👁️ Visualização apenas
- ❌ Bloqueado

---

## 1. Compute Services (50+ scanners)

| Serviço | Demo | Pro | Premium | Enterprise |
|---------|:----:|:---:|:-------:|:----------:|
| **EC2** | 🧪 | ✅ | ✅ | ✅ |
| - Instances | 🧪 | ✅ | ✅ | ✅ |
| - Security Groups | 🧪 | ✅ | ✅ | ✅ |
| - EBS Volumes | 🧪 | ✅ | ✅ | ✅ |
| - AMIs | 🧪 | ✅ | ✅ | ✅ |
| - Auto Scaling | ❌ | ✅ | ✅ | ✅ |
| **Lambda** | 🧪 | ✅ | ✅ | ✅ |
| - Functions | 🧪 | ✅ | ✅ | ✅ |
| - Layers | ❌ | ✅ | ✅ | ✅ |
| - Event Sources | ❌ | ✅ | ✅ | ✅ |
| **ECS** | 🧪 | ✅ | ✅ | ✅ |
| - Clusters | 🧪 | ✅ | ✅ | ✅ |
| - Services | 🧪 | ✅ | ✅ | ✅ |
| - Task Definitions | ❌ | ✅ | ✅ | ✅ |
| **EKS** | ❌ | ✅ | ✅ | ✅ |
| - Clusters | ❌ | ✅ | ✅ | ✅ |
| - Node Groups | ❌ | ✅ | ✅ | ✅ |
| **Fargate** | ❌ | ✅ | ✅ | ✅ |
| **Batch** | ❌ | ✅ | ✅ | ✅ |
| **Lightsail** | ❌ | ✅ | ✅ | ✅ |

---

## 2. Storage Services (40+ scanners)

| Serviço | Demo | Pro | Premium | Enterprise |
|---------|:----:|:---:|:-------:|:----------:|
| **S3** | 🧪 | ✅ | ✅ | ✅ |
| - Buckets | 🧪 | ✅ | ✅ | ✅ |
| - Bucket Policies | 🧪 | ✅ | ✅ | ✅ |
| - ACLs | 🧪 | ✅ | ✅ | ✅ |
| - Encryption | 🧪 | ✅ | ✅ | ✅ |
| - Versioning | ❌ | ✅ | ✅ | ✅ |
| - Lifecycle | ❌ | ✅ | ✅ | ✅ |
| **EBS** | 🧪 | ✅ | ✅ | ✅ |
| - Volumes | 🧪 | ✅ | ✅ | ✅ |
| - Snapshots | 🧪 | ✅ | ✅ | ✅ |
| - Encryption | ❌ | ✅ | ✅ | ✅ |
| **EFS** | ❌ | ✅ | ✅ | ✅ |
| **FSx** | ❌ | ✅ | ✅ | ✅ |
| **Glacier** | ❌ | ✅ | ✅ | ✅ |
| **Storage Gateway** | ❌ | ❌ | ✅ | ✅ |

---

## 3. Security & Identity (60+ scanners)

| Serviço | Demo | Pro | Premium | Enterprise |
|---------|:----:|:---:|:-------:|:----------:|
| **IAM** | 🧪 | ✅ | ✅ | ✅ |
| - Users | 🧪 | ✅ | ✅ | ✅ |
| - Roles | 🧪 | ✅ | ✅ | ✅ |
| - Policies | 🧪 | ✅ | ✅ | ✅ |
| - Access Keys | 🧪 | ✅ | ✅ | ✅ |
| - MFA | ❌ | ✅ | ✅ | ✅ |
| - Password Policy | ❌ | ✅ | ✅ | ✅ |
| **KMS** | 🧪 | ✅ | ✅ | ✅ |
| - Keys | 🧪 | ✅ | ✅ | ✅ |
| - Key Rotation | ❌ | ✅ | ✅ | ✅ |
| **Secrets Manager** | 🧪 | ✅ | ✅ | ✅ |
| **GuardDuty** | ❌ | ✅ | ✅ | ✅ |
| **Security Hub** | ❌ | ✅ | ✅ | ✅ |
| **Inspector** | ❌ | ✅ | ✅ | ✅ |
| **Macie** | ❌ | ❌ | ✅ | ✅ |
| **ACM** | ❌ | ✅ | ✅ | ✅ |
| **WAF** | ❌ | ✅ | ✅ | ✅ |
| **Shield** | ❌ | ❌ | ❌ | ✅ |
| **Organizations** | ❌ | ❌ | ❌ | ✅ |
| **SSO** | ❌ | ❌ | ❌ | ✅ |

---

## 4. Database Services (35+ scanners)

| Serviço | Demo | Pro | Premium | Enterprise |
|---------|:----:|:---:|:-------:|:----------:|
| **RDS** | 🧪 | ✅ | ✅ | ✅ |
| - Instances | 🧪 | ✅ | ✅ | ✅ |
| - Encryption | ❌ | ✅ | ✅ | ✅ |
| - Backups | ❌ | ✅ | ✅ | ✅ |
| - Security Groups | 🧪 | ✅ | ✅ | ✅ |
| **DynamoDB** | 🧪 | ✅ | ✅ | ✅ |
| - Tables | 🧪 | ✅ | ✅ | ✅ |
| - Encryption | ❌ | ✅ | ✅ | ✅ |
| **ElastiCache** | ❌ | ✅ | ✅ | ✅ |
| **DocumentDB** | ❌ | ✅ | ✅ | ✅ |
| **Neptune** | ❌ | ❌ | ✅ | ✅ |
| **Redshift** | ❌ | ✅ | ✅ | ✅ |
| **Aurora** | ❌ | ✅ | ✅ | ✅ |

---

## 5. Networking (45+ scanners)

| Serviço | Demo | Pro | Premium | Enterprise |
|---------|:----:|:---:|:-------:|:----------:|
| **VPC** | 🧪 | ✅ | ✅ | ✅ |
| - Subnets | 🧪 | ✅ | ✅ | ✅ |
| - Route Tables | 🧪 | ✅ | ✅ | ✅ |
| - NACLs | 🧪 | ✅ | ✅ | ✅ |
| - Flow Logs | ❌ | ✅ | ✅ | ✅ |
| **CloudFront** | ❌ | ✅ | ✅ | ✅ |
| **Route 53** | ❌ | ✅ | ✅ | ✅ |
| **API Gateway** | ❌ | ✅ | ✅ | ✅ |
| **ELB/ALB/NLB** | 🧪 | ✅ | ✅ | ✅ |
| **Direct Connect** | ❌ | ❌ | ❌ | ✅ |
| **VPN** | ❌ | ❌ | ✅ | ✅ |
| **Transit Gateway** | ❌ | ❌ | ❌ | ✅ |
| **PrivateLink** | ❌ | ❌ | ✅ | ✅ |

---

## 6. Analytics & AI (40+ scanners)

| Serviço | Demo | Pro | Premium | Enterprise |
|---------|:----:|:---:|:-------:|:----------:|
| **Athena** | ❌ | ✅ | ✅ | ✅ |
| **EMR** | ❌ | ❌ | ✅ | ✅ |
| **Kinesis** | ❌ | ✅ | ✅ | ✅ |
| **Glue** | ❌ | ✅ | ✅ | ✅ |
| **QuickSight** | ❌ | ❌ | ✅ | ✅ |
| **SageMaker** | ❌ | ✅ | ✅ | ✅ |
| **Bedrock** | ❌ | ❌ | ✅ | ✅ |
| **Comprehend** | ❌ | ❌ | ✅ | ✅ |
| **Rekognition** | ❌ | ❌ | ✅ | ✅ |

---

## 7. Management & Governance (50+ scanners)

| Serviço | Demo | Pro | Premium | Enterprise |
|---------|:----:|:---:|:-------:|:----------:|
| **CloudWatch** | 👁️ | ✅ | ✅ | ✅ |
| **CloudTrail** | ❌ | ✅ | ✅ | ✅ |
| **Config** | ❌ | ✅ | ✅ | ✅ |
| **Systems Manager** | ❌ | ✅ | ✅ | ✅ |
| **Trusted Advisor** | ❌ | ✅ | ✅ | ✅ |
| **Service Catalog** | ❌ | ❌ | ✅ | ✅ |
| **Control Tower** | ❌ | ❌ | ❌ | ✅ |
| **License Manager** | ❌ | ❌ | ✅ | ✅ |
| **Cost Explorer** | ❌ | ✅ | ✅ | ✅ |
| **Budgets** | ❌ | ✅ | ✅ | ✅ |

---

## 8. Developer Tools (30+ scanners)

| Serviço | Demo | Pro | Premium | Enterprise |
|---------|:----:|:---:|:-------:|:----------:|
| **CodeBuild** | ❌ | ✅ | ✅ | ✅ |
| **CodePipeline** | ❌ | ✅ | ✅ | ✅ |
| **CodeCommit** | ❌ | ✅ | ✅ | ✅ |
| **CodeDeploy** | ❌ | ✅ | ✅ | ✅ |
| **X-Ray** | ❌ | ✅ | ✅ | ✅ |
| **CloudFormation** | ❌ | ✅ | ✅ | ✅ |

---

## 📈 Resumo por Tier

| Tier | Serviços | Scanners | Acesso AWS |
|------|----------|----------|------------|
| **Demo** | 15 | ~50 | LocalStack |
| **Pro** | 80+ | ~300 | Real AWS |
| **Premium** | 100+ | ~380 | Real AWS |
| **Enterprise** | 120+ | 412+ | Multi-account |

---

## 🔄 Upgrade Path

```mermaid
graph LR
    A[Demo<br/>15 serviços] -->|$49/mês| B[Pro<br/>80+ serviços]
    B -->|$149/mês| C[Premium<br/>100+ serviços]
    C -->|Custom| D[Enterprise<br/>412+ scanners]

    style A fill:#c8d6e5
    style B fill:#1dd1a1
    style C fill:#48dbfb
    style D fill:#feca57
```

---

*Guardian Agent Enterprise - AWS Phase 1*
