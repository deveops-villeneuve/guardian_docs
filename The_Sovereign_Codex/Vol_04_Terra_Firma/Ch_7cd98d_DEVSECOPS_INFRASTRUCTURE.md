---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_7cd98d_DEVSECOPS_INFRASTRUCTURE"
original_path: "Project_Documentations/05_infrastructure/DEVSECOPS_INFRASTRUCTURE.md"
migration_date: "2026-01-31"
---

# Devsecops Infrastructure

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/DEVSECOPS_INFRASTRUCTURE.md`*

---

# 🏭 DevSecOps Infrastructure Architecture

> **CI/CD Pipeline completo com Jenkins, SonarQube e Nexus**
>
> Data: 2026-01-03 | Ambiente: Podman/K8s

---

## 📊 Visão Geral

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                        GUARDIAN AGENT DEVSECOPS STACK                        │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌─────────────┐    ┌─────────────────────────────────────────────────┐     │
│  │   GitHub    │───▶│              JENKINS MASTER                     │     │
│  │  Webhooks   │    │            (Orchestration)                      │     │
│  └─────────────┘    │  Port: 8080 | Agent Port: 50000                 │     │
│                     └──────────────────┬──────────────────────────────┘     │
│                                        │                                     │
│           ┌────────────────────────────┼────────────────────────────┐       │
│           │                            │                            │       │
│           ▼                            ▼                            ▼       │
│  ┌─────────────────┐    ┌─────────────────────┐    ┌─────────────────┐     │
│  │   SLAVE 1 (CI)  │    │   SLAVE 2 (QA)      │    │  SLAVE 3        │     │
│  │                 │    │                     │    │  (DevSecOps)    │     │
│  │  • Build        │    │  • Unit Tests       │    │  • SAST/DAST    │     │
│  │  • Lint         │    │  • Integration      │    │  • Vulnerability│     │
│  │  • Compile      │    │  • E2E Tests        │    │  • Compliance   │     │
│  │  • Docker Build │    │  • Coverage         │    │  • Signing      │     │
│  └────────┬────────┘    └──────────┬──────────┘    └────────┬────────┘     │
│           │                        │                        │               │
│           └────────────────────────┼────────────────────────┘               │
│                                    │                                         │
│                                    ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                        QUALITY GATES                                 │    │
│  │  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐  │    │
│  │  │   SONARQUBE      │  │     NEXUS        │  │    REGISTRY      │  │    │
│  │  │   (Community)    │  │   (Artifacts)    │  │   (Containers)   │  │    │
│  │  │   Port: 9000     │  │   Port: 8081     │  │   Port: 5000     │  │    │
│  │  │                  │  │                  │  │                  │  │    │
│  │  │  • Code Quality  │  │  • Python PyPI   │  │  • Docker Images │  │    │
│  │  │  • Coverage      │  │  • NPM Registry  │  │  • Helm Charts   │  │    │
│  │  │  • Security      │  │  • Go Modules    │  │  • OCI Artifacts │  │    │
│  │  │  • Tech Debt     │  │  • Raw Artifacts │  │                  │  │    │
│  │  └──────────────────┘  └──────────────────┘  └──────────────────┘  │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                       DATA LAYER                                     │    │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────────────┐    │    │
│  │  │ MongoDB  │  │  Redis   │  │ Postgres │  │    Volumes       │    │    │
│  │  │  :27017  │  │  :6379   │  │  :5432   │  │  (Persistent)    │    │    │
│  │  └──────────┘  └──────────┘  └──────────┘  └──────────────────┘    │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 🔧 Componentes do Stack

### 1. Jenkins Master

| Propriedade | Valor |
|-------------|-------|
| **Container** | `jenkins/jenkins:lts` |
| **Port Web** | 8080 |
| **Port Agent** | 50000 |
| **Volume** | `jenkins_home:/var/jenkins_home` |
| **Memória** | 2Gi |

### 2. Jenkins Slaves

| Slave | Responsabilidade | Ferramentas |
|-------|------------------|-------------|
| **Slave 1 (CI)** | Build & Compile | Python 3.11, Go 1.21, Node 20, Docker |
| **Slave 2 (QA)** | Testing | pytest, coverage, playwright |
| **Slave 3 (DevSecOps)** | Security | bandit, safety, trivy, semgrep |

### 3. SonarQube Community

| Propriedade | Valor |
|-------------|-------|
| **Container** | `sonarqube:community` |
| **Port** | 9000 |
| **Database** | PostgreSQL |
| **Volume** | `sonar_data`, `sonar_extensions` |
| **Memória** | 2Gi |

### 4. Nexus Repository

| Propriedade | Valor |
|-------------|-------|
| **Container** | `sonatype/nexus3` |
| **Port** | 8081 |
| **Volume** | `nexus_data:/nexus-data` |
| **Memória** | 2Gi |
| **Repositories** | pypi-hosted, npm-hosted, docker-hosted |

---

## 📁 Estrutura de Diretórios

```
infrastructure/
├── podman/
│   └── containers/
│       ├── Jenkins/
│       │   ├── Master/           ✅ Existe
│       │   ├── Slave_1/          ✅ Existe
│       │   ├── Slave_2/          ✅ Existe
│       │   └── Slave_3/          ✅ Existe
│       ├── DevSecOps/            🆕 CRIAR
│       │   ├── SonarQube/
│       │   │   ├── Containerfile
│       │   │   ├── docker-compose.yml
│       │   │   └── sonar.properties
│       │   ├── Nexus/
│       │   │   ├── Containerfile
│       │   │   ├── docker-compose.yml
│       │   │   └── nexus.properties
│       │   └── Registry/
│       │       ├── Containerfile
│       │       └── config.yml
│       └── Data_Bases/           ✅ Existe
│           └── postgres/         🆕 ADICIONAR (para SonarQube)
│
├── kubernetes/
│   └── manifests/
│       ├── devsecops/            🆕 CRIAR
│       │   ├── jenkins-master.yaml
│       │   ├── jenkins-slaves.yaml
│       │   ├── sonarqube.yaml
│       │   ├── nexus.yaml
│       │   └── registry.yaml
│       └── ...
│
└── jenkins/                      ✅ Existe
    ├── Jenkinsfile.*            ✅ 11 pipelines
    └── Templates/               ✅ Templates
