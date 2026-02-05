---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_f4764d_DOMAIN_ORGANIZATION"
original_path: "Project_Documentations/05_infrastructure/DOMAIN_ORGANIZATION.md"
migration_date: "2026-01-31"
---

# Domain Organization

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/DOMAIN_ORGANIZATION.md`*

---

# 🏛️ Domain-Driven Organization

> Organização das Aplicações por Domínios e Subdomínios

---

## Mapa de Domínios

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    GUARDIAN AGENT ENTERPRISE - DOMAIN MAP                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                    🔐 SECURITY DOMAIN                                │    │
│  │                                                                       │    │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐               │    │
│  │  │   Scanning   │  │  Compliance  │  │   Threat     │               │    │
│  │  │              │  │              │  │   Intel      │               │    │
│  │  │ • scanner-   │  │ • decree-    │  │ • security-  │               │    │
│  │  │   security   │  │   engine     │  │   hub        │               │    │
│  │  │ • scanner-   │  │ • policy-    │  │ • cve-feed   │               │    │
│  │  │   infra      │  │   validator  │  │ • alert-mgr  │               │    │
│  │  └──────────────┘  └──────────────┘  └──────────────┘               │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                    🤖 AI/ML DOMAIN                                   │    │
│  │                                                                       │    │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐               │    │
│  │  │  Analysis    │  │  Prediction  │  │ Optimization │               │    │
│  │  │              │  │              │  │              │               │    │
│  │  │ • ai-        │  │ • ai-anomaly │  │ • ai-cost    │               │    │
│  │  │   orchestr   │  │ • ai-        │  │ • ai-        │               │    │
│  │  │ • matrix     │  │   predictor  │  │   recommend  │               │    │
│  │  │ • analyzer   │  │              │  │              │               │    │
│  │  └──────────────┘  └──────────────┘  └──────────────┘               │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                    ⚙️ OPERATIONS DOMAIN                              │    │
│  │                                                                       │    │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐               │    │
│  │  │ Remediation  │  │  Automation  │  │ Notification │               │    │
│  │  │              │  │              │  │              │               │    │
│  │  │ • remediate- │  │ • celery-    │  │ • alert-     │               │    │
│  │  │   queue      │  │   worker     │  │   dispatcher │               │    │
│  │  │ • action-    │  │ • scheduler  │  │ • webhook-   │               │    │
│  │  │   executor   │  │ • workflow   │  │   handler    │               │    │
│  │  └──────────────┘  └──────────────┘  └──────────────┘               │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                    🎯 PRESENTATION DOMAIN                            │    │
│  │                                                                       │    │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐               │    │
│  │  │     Web      │  │     CLI      │  │  Integration │               │    │
│  │  │              │  │              │  │              │               │    │
│  │  │ • panopticon │  │ • guardian-  │  │ • mcp-server │               │    │
│  │  │ • api-       │  │   cli        │  │ • bot        │               │    │
│  │  │   gateway    │  │              │  │ • webhooks   │               │    │
│  │  └──────────────┘  └──────────────┘  └──────────────┘               │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                    💰 FINOPS DOMAIN                                  │    │
│  │                                                                       │    │
│  │  ┌──────────────┐  ┌──────────────┐                                  │    │
│  │  │   Billing    │  │   Forecast   │                                  │    │
│  │  │              │  │              │                                  │    │
│  │  │ • cost-      │  │ • budget-    │                                  │    │
│  │  │   tracker    │  │   predictor  │                                  │    │
│  │  │ • usage-     │  │ • savings-   │                                  │    │
│  │  │   analyzer   │  │   recommender│                                  │    │
│  │  └──────────────┘  └──────────────┘                                  │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Estrutura por Domínio

### 1. 🔐 Security Domain

| Subdomínio | Serviços | Responsabilidade |
|------------|----------|------------------|
| **Scanning** | `scanner-security`, `scanner-infra` | Varredura de recursos AWS |
| **Compliance** | `decree-engine`, `policy-validator` | Validação de políticas e decrees |
| **Threat Intel** | `security-hub`, `cve-feed` | Agregação de ameaças |

### 2. 🤖 AI/ML Domain

| Subdomínio | Serviços | Responsabilidade |
|------------|----------|------------------|
| **Analysis** | `ai-orchestrator`, `matrix`, `analyzer` | Análise de dados |
| **Prediction** | `ai-anomaly`, `ai-predictor` | Detecção de anomalias |
| **Optimization** | `ai-cost`, `ai-recommend` | Otimização de custos |

### 3. ⚙️ Operations Domain

| Subdomínio | Serviços | Responsabilidade |
|------------|----------|------------------|
| **Remediation** | `remediate-queue`, `action-executor` | Correção automática |
| **Automation** | `celery-worker`, `scheduler` | Jobs e agendamento |
| **Notification** | `alert-dispatcher`, `webhook-handler` | Alertas e notificações |

### 4. 🎯 Presentation Domain

| Subdomínio | Serviços | Responsabilidade |
|------------|----------|------------------|
| **Web** | `panopticon`, `api-gateway` | UI e API REST |
| **CLI** | `guardian-cli` | Interface de linha de comando |
| **Integration** | `mcp-server`, `bot` | Integrações externas |

### 5. 💰 FinOps Domain

| Subdomínio | Serviços | Responsabilidade |
|------------|----------|------------------|
| **Billing** | `cost-tracker`, `usage-analyzer` | Monitoramento de custos |
| **Forecast** | `budget-predictor`, `savings-recommender` | Previsão orçamentária |

---

## Estrutura de Diretórios por Domínio

```
guardian-agent-enterprise/
│
├── domains/
│   │
│   ├── security/                    # 🔐 Security Domain
│   │   ├── scanning/
│   │   │   ├── scanner-security/
│   │   │   │   ├── Containerfile
│   │   │   │   ├── k8s/
│   │   │   │   └── src/
│   │   │   └── scanner-infra/
│   │   ├── compliance/
│   │   │   ├── decree-engine/
│   │   │   └── policy-validator/
│   │   └── threat-intel/
│   │       ├── security-hub/
│   │       └── cve-feed/
│   │
│   ├── ai/                          # 🤖 AI/ML Domain
│   │   ├── analysis/
│   │   │   ├── orchestrator/
│   │   │   └── analyzer/
│   │   ├── prediction/
│   │   │   └── anomaly/
│   │   └── optimization/
│   │       └── cost/
│   │
│   ├── operations/                  # ⚙️ Operations Domain
│   │   ├── remediation/
│   │   │   ├── queue/
│   │   │   └── executor/
│   │   ├── automation/
│   │   │   ├── worker/
│   │   │   └── scheduler/
│   │   └── notification/
│   │       └── dispatcher/
│   │
│   ├── presentation/                # 🎯 Presentation Domain
│   │   ├── web/
│   │   │   ├── panopticon/
│   │   │   └── api-gateway/
│   │   ├── cli/
│   │   │   └── guardian-cli/
│   │   └── integration/
│   │       ├── mcp-server/
│   │       └── bot/
│   │
│   └── finops/                      # 💰 FinOps Domain
│       ├── billing/
│       │   └── cost-tracker/
│       └── forecast/
│           └── budget-predictor/
│
├── shared/                          # Shared Kernel
│   ├── libs/                        # Bibliotecas compartilhadas
│   ├── protos/                      # gRPC/Protobuf definitions
│   └── schemas/                     # JSON schemas
│
└── infrastructure/                  # Cross-cutting
    ├── kubernetes/
    ├── podman/
    └── terraform/
