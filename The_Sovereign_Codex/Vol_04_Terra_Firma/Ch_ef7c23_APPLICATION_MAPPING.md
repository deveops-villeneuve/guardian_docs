---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_ef7c23_APPLICATION_MAPPING"
original_path: "Project_Documentations/05_infrastructure/APPLICATION_MAPPING.md"
migration_date: "2026-01-31"
---

# Application Mapping

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/APPLICATION_MAPPING.md`*

---

# 🗺️ Application Mapping - Guardian Agent Enterprise

> **Mapeamento Completo de Todas as Aplicações do Projeto**
>
> Atualizado: 2026-01-03

---

## 📊 Visão Geral

| Categoria | Aplicações | Status |
|-----------|------------|--------|
| **Core Services** | 8 | ✅ |
| **AI Services** | 5 | ✅ |
| **DevSecOps** | 6 | ✅ |
| **GitOps** | 2 | ✅ |
| **Data Layer** | 3 | ✅ |
| **Frontend** | 2 | ✅ |
| **Observability** | 5 | ✅ |
| **TOTAL** | **31** | |

---

## 🖥️ Cluster Specification

### Recommended Configuration (5 Nodes)

| Node | Role | CPU | RAM | Storage | Services |
|------|------|-----|-----|---------|----------|
| **Node 1** | Master | 4 cores | 8Gi | 50Gi | K8s Control Plane |
| **Node 2** | Worker | 8 cores | 16Gi | 150Gi | Jenkins + DevSecOps |
| **Node 3** | Worker | 8 cores | 16Gi | 150Gi | Core Services + AI |
| **Node 4** | Worker | 6 cores | 16Gi | 200Gi | Data Layer |
| **Node 5** | Worker | 6 cores | 12Gi | 100Gi | Observability + GitOps |
| **TOTAL** | - | **32 cores** | **68Gi** | **650Gi** | |

### Minimum per Node (K3s)

| Resource | Minimum | Recommended |
|----------|---------|-------------|
| CPU | 4 cores | 8 cores |
| RAM | 8Gi | 16Gi |
| Disk | 100Gi | 200Gi SSD |
| OS | Ubuntu 22.04 | Ubuntu 22.04 |

---

## 🏗️ Arquitetura de Aplicações

```
┌────────────────────────────────────────────────────────────────────────────┐
│                    GUARDIAN AGENT ENTERPRISE ECOSYSTEM                      │
├────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                         PRESENTATION LAYER                           │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐              │   │
│  │  │  Panopticon  │  │  CLI (Go)    │  │  MCP Server  │              │   │
│  │  │  (Next.js)   │  │  guardian-cli│  │  AI Tools    │              │   │
│  │  │  :3000       │  │  Binary      │  │  :8090       │              │   │
│  │  └──────────────┘  └──────────────┘  └──────────────┘              │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                          API GATEWAY                                 │   │
│  │                    FastAPI :8080 (api-gateway)                      │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                       BUSINESS LOGIC LAYER                           │   │
│  │  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐       │   │
│  │  │ Scanner │ │Analyzer │ │Remediate│ │AI Agent │ │Orchestr │       │   │
│  │  │  17 L4  │ │ Threat  │ │  Queue  │ │ Matrix  │ │  Celery │       │   │
│  │  └─────────┘ └─────────┘ └─────────┘ └─────────┘ └─────────┘       │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                          DATA LAYER                                  │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐              │   │
│  │  │   MongoDB    │  │    Redis     │  │  PostgreSQL  │              │   │
│  │  │   :27017     │  │    :6379     │  │   :5432      │              │   │
│  │  └──────────────┘  └──────────────┘  └──────────────┘              │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
├────────────────────────────────────────────────────────────────────────────┤
│                           DEVSECOPS LAYER                                   │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │
│  │   Jenkins    │  │  SonarQube   │  │    Nexus     │  │   Registry   │   │
│  │   :8080      │  │    :9000     │  │    :8081     │  │    :5000     │   │
│  │  Master+3    │  │  Community   │  │  Artifacts   │  │   Images     │   │
│  └──────────────┘  └──────────────┘  └──────────────┘  └──────────────┘   │
│                                                                             │
├────────────────────────────────────────────────────────────────────────────┤
│                         OBSERVABILITY LAYER                                 │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │
│  │  Prometheus  │  │   Grafana    │  │    Jaeger    │  │    Flower    │   │
│  │   :9090      │  │    :3001     │  │   :16686     │  │    :5555     │   │
│  └──────────────┘  └──────────────┘  └──────────────┘  └──────────────┘   │
│                                                                             │
└────────────────────────────────────────────────────────────────────────────┘
```

---

## 📋 Catálogo de Aplicações

### 1. Core Services

| Serviço | Porta | Tecnologia | Container | Descrição |
|---------|-------|------------|-----------|-----------|
| **api-gateway** | 8080 | FastAPI/Python | Containerfile.api | REST API principal |
| **celery-worker** | - | Celery/Python | Containerfile.celery | Background jobs |
| **celery-beat** | - | Celery/Python | Containerfile.celery | Scheduler |
| **mcp-server** | 8090 | Python | Containerfile.mcp | Model Context Protocol |
| **matrix** | 8091 | gRPC/Python | Containerfile.core | AI orchestration |
| **scanner-security** | - | Python | Containerfile.scanner-security | AWS security scans |
| **scanner-infra** | - | Python | Containerfile.scanner-infrastructure | Infra scans |
| **guardian-cli** | - | Go | Binary | CLI interface |

### 2. AI Services

| Serviço | Porta | Tecnologia | Container | Descrição |
|---------|-------|------------|-----------|-----------|
| **ai-orchestrator** | - | Python | Containerfile.ai-orchestrator | AI coordination |
| **ai-anomaly** | - | Python | Containerfile.ai-anomaly | Anomaly detection |
| **ai-compliance** | - | Python | Containerfile.ai-compliance | Compliance AI |
| **ai-cost** | - | Python | Containerfile.ai-cost | Cost optimization |
| **finance** | - | Python | Containerfile.finance | Financial analysis |

### 3. DevSecOps Stack

| Serviço | Porta | Tecnologia | Container | Descrição |
|---------|-------|------------|-----------|-----------|
| **jenkins-master** | 8080 | Jenkins | jenkins/jenkins:lts | CI/CD orchestration |
| **jenkins-slave-ci** | 50000 | Jenkins | inbound-agent | Build slave |
| **jenkins-slave-qa** | 50000 | Jenkins | inbound-agent | Test slave |
| **jenkins-slave-devsecops** | 50000 | Jenkins | inbound-agent | Security slave |
| **sonarqube** | 9000 | Java | sonarqube:community | Code quality |
| **nexus** | 8081 | Java | nexus3 | Artifact repository |

### 4. Data Layer

| Serviço | Porta | Tecnologia | Container | Descrição |
|---------|-------|------------|-----------|-----------|
| **mongodb** | 27017 | MongoDB | mongo:7 | Primary database |
| **redis** | 6379 | Redis | redis:7-alpine | Cache & broker |
| **postgresql** | 5432 | PostgreSQL | postgres:15-alpine | SonarQube DB |

### 5. Frontend

| Serviço | Porta | Tecnologia | Repositório | Descrição |
|---------|-------|------------|-------------|-----------|
| **guardian-panopticon** | 3000 | Next.js 14 | guardian-panopticon/ | Dashboard principal |
| **bot** | - | Python | Containerfile.bot | Chat interface |

### 6. Observability

| Serviço | Porta | Tecnologia | Container | Descrição |
|---------|-------|------------|-----------|-----------|
| **prometheus** | 9090 | Prometheus | prom/prometheus | Metrics collection |
| **grafana** | 3001 | Grafana | grafana/grafana | Dashboards & visualization |
| **jaeger** | 16686 | Jaeger | jaegertracing | Distributed tracing |
| **flower** | 5555 | Flower | Containerfile.flower | Celery monitoring |
| **devlake** | 4000 | DevLake | devlake/devlake | DORA metrics & engineering |

### 7. GitOps

| Serviço | Porta | Tecnologia | Container | Descrição |
|---------|-------|------------|-----------|-----------|
| **argocd** | 8443 | ArgoCD | argoproj/argocd | GitOps deployment |
| **argocd-repo-server** | - | ArgoCD | argoproj/argocd | Git repository sync |

---

## 📁 Localização dos Arquivos

```
infrastructure/
├── podman/
│   ├── containers/
│   │   ├── Jenkins/           # Master + 3 Slaves
│   │   ├── DevSecOps/         # SonarQube, Nexus, Registry
│   │   ├── Data_Bases/        # MongoDB, Redis, Postgres
│   │   ├── Observability/     # Prometheus, Grafana, Jaeger
│   │   ├── AI_Interfaces/     # AI services
│   │   ├── GA_Light/          # Minimal stack
│   │   └── Full/              # Full deployment
│   └── Containerfile.*        # Individual containers
│
├── kubernetes/
│   └── manifests/
│       ├── devsecops/         # DevSecOps K8s
│       ├── deployments/       # App deployments
│       ├── services/          # K8s services
│       └── ingress/           # Ingress routes
│
└── docker/
    └── compose/               # Docker Compose files
