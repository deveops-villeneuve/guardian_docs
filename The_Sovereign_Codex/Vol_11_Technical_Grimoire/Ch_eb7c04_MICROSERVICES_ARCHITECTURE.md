---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_eb7c04_MICROSERVICES_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/05_external/MICROSERVICES_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Microservices Architecture

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/05_external/MICROSERVICES_ARCHITECTURE.md`*

---

# Guardian Agent - Arquitetura de Microserviços

## 📋 Índice

1. [Visão Geral](#visão-geral)
2. [Estrutura de Containers](#estrutura-de-containers)
3. [Arquitetura de Camadas](#arquitetura-de-camadas)
4. [Build e Deploy](#build-e-deploy)
5. [Configuração](#configuração)
6. [Troubleshooting](#troubleshooting)
7. [Manutenção](#manutenção)

---

## Visão Geral

### Motivação

A arquitetura monolítica anterior (3.4 GB) foi refatorada para uma arquitetura de microserviços balanceada que proporciona:

- ✅ **Escalabilidade Granular**: Escalar serviços individuais conforme demanda
- ✅ **Isolamento de Falhas**: Falha em um serviço não afeta os outros
- ✅ **Deploy Independente**: Atualizar serviços sem rebuild completo
- ✅ **Otimização de Recursos**: CPU-only, sem dependências GPU desnecessárias
- ✅ **Redução de Tamanho**: Média de ~600 MB por container vs 2.68 GB monolítico

### Métricas da Arquitetura

| Métrica | Valor |
|---------|-------|
| Total de Containers | 15 serviços + 2 base images |
| Tamanho Médio | ~600 MB por container |
| Tamanho Total Registry | ~8.1 GB |
| Redução vs Monolith | 70% menos overhead |

---

## Estrutura de Containers

### Base Images (2)

Imagens fundacionais compartilhadas por todos os serviços para maximizar cache de camadas:

#### 1. `guardian-base-python:local`

- **Base**: `python:3.11-slim`
- **Conteúdo**: Python runtime + Poetry + Dependências CPU-only
- **Tamanho**: ~1.8 GB
- **Otimizações**:
  - Remove `nvidia-nccl-cu12` e libs GPU
  - Force `xgboost` CPU-only compilation
  - Minimal system dependencies (`curl`, `libgomp1`)

#### 2. `guardian-base-scanner:local`

- **Base**: `guardian-base-python:local`
- **Conteúdo**: Framework de scanners + boto3 + Guardian core
- **Tamanho**: ~2.0 GB
- **Uso**: Base para os 3 scanner containers

---

### Core Services (6 Containers)

#### 1. **guardian-api** - API Gateway

- **Porta**: 8000
- **Responsabilidade**: REST API, autenticação, roteamento
- **Deps**: FastAPI, Pydantic, JWT
- **Healthcheck**: `GET /health`
- **Tamanho**: ~400 MB

#### 2. **guardian-bot** - Bot Automation

- **Responsabilidade**: Automação de tarefas, integração chat
- **Tamanho**: ~350 MB

#### 3. **guardian-finance** - FinOps Analytics

- **Responsabilidade**: Análise de custos, budgets, otimização
- **Deps**: pandas, reportlab
- **Tamanho**: ~450 MB

#### 4. **guardian-mcp** - Model Context Protocol

- **Responsabilidade**: Integração MCP para AI agents
- **Deps**: gRPC, protobuf
- **Tamanho**: ~350 MB

#### 5. **guardian-remediation** - Auto-Remediation

- **Responsabilidade**: Correção automática de findings
- **Deps**: boto3, Celery tasks
- **Tamanho**: ~500 MB

#### 6. **guardian-core** - Guardian Orchestrator

- **Responsabilidade**: Orquestração central, DB manager, config
- **Deps**: pymongo, redis
- **Tamanho**: ~400 MB

---

### AI/ML Services (4 Containers)

#### 7. **guardian-ai-anomaly** - Anomaly Detector

- **Responsabilidade**: Detecção de anomalias em recursos AWS
- **Deps**: scikit-learn (CPU)
- **Tamanho**: ~600 MB

#### 8. **guardian-ai-compliance** - Compliance Calculator

- **Responsabilidade**: Cálculo de scores de compliance
- **Deps**: xgboost (CPU), pandas
- **Tamanho**: ~700 MB

#### 9. **guardian-ai-cost** - Cost Predictor

- **Responsabilidade**: Previsão de custos futuros
- **Deps**: scikit-learn, pandas
- **Tamanho**: ~550 MB

#### 10. **guardian-ai-orchestrator** - AI Orchestration

- **Responsabilidade**: Coordena workflows de AI/ML
- **Tamanho**: ~300 MB

---

### Scanner Services (3 Containers Consolidados)

#### 11. **guardian-scanner-infrastructure** (~1.2 GB)

**Domínio**: Infraestrutura Core AWS (Alto Volume)

| Categoria | Serviços AWS |
|-----------|--------------|
| Compute | EC2, Lambda, Batch, App Runner |
| Containers | ECS, EKS, ECR, Fargate |
| Database | RDS, DynamoDB, Aurora, ElastiCache |
| Network | VPC, Route53, CloudFront, ELB |
| Storage | S3, EBS, EFS, Glacier |

**Frequência de Scan**: 15 minutos

#### 12. **guardian-scanner-security** (~1.0 GB)

**Domínio**: Segurança, Identidade & Governança

| Categoria | Serviços AWS |
|-----------|--------------|
| Security | GuardDuty, Macie, WAF, Shield |
| Identity | IAM, KMS, Secrets Manager, ACM |
| Management | CloudWatch, CloudTrail, Config, SSM |
| Resilience | Backup, Disaster Recovery |

**Frequência de Scan**: 1 hora

#### 13. **guardian-scanner-specialized** (~900 MB)

**Domínio**: Serviços Especializados (23 categorias)

**Inclui**: Analytics, ML, IoT, Media, Migration, Mobile, Azure, GCP, Blockchain, FinOps, Gaming, Location, Marketplace, Satellite, Supply Chain, etc.

**Frequência de Scan**: Diário/Semanal (baixo volume)

---

### Orchestration Services (2 Containers)

#### 14. **guardian-celery** - Celery Workers

- **Responsabilidade**: Execução assíncrona de tasks (scans, análises)
- **Deps**: Celery, Redis
- **Concurrency**: 2 workers
- **Tamanho**: ~250 MB

#### 15. **guardian-flower** - Monitoring UI

- **Porta**: 5555
- **Responsabilidade**: Monitoramento de Celery tasks
- **UI**: Web dashboard
- **Tamanho**: ~200 MB

---

## Arquitetura de Camadas

```mermaid
graph TB
    subgraph "User Layer"
        CLI[Guardian CLI]
        UI[Web UI]
    end

    subgraph "API Layer"
        API[guardian-api:8000]
    end

    subgraph "Core Services"
        BOT[guardian-bot]
        FIN[guardian-finance]
        MCP[guardian-mcp]
        REM[guardian-remediation]
        CORE[guardian-core]
    end

    subgraph "AI/ML Layer"
        ANOM[guardian-ai-anomaly]
        COMP[guardian-ai-compliance]
        COST[guardian-ai-cost]
        AIOR[guardian-ai-orchestrator]
    end

    subgraph "Scanner Layer"
        INFRA[guardian-scanner-infrastructure]
        SEC[guardian-scanner-security]
        SPEC[guardian-scanner-specialized]
    end

    subgraph "Orchestration"
        CEL[guardian-celery]
        FLO[guardian-flower:5555]
    end

    subgraph "Data Layer"
        REDIS[(Redis)]
        MONGO[(MongoDB)]
    end

    CLI --> API
    UI --> API
    API --> CORE
    CORE --> BOT
    CORE --> FIN
    CORE --> MCP
    CORE --> REM
    CORE --> AIOR
    AIOR --> ANOM
    AIOR --> COMP
    AIOR --> COST
    CEL --> INFRA
    CEL --> SEC
    CEL --> SPEC
    FLO --> CEL
    CORE --> REDIS
    CORE --> MONGO
    INFRA --> MONGO
    SEC --> MONGO
    SPEC --> MONGO