```

---

## Namespace por Domínio (K8s)

```yaml
# Namespaces
namespaces:
  - guardian-security      # Security Domain
  - guardian-ai           # AI/ML Domain
  - guardian-ops          # Operations Domain
  - guardian-presentation # Presentation Domain
  - guardian-finops       # FinOps Domain
  - guardian-shared       # Shared services (DB, Cache)
  - devsecops             # CI/CD tools
```

### Network Policies

```
┌─────────────────────────────────────────────────────────────────┐
│                     NETWORK ISOLATION                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  presentation ───▶ security    ✓ (API calls)                   │
│  presentation ───▶ ai          ✓ (Analysis requests)           │
│  presentation ───▶ finops      ✓ (Cost data)                   │
│                                                                  │
│  security ───▶ ai              ✓ (Threat analysis)             │
│  security ───▶ operations      ✓ (Trigger remediation)         │
│                                                                  │
│  ai ───▶ security              ✓ (Read scan data)              │
│  ai ───▶ shared                ✓ (DB access)                   │
│                                                                  │
│  operations ───▶ shared        ✓ (Queue, Cache)                │
│  operations ───▶ presentation  ✓ (Notifications)               │
│                                                                  │
│  * ───▶ devsecops              ✗ (Isolated)                    │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## Docker Registry por Domínio

```
registry.guardian.local/
├── security/
│   ├── scanner-security:v1.0.0
│   ├── scanner-infra:v1.0.0
│   └── decree-engine:v1.0.0
│
├── ai/
│   ├── orchestrator:v1.0.0
│   ├── anomaly:v1.0.0
│   └── cost:v1.0.0
│
├── operations/
│   ├── worker:v1.0.0
│   ├── scheduler:v1.0.0
│   └── dispatcher:v1.0.0
│
├── presentation/
│   ├── panopticon:v1.0.0
│   ├── api-gateway:v1.0.0
│   └── guardian-cli:v1.0.0
│
├── finops/
│   ├── cost-tracker:v1.0.0
│   └── budget-predictor:v1.0.0
│
└── shared/
    └── base:python-3.11
```

---

## Deploy Order por Domínio

```bash
# 1. Shared (dependências)
kubectl apply -f domains/shared/

# 2. Security (core business)
kubectl apply -f domains/security/

# 3. AI/ML (depende de security)
kubectl apply -f domains/ai/

# 4. Operations (depende de security + ai)
kubectl apply -f domains/operations/

# 5. FinOps (independente)
kubectl apply -f domains/finops/

# 6. Presentation (depende de todos)
kubectl apply -f domains/presentation/
```

---

## Comunicação Entre Domínios

| De → Para | Protocolo | Padrão |
|-----------|-----------|--------|
| Presentation → Security | REST/gRPC | Sync |
| Security → AI | gRPC | Async |
| Security → Operations | Message Queue | Async |
| AI → Operations | Message Queue | Async |
| Operations → Presentation | WebSocket | Push |

---

> **Benefícios**: Isolamento, deploy independente, ownership claro, escalabilidade por domínio