```

---

## 🚀 Pipeline Flow

```mermaid
graph LR
    subgraph "Stage 1: CI (Slave 1)"
        A[Git Checkout] --> B[Install Deps]
        B --> C[Lint & Format]
        C --> D[Build]
        D --> E[Docker Build]
    end

    subgraph "Stage 2: QA (Slave 2)"
        E --> F[Unit Tests]
        F --> G[Integration Tests]
        G --> H[E2E Tests]
        H --> I[Coverage Report]
    end

    subgraph "Stage 3: Security (Slave 3)"
        I --> J[SAST - Bandit]
        J --> K[Dependency Scan]
        K --> L[Container Scan]
        L --> M[Compliance Check]
    end

    subgraph "Stage 4: Quality Gate"
        M --> N{SonarQube}
        N -->|Pass| O[Tag & Sign]
        N -->|Fail| P[Notify & Block]
    end

    subgraph "Stage 5: Publish"
        O --> Q[Push to Nexus]
        Q --> R[Push to Registry]
        R --> S[Deploy Staging]
    end
```

---

## 📋 Checklist de Implementação

### Fase 1: Preparação (30 min)

- [ ] Criar estrutura `infrastructure/podman/containers/DevSecOps/`
- [ ] Criar `docker-compose.devsecops.yml` unificado
- [ ] Configurar PostgreSQL para SonarQube

### Fase 2: SonarQube (1h)

- [ ] Criar Containerfile para SonarQube
- [ ] Configurar plugins: Python, Go, JavaScript, Docker
- [ ] Criar Quality Gate "Guardian Agent"
- [ ] Configurar Quality Profiles

### Fase 3: Nexus (1h)

- [ ] Criar Containerfile para Nexus
- [ ] Configurar repositórios:
  - [ ] pypi-internal (grupo)
  - [ ] npm-internal (grupo)
  - [ ] docker-internal (hosted)
  - [ ] raw-releases (hosted)
- [ ] Configurar cleanup policies

### Fase 4: Integração Jenkins (1h)

- [ ] Instalar plugin SonarQube Scanner
- [ ] Instalar plugin Nexus Platform
- [ ] Configurar credenciais
- [ ] Atualizar Jenkinsfiles com stages

### Fase 5: K8s Manifests (1h)

- [ ] Criar namespace `devsecops`
- [ ] Criar deployments + services
- [ ] Configurar PVCs
- [ ] Criar Ingress/Routes

---

## 🔐 Variáveis de Ambiente

```bash
# SonarQube
SONAR_HOST_URL=http://sonarqube:9000
SONAR_TOKEN=squ_xxxxx
SONAR_PROJECT_KEY=guardian-agent-enterprise

# Nexus
NEXUS_URL=http://nexus:8081
NEXUS_USERNAME=admin
NEXUS_PASSWORD=<generated>

# Registry
REGISTRY_URL=registry:5000
REGISTRY_USERNAME=admin
REGISTRY_PASSWORD=<generated>

# Jenkins
JENKINS_URL=http://jenkins:8080
JENKINS_ADMIN_PASSWORD=<generated>
```

---

## 📊 Recursos Requeridos

| Componente | CPU | Memória | Storage |
|------------|-----|---------|---------|
| Jenkins Master | 2 cores | 2Gi | 20Gi |
| Slave 1 (CI) | 2 cores | 4Gi | 50Gi |
| Slave 2 (QA) | 2 cores | 4Gi | 30Gi |
| Slave 3 (DevSecOps) | 2 cores | 4Gi | 30Gi |
| SonarQube | 2 cores | 2Gi | 20Gi |
| PostgreSQL | 1 core | 1Gi | 10Gi |
| Nexus | 2 cores | 2Gi | 100Gi |
| Registry | 1 core | 512Mi | 50Gi |
| **TOTAL** | **14 cores** | **19.5Gi** | **310Gi** |

---

## 🌐 Network Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    devops-network (bridge)                   │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Jenkins Master ◄──────► Slave 1, 2, 3                      │
│       │                                                      │
│       ├─────────────────► SonarQube ◄──── PostgreSQL        │
│       │                                                      │
│       ├─────────────────► Nexus                             │
│       │                                                      │
│       └─────────────────► Registry                          │
│                                                              │
│  External Access:                                            │
│  ├── :8080  → Jenkins UI                                    │
│  ├── :9000  → SonarQube UI                                  │
│  ├── :8081  → Nexus UI                                      │
│  └── :5000  → Registry API                                  │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## ⚡ Quick Start

```bash
# 1. Iniciar stack completo
cd infrastructure/podman/containers/DevSecOps
podman-compose -f docker-compose.devsecops.yml up -d

# 2. Verificar status
podman ps --filter network=devops-network

# 3. Acessar UIs
# Jenkins:   http://localhost:8080
# SonarQube: http://localhost:9000 (admin/admin)
# Nexus:     http://localhost:8081 (admin/<generated>)
```

---

> **Próximo Passo**: Criar os arquivos de configuração para cada componente.