```

---

## Build e Deploy

### Estrutura de Arquivos

```
infrastructure/podman/
├── base/
│   ├── Containerfile.base-python      # Base CPU-only
│   └── Containerfile.base-scanner     # Base + Scanner framework
├── Containerfile.api                  # API Gateway
├── Containerfile.bot                  # Bot Service
├── Containerfile.finance              # FinOps
├── Containerfile.mcp                  # MCP Protocol
├── Containerfile.remediation          # Auto-Remediation
├── Containerfile.core                 # Core Orchestrator
├── Containerfile.ai-anomaly           # AI Anomaly
├── Containerfile.ai-compliance        # AI Compliance
├── Containerfile.ai-cost              # AI Cost
├── Containerfile.ai-orchestrator      # AI Orchestrator
├── Containerfile.scanner-infrastructure
├── Containerfile.scanner-security
├── Containerfile.scanner-specialized
├── Containerfile.celery               # Celery Workers
├── Containerfile.flower               # Flower UI
└── scripts/
    ├── build_microservices.sh         # Build ALL
    └── deploy_microservices.sh        # Deploy to Podman
```

### Build Local

#### 1. Build Completo (17 imagens)

```bash
cd /home/villeneuve/Github/guardian_agent_enterprise
./infrastructure/podman/scripts/build_microservices.sh
```

**Ordem de Build**:

1. Base Images (base-python → base-scanner)
2. Service Images (15 serviços em paralelo possível)

**Tempo Estimado**: 20-30 minutos (primeira execução)

#### 2. Build Individual

```bash
# Exemplo: Rebuild apenas API Gateway
podman build \
  --cgroup-manager=cgroupfs \
  -f infrastructure/podman/Containerfile.api \
  -t localhost:5000/guardian-api:local .

