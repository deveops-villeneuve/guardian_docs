---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_b31a9d_MICROSERVICES_PLAN"
original_path: "infrastructure/podman/MICROSERVICES_PLAN.md"
migration_date: "2026-01-31"
---

# Microservices Plan

> *From 📙 O Território Físico | Source: `infrastructure/podman/MICROSERVICES_PLAN.md`*

---

# Arquitetura Otimizada de Microserviços - Guardian Agent

## 15 Containers Balanceados

---

## 📊 Estrutura Final (15 Imagens)

### 🎯 Core Services (6 Containers)

| # | Container | Módulo | Responsabilidade | Tamanho Est. |
|---|-----------|--------|------------------|--------------|
| 1 | **guardian-api** | `src/api/` | API Gateway FastAPI | ~400 MB |
| 2 | **guardian-bot** | `src/bot/` | Bot Automation | ~350 MB |
| 3 | **guardian-finance** | `src/finance/` | FinOps Analytics | ~450 MB |
| 4 | **guardian-mcp** | `src/mcp/` | Model Context Protocol | ~350 MB |
| 5 | **guardian-remediation** | `src/remediation/` | Auto-Remediation Engine | ~500 MB |
| 6 | **guardian-core** | `src/guardian_agent/` (core) | Orchestrator, DB Manager, Utils | ~400 MB |

---

### 🤖 AI/ML Services (4 Containers)

| # | Container | Módulo | Responsabilidade | Tamanho Est. |
|---|-----------|--------|------------------|--------------|
| 7 | **guardian-ai-anomaly** | `ai_agent/models/anomaly_detector.py` | Detecção de Anomalias | ~600 MB |
| 8 | **guardian-ai-compliance** | `ai_agent/models/compliance_calc.py` | Cálculo de Compliance | ~700 MB |
| 9 | **guardian-ai-cost** | `ai_agent/models/cost_predictor.py` | Previsão de Custos | ~550 MB |
| 10 | **guardian-ai-orchestrator** | `ai_agent/orchestrator.py` | Orquestração AI | ~300 MB |

---

### 🔍 AWS Scanners Consolidados (3 Containers)

#### Container 11: **guardian-scanner-infrastructure** (~1.2 GB)

**Domínio**: Infraestrutura Core AWS (Alto Volume de Recursos)

| Categoria | Serviços AWS | Justificativa |
|-----------|--------------|---------------|
| **Compute** | EC2, Lambda, Batch, App Runner | Maior volume de recursos |
| **Containers** | ECS, EKS, ECR, Fargate | Relacionado a Compute |
| **Database** | RDS, DynamoDB, Aurora, ElastiCache | Alto impacto de compliance |
| **Network** | VPC, Route53, CloudFront, ELB | Infraestrutura crítica |
| **Storage** | S3, EBS, EFS, Glacier | Alto volume de recursos |

---

#### Container 12: **guardian-scanner-security** (~1.0 GB)

**Domínio**: Segurança, Identidade & Governança (Complexidade Alta)

| Categoria | Serviços AWS | Justificativa |
|-----------|--------------|---------------|
| **Security** | GuardDuty, Macie, WAF, Shield | Foco em segurança |
| **Security/Identity** | IAM, KMS, Secrets Manager, ACM | Identidade e criptografia |
| **Management** | CloudWatch, CloudTrail, Config, SSM | Auditoria e monitoramento |
| **Resilience** | Backup, Disaster Recovery | Continuidade de negócios |

---

#### Container 13: **guardian-scanner-specialized** (~900 MB)

**Domínio**: Serviços Especializados (Baixo/Médio Volume)

