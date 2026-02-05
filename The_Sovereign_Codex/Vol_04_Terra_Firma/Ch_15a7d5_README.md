---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_15a7d5_README"
original_path: "infrastructure/config/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/config/README.md`*

---

# =============================================================================

# INFRASTRUCTURE CONFIGURATION

# =============================================================================

# Central configuration directory for Guardian Agent Enterprise

# =============================================================================

## Arquivos

| Arquivo | Propósito | Uso |
|---------|-----------|-----|
| `guardian.env.example` | Template de variáveis de ambiente | Copie para `.env` |
| `services.yaml` | Service discovery e network config | Referência para infra |
| `hosts.local` | Entradas /etc/hosts para desenvolvimento | Copie para /etc/hosts |

## Uso

### 1. Configuração Local (Development)

```bash
# Copiar template
cp guardian.env.example .env.local

# Editar configurações
vim .env.local

# Carregar variáveis
source .env.local
# ou usar dotenv no Python
```

### 2. Adicionar ao /etc/hosts (Local)

```bash
# Copiar entradas
sudo cat hosts.local >> /etc/hosts
```

### 3. Docker/Podman

Os containers usam o DNS interno do Docker/Podman para resolução.
Serviços são acessíveis pelo nome: `mongodb`, `redis`, `api-gateway`, etc.

### 4. Kubernetes

K8s usa DNS interno para resolução:

```
<service>.<namespace>.svc.cluster.local

Exemplos:
- mongodb.guardian-shared.svc.cluster.local
- api-gateway.guardian-presentation.svc.cluster.local
- ai-orchestrator.guardian-ai.svc.cluster.local
```

## Estrutura de IPs (Podman)

| Subnet | Domínio | Uso |
|--------|---------|-----|
| 172.27.0.x | shared | MongoDB, Redis |
| 172.27.1.x | security | Scanners, Decree |
| 172.27.2.x | ai | Orchestrator, Anomaly, Cost |
| 172.27.3.x | operations | Celery, Flower |
| 172.27.4.x | presentation | API, Panopticon, MCP |
| 172.27.5.x | finops | Finance |

## Variáveis de Ambiente por Domínio

### Shared

```
MONGODB_URI=mongodb://guardian:password@mongodb:27017/guardian
REDIS_URL=redis://redis:6379
```

### Security

```
SCANNER_SECURITY_URL=http://scanner-security:8091
DECREE_ENGINE_URL=http://decree-engine:8093
```

### AI

```
AI_ORCHESTRATOR_URL=grpc://ai-orchestrator:8091
AI_ANOMALY_URL=http://ai-anomaly:8094
```

### Operations

```
CELERY_BROKER_URL=redis://redis:6379/0
FLOWER_URL=http://flower:5555
```

### Presentation

```
API_GATEWAY_URL=http://api-gateway:8080
NEXT_PUBLIC_API_URL=http://api-gateway:8080
```
