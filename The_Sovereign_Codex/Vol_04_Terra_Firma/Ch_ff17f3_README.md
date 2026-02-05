---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_ff17f3_README"
original_path: "infrastructure/podman/legacy_archive/domains/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/domains/README.md`*

---

# =============================================================================

# PODMAN DOMAIN-BASED INFRASTRUCTURE

# =============================================================================

# Aligned with Kubernetes domain structure for consistency

# =============================================================================

## Estrutura

```
podman/
├── domains/                 # ← Domain-based organization
│   ├── shared/              # MongoDB, Redis
│   ├── security/            # Scanners, Decree Engine
│   ├── ai/                  # AI Orchestrator, Anomaly, Cost
│   ├── operations/          # Celery, Flower
│   ├── presentation/        # API, Panopticon, MCP, Bot
│   └── finops/              # Finance, Cost Tracker
│
├── stacks/                  # ← Pre-configured stacks
│   ├── docker-compose.full.yml    # All domains
│   ├── docker-compose.dev.yml     # Dev minimal
│   └── docker-compose.light.yml   # Light stack
│
└── devsecops/               # CI/CD tools (Jenkins, SonarQube, Nexus)
```

## Quick Start

### Deploy por Domínio

```bash
# 1. Primeiro: criar network + shared (dependência de todos)
cd domains/shared
podman-compose -f docker-compose.shared.yml up -d

# 2. Depois: outros domínios conforme necessidade
cd ../security
podman-compose -f docker-compose.security.yml up -d

cd ../ai
podman-compose -f docker-compose.ai.yml up -d

cd ../operations
podman-compose -f docker-compose.operations.yml up -d

cd ../presentation
podman-compose -f docker-compose.presentation.yml up -d

cd ../finops
podman-compose -f docker-compose.finops.yml up -d
```

### Deploy Full Stack

```bash
cd stacks
podman-compose -f docker-compose.full.yml up -d
```

### Deploy Desenvolvimento

```bash
cd stacks
podman-compose -f docker-compose.dev.yml up -d
```

## Domínios e Serviços

| Domínio | Serviços | Portas |
|---------|----------|--------|
| **shared** | mongodb, redis | 27017, 6379 |
| **security** | scanner-security, scanner-infra, decree-engine | 8093 |
| **ai** | ai-orchestrator, ai-anomaly, ai-cost | 8091, 8094, 8095 |
| **operations** | celery-worker, celery-beat, flower | 5555 |
| **presentation** | api-gateway, panopticon, mcp-server, bot | 8080, 3000, 8090 |
| **finops** | finance | 8096 |

## Network

Todos os domínios usam a mesma network: `guardian-network` (172.27.0.0/16)

| Domínio | Subnet |
|---------|--------|
| shared | 172.27.0.x |
| security | 172.27.1.x |
| ai | 172.27.2.x |
| operations | 172.27.3.x |
| presentation | 172.27.4.x |
| finops | 172.27.5.x |

## Paridade com Kubernetes

| Podman | K8s |
|--------|-----|
| `domains/shared/` | `manifests/domains/shared/` |
| `container_name: guardian-mongodb` | `deployment: mongodb` |
| `networks: guardian-network` | `namespace: guardian-shared` |