| Categoria | Serviços AWS | Justificativa |
|-----------|--------------|---------------|
| **Analytics** | QuickSight, Athena, Glue, EMR | BI e Data |
| **App Integration** | SQS, SNS, EventBridge, Step Functions | Messaging |
| **Machine Learning** | SageMaker, Rekognition, Comprehend | ML Especializado |
| **Gen AI** | Bedrock, Q | AI Generativa |
| **IoT** | IoT Core, Greengrass | Internet das Coisas |
| **Media** | MediaConvert, Elastic Transcoder | Processamento de mídia |
| **Migration** | DMS, Migration Hub, Transfer Family | Migração |
| **Developer Tools** | CodeBuild, CodePipeline, CodeDeploy | CI/CD |
| **Mobile** | Amplify, Device Farm | Mobile Development |
| **Business Apps** | WorkMail, Chime, Connect | Business SaaS |
| **Business Productivity** | WorkDocs, WorkSpaces | Produtividade |
| **Azure** | Azure Resources | Multi-cloud |
| **GCP** | Google Cloud Resources | Multi-cloud |
| **Blockchain** | Managed Blockchain | Web3 |
| **Financial** | Cost Explorer, Budgets | FinOps |
| **Game Tech** | GameLift | Gaming |
| **Location** | Location Service | Geolocalização |
| **Marketplace** | AWS Marketplace | Vendas |
| **Satellite** | Ground Station | Satélite |
| **Supply Chain** | Supply Chain Security | Cadeia |
| **End User Computing** | WorkSpaces, AppStream | Desktop virtual |
| **Uncategorized** | Outros serviços | Misc |

---

### ⚙️ Orchestration (2 Containers)

| # | Container | Responsabilidade | Tamanho Est. |
|---|-----------|------------------|--------------|
| 14 | **guardian-celery** | Celery Workers + Beat | ~250 MB |
| 15 | **guardian-flower** | Monitoring UI | ~200 MB |

---

## 📦 Resumo dos Totais

| Categoria | Containers | Tamanho Total |
|-----------|------------|---------------|
| Core Services | 6 | ~2.45 GB |
| AI/ML Services | 4 | ~2.15 GB |
| AWS Scanners | 3 | ~3.1 GB |
| Orchestration | 2 | ~450 MB |
| **TOTAL** | **15** | **~8.1 GB** |

**Tamanho Médio**: ~540 MB por container
**Redução vs. 41 containers**: 67% menos imagens para gerenciar

---

## 🎯 Estratégia de Balanceamento

### Por que 3 scanners consolidados?

1. **Infrastructure Scanner** (5 categorias):
   - Alto volume de recursos (EC2, S3, RDS)
   - Scan frequente (a cada 15 min)
   - Precisa de mais CPU/memória

2. **Security Scanner** (4 categorias):
   - Alta complexidade de regras (IAM, KMS)
   - Scan menos frequente (a cada 1h)
   - Baixo volume, alta criticidade

3. **Specialized Scanner** (23 categorias):
   - Baixo volume individual
   - Scan esporádico (diário/semanal)
   - Pode compartilhar recursos

---

## 🛠️ Implementação

### Estrutura de Diretórios

```
infrastructure/podman/
├── Containerfile.api
├── Containerfile.bot
├── Containerfile.finance
├── Containerfile.mcp
├── Containerfile.remediation
├── Containerfile.core
├── Containerfile.ai-anomaly
├── Containerfile.ai-compliance
├── Containerfile.ai-cost
├── Containerfile.ai-orchestrator
├── Containerfile.scanner-infrastructure
├── Containerfile.scanner-security
├── Containerfile.scanner-specialized
├── Containerfile.celery
├── Containerfile.flower
└── base/
    ├── Containerfile.base-python     # Base comum
    └── Containerfile.base-scanner    # Base para scanners
```

### Build Script Otimizado

```bash
#!/bin/bash
# build_all.sh

IMAGES=(
  "api" "bot" "finance" "mcp" "remediation" "core"
  "ai-anomaly" "ai-compliance" "ai-cost" "ai-orchestrator"
  "scanner-infrastructure" "scanner-security" "scanner-specialized"
  "celery" "flower"
)

for img in "${IMAGES[@]}"; do
  echo "Building guardian-$img..."
  podman build --target $img \
    -f infrastructure/podman/Containerfile.$img \
    -t localhost:5000/guardian-$img:local .

  podman push localhost:5000/guardian-$img:local --tls-verify=false
done
```

---

## ⚡ Vantagens desta Arquitetura

✅ **Escalabilidade Balanceada**: 3 scanners vs 32 reduz complexidade operacional
✅ **Isolamento por Domínio**: Falha em IoT não afeta EC2 scanning
✅ **Deploy Granular**: Atualizar AI sem rebuild de scanners
✅ **Resource Optimization**: Scanner Specialized usa 50% menos memória
✅ **Gerenciamento Simples**: 15 containers vs 41 = 63% menos overhead