```

---

## 🌐 Network Map

| Network | Subnet | Serviços |
|---------|--------|----------|
| **guardian-network** | 172.27.0.0/16 | Core services |
| **devops-network** | 172.28.0.0/16 | DevSecOps stack |
| **data-network** | 172.29.0.0/16 | Databases |

### Mapa de IPs (DevSecOps)

| IP | Serviço |
|----|---------|
| 172.28.0.10 | jenkins-master |
| 172.28.0.11 | jenkins-slave-ci |
| 172.28.0.12 | jenkins-slave-qa |
| 172.28.0.13 | jenkins-slave-devsecops |
| 172.28.0.20 | sonarqube-db |
| 172.28.0.21 | sonarqube |
| 172.28.0.30 | nexus |
| 172.28.0.40 | registry |

---

## 🚀 Deploy Commands

### Podman (Full Stack)

```bash
# DevSecOps
cd infrastructure/podman/containers/DevSecOps
podman-compose -f docker-compose.devsecops.yml up -d

# Core Services
cd infrastructure/podman/containers/Full
podman-compose up -d
```

### Kubernetes

```bash
# Create namespace and deploy
kubectl apply -f infrastructure/kubernetes/manifests/devsecops/

# Verify
kubectl get pods -n devsecops
kubectl get svc -n devsecops
```

---

## 📊 Resource Requirements

| Stack | CPU | Memory | Storage |
|-------|-----|--------|---------|
| **Core Services** | 8 cores | 8Gi | 50Gi |
| **DevSecOps** | 14 cores | 19.5Gi | 310Gi |
| **GitOps** | 2 cores | 4Gi | 20Gi |
| **Data Layer** | 4 cores | 4Gi | 100Gi |
| **Observability** | 6 cores | 6Gi | 60Gi |
| **TOTAL** | **34 cores** | **41.5Gi** | **540Gi** |

---

## 🔗 Links Relacionados

- [[DEVSECOPS_INFRASTRUCTURE]] - Arquitetura DevSecOps
- [[INFRASTRUCTURE_INVENTORY]] - Inventário de infraestrutura
- [[Quality-Assurance]] - QA e testes
- [[API-Reference]] - Documentação API

---

> *Mapeamento consolidado de todas as aplicações do Guardian Agent Enterprise*
