---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_31fcc9_AWS_FULL_DEPLOY_PLAN"
original_path: "podman-guardian-aws-full-deploy/AWS_FULL_DEPLOY_PLAN.md"
migration_date: "2026-01-31"
---

# Aws Full Deploy Plan

> *From 📁 Miscellaneous | Source: `podman-guardian-aws-full-deploy/AWS_FULL_DEPLOY_PLAN.md`*

---

# Guardian Enterprise - AWS Full Scale Deployment Plan

## 🌍 Visão Geral

Este documento descreve o roteiro de implantação da arquitetura completa de microserviços (15+ containers) na AWS ECS Fargate, utilizando Terraform para Infraestrutura como Código (IaC).

**Target Architecture**:

- **Plataforma**: AWS ECS Fargate (Serverless)
- **Topologia**: Multi-AZ (Us-East-1a / 1b)
- **Segurança**: IAM Least Privilege + VPC Privada
- **Escala**: Auto-scaling baseado em métricas de CPU/Memória

---

## 🏗️ 1. Infraestrutura Core (Terraform)

Caminho: `infrastructure/aws/environments/prod`

### Componentes de Rede (VPC)

- **CIDR**: `10.1.0.0/16` (Produção isolada)
- **Public Subnets**: Apenas para ALB e NAT Gateway
- **Private Subnets**: Para ECS Tasks (Zero acesso direto à internet)
- **Database Subnets**: Para RDS e ElastiCache (Isolamento total)

### Computação (ECS Cluster)

- **Nome**: `guardian-prod-cluster`
- **Container Insights**: Ativado para observabilidade profunda
- **Capacity Providers**: FARGATE e FARGATE_SPOT (para redução de custos em workers)

### Segurança (IAM & Secrets)

- **Task Role**: Permissões granulares para cada grupo de serviços
- **Execution Role**: Acesso ao ECR e CloudWatch Logs
- **Secrets Manager**: Injeção segura de credenciais de DB e API Keys

---

## 🐳 2. Estratégia de Containers e ECR

### Repositórios ECR (15 Imagens)

Serão criados repositórios privados para cada microserviço:

1. `guardian-api`
2. `guardian-core`
3. `guardian-bot`
4. `guardian-finance`
5. `guardian-remediation`
6. `guardian-mcp`
7. `guardian-ai-anomaly`
8. `guardian-ai-compliance`
9. `guardian-ai-cost`
10. `guardian-ai-orchestrator`
11. `guardian-scanner-infrastructure`
12. `guardian-scanner-security`
13. `guardian-scanner-specialized`
14. `guardian-celery`
15. `guardian-flower`

### Pipeline de Build

- Script local (`push-to-ecr.sh`) faz build, tag e push.
- CI/CD (Jenkins) automatiza este processo a cada merge na `main`.

---

## ⚙️ 3. Agrupamento de Task Definitions

Para otimizar custos e gerenciamento, os containers são agrupados em **Pods Lógicos** (ECS Services):

### Group A: API & Core (Alta Disponibilidade)

- **Containers**: `api`, `core`, `bot`, `mcp`
- **Recursos**: 2 vCPU / 4 GB RAM
- **Scaling**: Min 2, Max 20 (baseado em CPU > 60%)
- **Networking**: Exposto via ALB (Porta 80 -> 8000)

### Group B: Workers (Processamento Assíncrono)

- **Containers**: `celery`, `flower`
- **Recursos**: 1 vCPU / 2 GB RAM
- **Scaling**: Baseado em profundidade da fila SQS (Queue Depth)

### Group C: Scanners (Agendados)

- **Containers**: `scanner-infra`, `scanner-sec`, `scanner-spec`
- **Recursos**: 2 vCPU / 4 GB RAM
- **Estratégia**: Execução programada (Scheduled Tasks) ou serviços contínuos com scaling agressivo durante o dia.

### Group D: AI Services (GPU/CPU Intenso)

- **Containers**: `ai-anomaly`, `ai-compliance`
- **Recursos**: 4 vCPU / 8 GB RAM (ou GPU instances se necessário futuramente)

---

## 🚀 4. Plano de Execução (Step-by-Step)

### Phase 1: Provisionamento (Terraform Apply)

1. Configurar credenciais AWS (`aws configure`)
2. Inicializar Terraform:

   ```bash
   cd infrastructure/aws/environments/prod
   terraform init
   ```

3. Aplicar Infraestrutura:

   ```bash
   terraform apply
   ```

   *(Cria VPC, Cluster, ECR, ALB, RDS, ElastiCache)*

### Phase 2: Build & Push

1. Executar script de push massivo:

   ```bash
   ./infrastructure/aws/scripts/push-to-ecr.sh --environment prod
   ```

### Phase 3: Deploy dos Serviços

1. Registrar Task Definitions atualizadas com as novas imagens ECR.
2. Criar/Atualizar ECS Services:

   ```bash
   ./infrastructure/aws/scripts/deploy-services.sh --environment prod
   ```

### Phase 4: Validação

1. **Health Check**: Verificar status no Target Group do ALB.
2. **Smoke Test**: Executar chamada de API `GET /health` via DNS público do ALB.
3. **Logs**: Monitorar CloudWatch Logs para erros de inicialização.

---

## 💰 5. Estimativa de Custos (Mensal)

| Item | Especificação | Custo Est. (USD) |
|------|---------------|------------------|
| ALB | 1 Load Balancer | $25.00 |
| NAT Gateway | 2 AZs | $70.00 |
| Fargate (API) | 2 Tasks (2vCPU/4GB) | $70.00 |
| Fargate (Workers)| 2 Tasks (1vCPU/2GB) | $35.00 |
| RDS (Mongo/DocDB)| db.t3.medium | $70.00 |
| ElastiCache | cache.t3.micro | $15.00 |
| **Total** | **Produção High-Availability** | **~$285.00** |

*Nota: Custos variam conforme auto-scaling e tráfego.*

---

## 📝 Próximos Passos Imediatos

1. [ ] Validar acesso à conta AWS Prod.
2. [ ] Revisar variáveis de ambiente (Secrets) no Terraform.
3. [ ] Executar o primeiro `terraform apply`.
