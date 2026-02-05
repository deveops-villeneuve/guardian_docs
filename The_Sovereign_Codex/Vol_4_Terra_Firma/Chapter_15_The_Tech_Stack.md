---
codex: Guardian Agent Enterprise
volume: "Vol_4_Terra_Firma"
volume_title: "O Território Físico"
chapter: 15
chapter_title: "The Tech Stack"
original_source: "09_TECH_STACK.md"
migration_date: "2026-01-31"
semantic_tags:
  - guardian
  - sovereign
  - cloud-security
  - 4-terra-firma
---

# Chapter 15: The Tech Stack

> *From 📙 O Território Físico*

---

# 🛠️ Tech Stack

> **Tecnologias utilizadas no Guardian Agent Enterprise.**

---

## 📊 Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    Guardian Agent Enterprise                 │
├─────────────────────────────────────────────────────────────┤
│  Frontend     │  CLI (Go)  │  API (Python)  │  Bot (Go)    │
├───────────────┼────────────┼────────────────┼──────────────┤
│  Next.js 14   │  Cobra     │  FastAPI       │  Telegram    │
│  React 18     │  gRPC      │  Pydantic      │  Feature     │
│  TailwindCSS  │  Viper     │  Celery        │  Flags       │
├─────────────────────────────────────────────────────────────┤
│                        Core Engine                           │
│                  Python 3.11 + boto3 + ML                   │
├─────────────────────────────────────────────────────────────┤
│                       Data Layer                             │
│           MongoDB 7.0  │  Redis 7.2  │  PostgreSQL 16       │
├─────────────────────────────────────────────────────────────┤
│                      Infrastructure                          │
│         K3s  │  Podman  │  AWS  │  Terraform  │  Helm       │
└─────────────────────────────────────────────────────────────┘
```

---

## 🐍 Python Stack

| Componente | Versão | Uso |
|------------|--------|-----|
| **Python** | 3.11+ | Runtime principal |
| **Poetry** | 1.7+ | Gerenciador de dependências |
| **FastAPI** | 0.109+ | API Gateway |
| **Pydantic** | 2.5+ | Validação de dados |
| **boto3** | 1.34+ | AWS SDK |
| **Celery** | 5.3+ | Tasks assíncrono |
| **pytest** | 8.0+ | Testing framework |
| **ruff** | 0.1+ | Linter/Formatter |
| **grpcio** | 1.60+ | gRPC client/server |

### ML/AI

| Componente | Versão | Uso |
|------------|--------|-----|
| **scikit-learn** | 1.4+ | Anomaly detection |
| **pandas** | 2.1+ | Data processing |
| **numpy** | 1.26+ | Numerical ops |

---

## 🔵 Go Stack

| Componente | Versão | Uso |
|------------|--------|-----|
| **Go** | 1.21+ | Guardian CLI V2 |
| **C++** | 20 | Guardian Sentinel Agent |
| **liboqs** | 0.9+ | Post-Quantum Cryptography |
| **gnark** | v0.9+ | Zero-Knowledge Proofs |
| **Cobra** | 1.8+ | CLI framework |
| **Hyperledger** | 2.5+ | Fabric Chaincode (Go) |

---

## 🗄️ Data Layer

| Componente | Versão | Uso |
|------------|--------|-----|
| **MongoDB** | 7.0+ | Primary database (scans, findings) |
| **Redis** | 7.2+ | Cache, sessions, rate limiting |
| **PostgreSQL** | 16+ | Structured data (optional) |

---

## 🎨 Frontend Stack

| Componente | Versão | Uso |
|------------|--------|-----|
| **Next.js** | 14+ | React framework |
| **React** | 18+ | UI library |
| **TypeScript** | 5.3+ | Type safety |
| **TailwindCSS** | 3.4+ | Styling |
| **shadcn/ui** | latest | Component library |

---

## 🏗️ Infrastructure

| Componente | Versão | Uso |
|------------|--------|-----|
| **K3s** | 1.28+ | Kubernetes (production) |
| **Podman** | 4.8+ | Container runtime |
| **Helm** | 3.13+ | K8s package manager |
| **Terraform** | 1.6+ | IaC for AWS |

---

## ☁️ Cloud Services (AWS)

| Serviço | Uso |
|---------|-----|
| **EC2** | Compute instances |
| **S3** | Artifact storage |
| **RDS** | Managed PostgreSQL |
| **DocumentDB** | Managed MongoDB |
| **ElastiCache** | Managed Redis |
| **EKS** | Managed Kubernetes (optional) |
| **Lambda** | Serverless functions |
| **Bedrock** | AI/ML models |
| **SageMaker** | ML infrastructure |

---

## 🔧 Dev Tools

| Ferramenta | Uso |
|------------|-----|
| **VS Code / Cursor** | IDE |
| **Git** | Version control |
| **pre-commit** | Git hooks |
| **SonarQube** | Code quality |
| **Jenkins** | CI/CD |
| **GitHub Actions** | CI/CD (secondary) |

---

## 📦 Package Managers

| Linguagem | Manager | Lock File |
|-----------|---------|-----------|
| Python | Poetry | `poetry.lock` |
| Go | Go Modules | `go.sum` |
| Node.js | pnpm | `pnpm-lock.yaml` |

---

## 🔐 Security Tools

| Ferramenta | Uso |
|------------|-----|
| **Trivy** | Container scanning |
| **OWASP ZAP** | API security testing |
| **bandit** | Python security linter |
| **gosec** | Go security linter |

---

## 📊 Justificativas

### Por que Python + Go?

- **Python**: Ecossistema AWS (boto3), ML libraries, rapid development
- **Go**: Performance para CLI, baixo footprint, single binary distribution

### Por que MongoDB?

- Schema flexibility para findings variados
- Boa performance para write-heavy workloads
- Aggregation pipeline para relatórios

### Por que K3s?

- Lightweight Kubernetes
- Ideal para edge/lab deployments
- Compatível com Helm charts padrão

---

*Atualizado em 2026-01-02*
