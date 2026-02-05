---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_61023d_CONTAINER_BUILD_STRATEGY"
original_path: "Project_Documentations/05_infrastructure/CONTAINER_BUILD_STRATEGY.md"
migration_date: "2026-01-31"
---

# Container Build Strategy

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/CONTAINER_BUILD_STRATEGY.md`*

---

# 🏗️ Container Build & Deploy Strategy

> Estratégia de Build e Deploy para Podman/K8s

## Arquitetura de Imagens

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           REGISTRY ARCHITECTURE                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                     BASE IMAGES (Tier 0)                             │    │
│  │  ┌────────────────┐  ┌────────────────┐  ┌────────────────┐         │    │
│  │  │ python:3.11    │  │ node:20-alpine │  │ golang:1.21    │         │    │
│  │  │ -slim-bookworm │  │                │  │ -alpine        │         │    │
│  │  └────────────────┘  └────────────────┘  └────────────────┘         │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                    │                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                   GUARDIAN BASE (Tier 1)                             │    │
│  │  ┌────────────────────────────────────────────────────────────────┐ │    │
│  │  │              guardian/base:python-3.11                          │ │    │
│  │  │  • Common dependencies (boto3, fastapi, pydantic)              │ │    │
│  │  │  • Security hardening (non-root user, no shell)                │ │    │
│  │  │  • Health check utilities                                      │ │    │
│  │  └────────────────────────────────────────────────────────────────┘ │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                    │                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                 APPLICATION IMAGES (Tier 2)                          │    │
│  │                                                                       │    │
│  │  ┌───────────┐ ┌───────────┐ ┌───────────┐ ┌───────────┐            │    │
│  │  │ api       │ │ scanner   │ │ celery    │ │ mcp       │            │    │
│  │  │ :v1.0.0   │ │ :v1.0.0   │ │ :v1.0.0   │ │ :v1.0.0   │            │    │
│  │  └───────────┘ └───────────┘ └───────────┘ └───────────┘            │    │
│  │                                                                       │    │
│  │  ┌───────────┐ ┌───────────┐ ┌───────────┐ ┌───────────┐            │    │
│  │  │ ai-orch   │ │ ai-anomaly│ │ ai-compl  │ │ ai-cost   │            │    │
│  │  │ :v1.0.0   │ │ :v1.0.0   │ │ :v1.0.0   │ │ :v1.0.0   │            │    │
│  │  └───────────┘ └───────────┘ └───────────┘ └───────────┘            │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Agrupamento por Camada

### Tier 0: Base Images (External)

| Imagem | Uso | Rebuild |
|--------|-----|---------|
| `python:3.11-slim-bookworm` | Backend Python | Nunca |
| `node:20-alpine` | Frontend Next.js | Nunca |
| `golang:1.21-alpine` | CLI Go | Nunca |

### Tier 1: Guardian Base (Semanal)

| Imagem | Conteúdo | Rebuild |
|--------|----------|---------|
| `guardian/base:python-3.11` | deps comuns + security | Semanal/CVE |
| `guardian/base:node-20` | deps frontend | Semanal/CVE |
| `guardian/base:go-1.21` | deps CLI | Semanal/CVE |

### Tier 2: Application Images (Por Merge)

| Grupo | Imagens | Rebuild Trigger |
|-------|---------|-----------------|
| **Core** | api, celery, flower | `src/guardian_agent/api/*` |
| **Scanners** | scanner-security, scanner-infra | `src/guardian_agent/scanner/*` |
| **AI** | ai-orchestrator, ai-anomaly, ai-compliance, ai-cost | `src/guardian_agent/ai/*` |
| **MCP** | mcp-server | `src/mcp/*` |
| **Frontend** | panopticon | `guardian-panopticon/*` |
| **CLI** | guardian-cli | `cmd/*`, `internal/*`, `pkg/*` |

---

## Build Pipeline Design

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           BUILD PIPELINE                                     │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐  │
│  │   DETECT    │───▶│    BUILD    │───▶│    TEST     │───▶│    PUSH     │  │
│  │  Changes    │    │   Images    │    │   Images    │    │  Registry   │  │
│  └─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘  │
│        │                  │                  │                  │           │
│        ▼                  ▼                  ▼                  ▼           │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐  │
│  │ path filter │    │ multi-stage │    │ trivy scan  │    │ tag: sha    │  │
│  │ per group   │    │ builds      │    │ unit tests  │    │ tag: latest │  │
│  │             │    │ layer cache │    │ smoke test  │    │ tag: vX.Y.Z │  │
│  └─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘  │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Estratégia de Separação

### Por Ambiente

| Ambiente | Registry | Image Tag | Trigger |
|----------|----------|-----------|---------|
| **Dev** | localhost:5000 | `:<branch>-<sha>` | Push em qualquer branch |
| **Staging** | registry:5000 | `:staging-<sha>` | Merge em `develop` |
| **Production** | nexus:8082 | `:v<semver>` | Tag release |

### Por Grupo de Mudança

```yaml
# .github/workflows/build-images.yml
on:
  push:
    paths:
      - 'src/guardian_agent/api/**'      # → Build: api, celery
      - 'src/guardian_agent/scanner/**'  # → Build: scanners
      - 'src/guardian_agent/ai/**'       # → Build: ai-*
      - 'src/mcp/**'                     # → Build: mcp
      - 'guardian-panopticon/**'         # → Build: panopticon
      - 'cmd/**'                         # → Build: cli
```

---

## Matriz de Build

| Componente | Containerfile | Dependências | Size Target |
|------------|---------------|--------------|-------------|
| **api** | Containerfile.api | base + fastapi | < 300MB |
| **celery** | Containerfile.celery | base + celery | < 350MB |
| **scanner-security** | Containerfile.scanner-security | base + boto3 | < 400MB |
| **scanner-infra** | Containerfile.scanner-infrastructure | base + tf | < 450MB |
| **ai-orchestrator** | Containerfile.ai-orchestrator | base + langchain | < 500MB |
| **mcp** | Containerfile.mcp | base + mcp-sdk | < 300MB |
| **panopticon** | Dockerfile (next) | node + deps | < 200MB |
| **cli** | Dockerfile.cli | scratch + binary | < 30MB |

---

## Deploy Strategy

### Podman (Dev/Local)

```bash
# Pod único para desenvolvimento rápido
podman pod create guardian-dev \
  --publish 8080:8080 \
  --publish 3000:3000

# Build e run local
podman build -t guardian/api:dev -f Containerfile.api .
podman run --pod guardian-dev guardian/api:dev
```

### Kubernetes (Staging/Prod)

```yaml
# Deploy order respeitando dependências
1. 00-namespace/     # Namespace
2. data-layer/       # MongoDB, Redis, PostgreSQL
3. core-services/    # API, Celery
4. ai-services/      # AI Orchestrator
5. scanners/         # Security scanners
6. frontend/         # Panopticon
7. observability/    # Prometheus, Grafana
```

---

## Proposta de Reorganização

```
infrastructure/
├── images/
│   ├── base/                    # Tier 1 base images
│   │   ├── python/Containerfile
│   │   ├── node/Containerfile
│   │   └── go/Containerfile
│   │
│   ├── core/                    # Core services
│   │   ├── api/Containerfile
│   │   ├── celery/Containerfile
│   │   └── flower/Containerfile
│   │
│   ├── scanners/                # Scanner images
│   │   ├── security/Containerfile
│   │   ├── infrastructure/Containerfile
│   │   └── specialized/Containerfile
│   │
│   ├── ai/                      # AI services
│   │   ├── orchestrator/Containerfile
│   │   ├── anomaly/Containerfile
│   │   ├── compliance/Containerfile
│   │   └── cost/Containerfile
│   │
│   ├── mcp/Containerfile
│   └── cli/Containerfile
│
├── kubernetes/                  # K8s manifests (já organizado)
│
└── podman/
    ├── pods/                    # Pod definitions
    │   ├── guardian-full.yaml
    │   ├── guardian-light.yaml
    │   └── guardian-dev.yaml
    └── compose/                 # Compose files by environment
        ├── docker-compose.dev.yml
        ├── docker-compose.staging.yml
        └── docker-compose.prod.yml
```

---

## CI/CD Flow

```mermaid
graph TD
    A[Git Push] --> B{Path Changed?}
    B -->|src/api/*| C[Build Core]
    B -->|src/scanner/*| D[Build Scanners]
    B -->|src/ai/*| E[Build AI]
    B -->|guardian-panopticon/*| F[Build Frontend]

    C --> G[Trivy Scan]
    D --> G
    E --> G
    F --> G

    G --> H{Vulnerabilities?}
    H -->|Yes| I[Block + Alert]
    H -->|No| J[Push Registry]

    J --> K{Branch?}
    K -->|main| L[Tag: latest + sha]
    K -->|develop| M[Tag: staging]
    K -->|release/*| N[Tag: vX.Y.Z]

    N --> O[ArgoCD Sync]
    O --> P[Deploy K8s]
```

---

## Comandos Úteis

### Build All Images

```bash
# Script para build de todas as imagens
./scripts/build-all-images.sh --tag=v1.0.0

# Build específico por grupo
./scripts/build-images.sh --group=core --tag=dev
./scripts/build-images.sh --group=ai --tag=dev
```

### Push to Registry

```bash
# Push para registry local
podman push guardian/api:dev localhost:5000/guardian/api:dev

# Push para Nexus (prod)
podman push guardian/api:v1.0.0 nexus:8082/guardian/api:v1.0.0
```

---

> **Próximo Passo**: Reorganizar Containerfiles na estrutura proposta?