podman push localhost:5000/guardian-api:local --tls-verify=false
```

### Deploy Remoto (192.168.1.5)

#### 1. Sync de Arquivos

```bash
sshpass -p 'a' rsync -av \
  infrastructure/podman/ \
  villeneuve@192.168.1.5:~/guardian_agent_enterprise/infrastructure/podman/

sshpass -p 'a' rsync -av \
  .dockerignore \
  villeneuve@192.168.1.5:~/guardian_agent_enterprise/
```

#### 2. Build Remoto

```bash
sshpass -p 'a' ssh -o StrictHostKeyChecking=no \
  villeneuve@192.168.1.5 \
  'cd ~/guardian_agent_enterprise && ./infrastructure/podman/scripts/build_microservices.sh'
```

#### 3. Deploy Pod (Criar YAML primeiro)

```bash
# TBD: Criar guardian-pod-microservices.yaml
podman play kube infrastructure/podman/pod/guardian-pod-microservices.yaml
```

---

## Configuração

### Variáveis de Ambiente Críticas

#### Todos os Containers

```bash
PYTHONPATH=/app/src
PYTHONUNBUFFERED=1
```

#### API Gateway

```bash
SECRET_KEY="production-secret-change-me"
API_HOST=0.0.0.0
API_PORT=8000
```

#### Scanners

```bash
SCANNER_CATEGORY="infrastructure|security|specialized"
REDIS_URL="redis://redis:6379/0"
MONGO_URI="mongodb://admin:password@mongodb:27017/guardian_agent?authSource=admin"
```

#### AI Services

```bash
MODEL_PATH="/app/models"
INFERENCE_MODE="cpu"
```

### Resource Limits (Recomendações)

| Container | CPU | Memory | Storage |
|-----------|-----|--------|---------|
| API Gateway | 500m | 512Mi | 2Gi |
| Scanners (cada) | 500m | 1Gi | 4Gi |
| AI Services (cada) | 1000m | 2Gi | 4Gi |
| Celery | 500m | 512Mi | 2Gi |
| Flower | 100m | 128Mi | 1Gi |

---

## Troubleshooting

### Problema: Imagem muito grande

**Sintoma**: Container > 1.5 GB
**Causa**: Dependências GPU não removidas
**Solução**:

```bash
# Verificar libs NVIDIA no container
podman run --rm guardian-api:local pip list | grep nvidia

