---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_b8619c_README"
original_path: "infrastructure/kubernetes/manifests/domains/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/kubernetes/manifests/domains/README.md`*

---

# Domain-Based Kubernetes Manifests

> Manifests organizados por Bounded Context (DDD)

## Estrutura

```
domains/
├── shared/           # 📦 Data Layer (MongoDB, Redis)
├── security/         # 🔐 Scanners, Decree Engine
├── ai/               # 🤖 Orchestrator, Anomaly, Cost
├── operations/       # ⚙️ Celery Workers, Flower
├── presentation/     # 🎯 API, Panopticon, MCP
└── finops/           # 💰 Cost Tracker
```

## Namespaces

| Namespace | Domínio | Serviços |
|-----------|---------|----------|
| `guardian-shared` | Shared | mongodb, redis |
| `guardian-security` | Security | scanner-security, scanner-infra, decree-engine |
| `guardian-ai` | AI/ML | ai-orchestrator, ai-anomaly, ai-cost |
| `guardian-ops` | Operations | celery-worker, celery-beat, flower |
| `guardian-presentation` | Presentation | api-gateway, panopticon, mcp-server |
| `guardian-finops` | FinOps | cost-tracker |

## Deploy Order

```bash
# 1. Namespaces first
kubectl apply -f shared/namespace/
kubectl apply -f security/namespace/
kubectl apply -f ai/namespace/
kubectl apply -f operations/namespace/
kubectl apply -f presentation/namespace/
kubectl apply -f finops/namespace/

# 2. Shared (dependências)
kubectl apply -f shared/

# 3. Security (core)
kubectl apply -f security/

# 4. AI (depende de shared)
kubectl apply -f ai/

# 5. Operations (depende de shared)
kubectl apply -f operations/

# 6. FinOps
kubectl apply -f finops/

# 7. Presentation (depende de todos)
kubectl apply -f presentation/
```

## Comunicação Cross-Namespace

| De | Para | Exemplo |
|----|------|---------|
| presentation → shared | `mongodb.guardian-shared:27017` |
| security → shared | `redis.guardian-shared:6379` |
| presentation → ai | `ai-orchestrator.guardian-ai:8091` |
| operations → shared | `redis.guardian-shared:6379` |

## Verify

```bash
kubectl get ns | grep guardian
kubectl get pods -n guardian-shared
kubectl get pods -n guardian-security
kubectl get pods -n guardian-ai
kubectl get pods -n guardian-ops
kubectl get pods -n guardian-presentation
kubectl get pods -n guardian-finops
```