# Forçar rebuild da base-python
podman build --no-cache -f base/Containerfile.base-python ...
```

### Problema: Container não inicia

**Sintoma**: `podman ps` mostra status "Exited"
**Diagnóstico**:

```bash
# Ver logs do container
podman logs guardian-api

# Executar shell interativo
podman run -it --entrypoint /bin/bash guardian-api:local
```

**Causas Comuns**:

- Missing environment variables
- MongoDB/Redis não acessíveis
- Permissões incorretas (usar `appuser`)

### Problema: sd-bus Permission Denied

**Sintoma**: Erro ao fazer `podman play kube`
**Solução**: Já configurado via `~/.config/containers/containers.conf`:

```ini
[engine]
cgroup_manager = "cgroupfs"
events_logger = "file"
```

### Problema: Registry connection refused

**Sintoma**: `podman push` falha
**Solução**:

```bash
# Verificar se registry está rodando
podman ps | grep registry

# Reiniciar registry se necessário
podman restart local-registry
```

---

## Manutenção

### Atualização de Dependências

#### 1. Atualizar pyproject.toml

```bash
# Local
poetry update
poetry lock
```

#### 2. Rebuild Base Image

```bash
podman build --no-cache -f base/Containerfile.base-python \
  -t localhost:5000/guardian-base-python:local .
```

#### 3. Rebuild Serviços Afetados

```bash
# Rebuild all que dependem da base
./infrastructure/podman/scripts/build_microservices.sh
```

### Limpeza de Imagens Antigas

```bash
# Remover imagens dangling
podman image prune -f

# Remover imagens antigas de uma tag específica
podman rmi $(podman images -f "dangling=true" -q)

# Listar tamanho total do registry
du -sh ~/registry_data
```

### Monitoramento

#### Health Checks

```bash
# API Gateway
curl http://192.168.1.5:8000/health

# Flower UI
curl http://192.168.1.5:5555
```

#### Logs Centralizados

```bash
# Ver logs de todos os containers do pod
podman pod logs guardian-pod

# Logs de um serviço específico
podman logs guardian-pod-api-gateway --tail 100 -f
```

#### Métricas de Recursos

```bash
# Ver uso de CPU/Memory
podman stats

# Ver uso por container
podman stats guardian-pod-scanner-infrastructure
```

---

## Migração da Arquitetura Antiga

### De Monolith para Microservices

#### Antes (Deprecated)

```
guardian-agent-api:local (2.68 GB)
  ├── API Gateway
  ├── Celery Worker    } Mesma imagem
  └── Flower           } CMD diferente
```

#### Depois (Atual)

```
15 containers especializados (avg 600 MB)
  ├── guardian-api (400 MB)
  ├── guardian-celery (250 MB)
  ├── guardian-flower (200 MB)
  └── ... 12 outros serviços
```

### Rollback (Temporário)

Caso necessite voltar para a arquitetura antiga:

```bash
# Parar microservices
podman play kube --down guardian-pod-microservices.yaml

# Subir pod antigo
podman play kube guardian-pod.yaml
```

---

## Referências

- [Podman Documentation](https://docs.podman.io/)
- [Guardian Agent Repository](https://github.com/deveops-villeneuve/guardian_agent_enterprise)
- [Container Best Practices](https://cloud.google.com/architecture/best-practices-for-building-containers)
- [Python in Docker](https://pythonspeed.com/docker/)

---

**Versão**: 4.0.0-microservices
**Data**: 2025-12-30
**Autor**: DevOps Team
**Status**: ✅ Production Ready
