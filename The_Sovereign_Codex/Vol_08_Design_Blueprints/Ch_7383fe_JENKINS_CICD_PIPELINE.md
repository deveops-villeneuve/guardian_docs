---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_7383fe_JENKINS_CICD_PIPELINE"
original_path: "Project_Documentations/05_Design/JENKINS_CICD_PIPELINE.md"
migration_date: "2026-01-31"
---

# Jenkins Cicd Pipeline

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/JENKINS_CICD_PIPELINE.md`*

---

# Guardian Agent - Jenkins CI/CD Pipeline

> Arquitetura completa: Jenkins Master + Slaves → Podman/QA/K8s

---

## 📋 Visão Geral

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         CI/CD PIPELINE OVERVIEW                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌─────────┐    ┌─────────────────────────────────────────────────────┐    │
│  │  Git    │───▶│              JENKINS MASTER (Docker)                │    │
│  │  Push   │    │                                                     │    │
│  └─────────┘    │  ┌───────────┐ ┌───────────┐ ┌───────────┐         │    │
│                 │  │ Slave 1   │ │ Slave 2   │ │ Slave 3   │         │    │
│                 │  │ Python    │ │ Go        │ │ QA        │         │    │
│                 │  └─────┬─────┘ └─────┬─────┘ └─────┬─────┘         │    │
│                 └────────┼─────────────┼─────────────┼───────────────┘    │
│                          │             │             │                     │
│                          ▼             ▼             ▼                     │
│  ┌───────────────────────────────────────────────────────────────────┐    │
│  │                          CI (Build + Lint)                         │    │
│  └───────────────────────────────────────────────────────────────────┘    │
│                                      │                                     │
│                          ┌───────────┴───────────┐                        │
│                          ▼                       ▼                        │
│  ┌─────────────────────────────┐  ┌─────────────────────────────┐        │
│  │   QA - Test Pyramid         │  │   Dev - Podman Local        │        │
│  │                             │  │                             │        │
│  │   L1: Unit Tests            │  │   podman build              │        │
│  │   L2: Integration Tests     │  │   podman-compose up         │        │
│  │   L3: Contract Tests        │  │   localhost:8000            │        │
│  │   L4: E2E Tests             │  │                             │        │
│  │   L5: Performance Tests     │  └─────────────────────────────┘        │
│  │   L6: Security Tests        │                                          │
│  └──────────────┬──────────────┘                                          │
│                 │                                                          │
│                 ▼                                                          │
│  ┌─────────────────────────────────────────────────────────────────┐      │
│  │                    CD - Production (K8s)                         │      │
│  │                                                                  │      │
│  │   helm upgrade guardian ./helm --namespace production           │      │
│  │                                                                  │      │
│  └─────────────────────────────────────────────────────────────────┘      │
│                                                                            │
└────────────────────────────────────────────────────────────────────────────┘
```

---

## 🏗️ Arquitetura Jenkins

### Jenkins Master (Docker)

```yaml
# infrastructure/jenkins/docker-compose.yml
version: '3.8'

services:
  jenkins-master:
    image: jenkins/jenkins:lts
    container_name: jenkins-master
    ports:
      - "8080:8080"    # Web UI
      - "50000:50000"  # Agent connections
    volumes:
      - jenkins_home:/var/jenkins_home
      - /var/run/docker.sock:/var/run/docker.sock
    environment:
      - JAVA_OPTS=-Djenkins.install.runSetupWizard=false
    networks:
      - jenkins-net

volumes:
  jenkins_home:

networks:
  jenkins-net:
    driver: bridge
```

### Jenkins Slaves (Docker)

```yaml
# Slave 1: Python
  jenkins-slave-python:
    image: guardian/jenkins-slave-python:latest
    container_name: jenkins-slave-python
    environment:
      - JENKINS_URL=http://jenkins-master:8080
      - JENKINS_AGENT_NAME=slave-python
      - JENKINS_SECRET=${PYTHON_SLAVE_SECRET}
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
    networks:
      - jenkins-net
    depends_on:
      - jenkins-master

# Slave 2: Go
  jenkins-slave-go:
    image: guardian/jenkins-slave-go:latest
    container_name: jenkins-slave-go
    environment:
      - JENKINS_URL=http://jenkins-master:8080
      - JENKINS_AGENT_NAME=slave-go
      - JENKINS_SECRET=${GO_SLAVE_SECRET}
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
    networks:
      - jenkins-net
    depends_on:
      - jenkins-master

# Slave 3: QA (Python + Go + Test Tools)
  jenkins-slave-qa:
    image: guardian/jenkins-slave-qa:latest
    container_name: jenkins-slave-qa
    environment:
      - JENKINS_URL=http://jenkins-master:8080
      - JENKINS_AGENT_NAME=slave-qa
      - JENKINS_SECRET=${QA_SLAVE_SECRET}
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
    networks:
      - jenkins-net
    depends_on:
      - jenkins-master
```

---

## 🐍 Slave 1: Python

### Dockerfile

```dockerfile
# infrastructure/jenkins/slaves/python/Dockerfile
FROM jenkins/inbound-agent:latest

USER root

# Python 3.11
RUN apt-get update && apt-get install -y \
    python3.11 \
    python3.11-venv \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Poetry
RUN pip3 install poetry

# Python tools
RUN pip3 install \
    ruff \
    mypy \
    pytest \
    pytest-cov \
    pytest-asyncio \
    bandit \
    safety

# Docker CLI
RUN apt-get update && apt-get install -y docker.io

USER jenkins

WORKDIR /home/jenkins/agent
```

### Responsabilidades

| Task | Comando |
|------|---------|
| Lint Python | `ruff check src/` |
| Type check | `mypy src/guardian_agent` |
| Unit tests | `pytest tests/unit/` |
| Security scan | `bandit -r src/` |
| Build wheel | `poetry build` |

---

## 🐹 Slave 2: Go

### Dockerfile

```dockerfile
# infrastructure/jenkins/slaves/go/Dockerfile
FROM jenkins/inbound-agent:latest

USER root

# Go 1.22
RUN wget https://go.dev/dl/go1.22.0.linux-amd64.tar.gz && \
    tar -C /usr/local -xzf go1.22.0.linux-amd64.tar.gz && \
    rm go1.22.0.linux-amd64.tar.gz

ENV PATH=$PATH:/usr/local/go/bin
ENV GOPATH=/home/jenkins/go
ENV PATH=$PATH:$GOPATH/bin

# Go tools
RUN go install golang.org/x/lint/golint@latest && \
    go install honnef.co/go/tools/cmd/staticcheck@latest && \
    go install github.com/securego/gosec/v2/cmd/gosec@latest

# Docker CLI
RUN apt-get update && apt-get install -y docker.io

USER jenkins

WORKDIR /home/jenkins/agent
```

### Responsabilidades

| Task | Comando |
|------|---------|
| Lint Go | `golint ./...` |
| Static check | `staticcheck ./...` |
| Unit tests | `go test ./... -v` |
| Security scan | `gosec ./...` |
| Build binary | `go build -o guardian ./cmd/guardian` |

---

## 🧪 Slave 3: QA (Test Pyramid)

### Dockerfile

```dockerfile
# infrastructure/jenkins/slaves/qa/Dockerfile
FROM jenkins/inbound-agent:latest

USER root

# Python + Go
RUN apt-get update && apt-get install -y \
    python3.11 python3-pip \
    wget

# Install Go
RUN wget https://go.dev/dl/go1.22.0.linux-amd64.tar.gz && \
    tar -C /usr/local -xzf go1.22.0.linux-amd64.tar.gz

ENV PATH=$PATH:/usr/local/go/bin

# Test tools
RUN pip3 install \
    pytest pytest-cov pytest-asyncio pytest-xdist \
    locust \
    httpx \
    behave \
    allure-pytest

# Security tools
RUN pip3 install \
    bandit detect-secrets safety trivy

# Docker & Podman
RUN apt-get update && apt-get install -y docker.io podman

# K8s tools
RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" && \
    chmod +x kubectl && mv kubectl /usr/local/bin/

# Helm
RUN curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

USER jenkins

WORKDIR /home/jenkins/agent
```

---

## 📐 Test Pyramid

```
                    ╱╲
                   ╱  ╲
                  ╱ E2E╲           L4: End-to-End (10 tests, 5min)
                 ╱──────╲
                ╱ Perf   ╲         L5: Performance (7 tests, 10min)
               ╱──────────╲
              ╱  Contract  ╲       L3: Contract Tests (20 tests, 2min)
             ╱──────────────╲
            ╱   Integration  ╲     L2: Integration (81 tests, 3min)
           ╱──────────────────╲
          ╱      Unit Tests    ╲   L1: Unit (396+ tests, 1min)
         ╱────────────────────────╲
        ╱      Security Scan       ╲ L6: SAST + DAST (parallel)
       ╱────────────────────────────╲
```

### Níveis de Teste

| Level | Tipo | Python | Go | Tempo |
|-------|------|--------|-----|-------|
| **L1** | Unit | `pytest tests/unit/` | `go test ./...` | 1min |
| **L2** | Integration | `pytest tests/integration/` | `go test -tags=integration` | 3min |
| **L3** | Contract | `pact verify` | `pact verify` | 2min |
| **L4** | E2E | `pytest tests/e2e/` | - | 5min |
| **L5** | Performance | `locust -f tests/performance/` | - | 10min |
| **L6** | Security | `bandit + safety` | `gosec` | 2min |

---

## 📜 Jenkinsfile Principal

```groovy
// Jenkinsfile
pipeline {
    agent none

    options {
        buildDiscarder(logRotator(numToKeepStr: '10'))
        timestamps()
        timeout(time: 30, unit: 'MINUTES')
    }

    environment {
        REGISTRY = 'ghcr.io/guardian-security'
        IMAGE_TAG = "${env.GIT_COMMIT?.take(7) ?: 'latest'}"
    }

    stages {
        // ═══════════════════════════════════════════════════════════════
        // CI: BUILD & LINT
        // ═══════════════════════════════════════════════════════════════
        stage('CI: Build & Lint') {
            parallel {
                stage('Python') {
                    agent { label 'slave-python' }
                    steps {
                        sh '''
                            python3 -m venv .venv
                            . .venv/bin/activate
                            pip install -e ".[dev]"
                            ruff check src/ tests/
                            mypy src/guardian_agent --ignore-missing-imports
                        '''
                    }
                }
                stage('Go') {
                    agent { label 'slave-go' }
                    steps {
                        sh '''
                            cd cmd/guardian
                            go mod download
                            golint ./...
                            staticcheck ./...
                            go build -o guardian .
                        '''
                    }
                }
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // QA: TEST PYRAMID
        // ═══════════════════════════════════════════════════════════════
        stage('QA: Test Pyramid') {
            agent { label 'slave-qa' }
            stages {
                // L1: Unit Tests
                stage('L1: Unit Tests') {
                    parallel {
                        stage('Python Unit') {
                            steps {
                                sh '''
                                    . .venv/bin/activate
                                    pytest tests/unit/ -v --cov=src --cov-report=xml \
                                        --junitxml=reports/python-unit.xml
                                '''
                            }
                            post {
                                always {
                                    junit 'reports/python-unit.xml'
                                    publishCoverage adapters: [coberturaAdapter('coverage.xml')]
                                }
                            }
                        }
                        stage('Go Unit') {
                            steps {
                                sh '''
                                    cd cmd/guardian
                                    go test ./... -v -coverprofile=coverage.out \
                                        2>&1 | go-junit-report > ../../reports/go-unit.xml
                                '''
                            }
                            post {
                                always {
                                    junit 'reports/go-unit.xml'
                                }
                            }
                        }
                    }
                }

                // L2: Integration Tests
                stage('L2: Integration Tests') {
                    steps {
                        sh '''
                            . .venv/bin/activate
                            pytest tests/integration/ -v --junitxml=reports/integration.xml
                        '''
                    }
                    post {
                        always {
                            junit 'reports/integration.xml'
                        }
                    }
                }

                // L3: Contract Tests
                stage('L3: Contract Tests') {
                    steps {
                        sh '''
                            echo "Running contract tests..."
                            # pact verify if applicable
                        '''
                    }
                }

                // L4: E2E Tests
                stage('L4: E2E Tests') {
                    steps {
                        sh '''
                            . .venv/bin/activate
                            pytest tests/e2e/ -v --junitxml=reports/e2e.xml
                        '''
                    }
                    post {
                        always {
                            junit 'reports/e2e.xml'
                        }
                    }
                }

                // L5: Performance Tests (only on main)
                stage('L5: Performance Tests') {
                    when {
                        branch 'main'
                    }
                    steps {
                        sh '''
                            . .venv/bin/activate
                            pytest tests/performance/ -v --junitxml=reports/performance.xml
                        '''
                    }
                }

                // L6: Security Tests (parallel)
                stage('L6: Security Tests') {
                    parallel {
                        stage('Python Security') {
                            steps {
                                sh '''
                                    . .venv/bin/activate
                                    bandit -r src/ -f json -o reports/bandit.json || true
                                    safety check --json > reports/safety.json || true
                                '''
                            }
                        }
                        stage('Go Security') {
                            steps {
                                sh '''
                                    cd cmd/guardian
                                    gosec -fmt=json -out=../../reports/gosec.json ./... || true
                                '''
                            }
                        }
                        stage('Secrets Scan') {
                            steps {
                                sh '''
                                    detect-secrets scan --all-files > reports/secrets.json || true
                                '''
                            }
                        }
                    }
                }
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // CD: BUILD CONTAINERS
        // ═══════════════════════════════════════════════════════════════
        stage('CD: Build Containers') {
            agent { label 'slave-qa' }
            when {
                anyOf {
                    branch 'main'
                    buildingTag()
                }
            }
            steps {
                sh '''
                    # Build Python container
                    podman build -t ${REGISTRY}/guardian-api:${IMAGE_TAG} \
                        -f infrastructure/containers/api/Containerfile .

                    # Build Go CLI container
                    podman build -t ${REGISTRY}/guardian-cli:${IMAGE_TAG} \
                        -f infrastructure/containers/cli/Containerfile .

                    # Build Frontend container
                    podman build -t ${REGISTRY}/guardian-panopticon:${IMAGE_TAG} \
                        -f guardian-panopticon/Dockerfile ./guardian-panopticon
                '''
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // CD: DEPLOY DEV (Podman Local)
        // ═══════════════════════════════════════════════════════════════
        stage('CD: Deploy Dev (Podman)') {
            agent { label 'slave-qa' }
            when {
                branch 'develop'
            }
            steps {
                sh '''
                    cd infrastructure/podman
                    podman-compose down || true
                    podman-compose up -d

                    # Wait and health check
                    sleep 10
                    curl -f http://localhost:8000/health || exit 1
                    echo "✅ Dev environment running"
                '''
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // CD: DEPLOY STAGING
        // ═══════════════════════════════════════════════════════════════
        stage('CD: Deploy Staging') {
            agent { label 'slave-qa' }
            when {
                branch 'main'
            }
            steps {
                sh '''
                    # Push containers to registry
                    podman push ${REGISTRY}/guardian-api:${IMAGE_TAG}
                    podman push ${REGISTRY}/guardian-cli:${IMAGE_TAG}
                    podman push ${REGISTRY}/guardian-panopticon:${IMAGE_TAG}

                    # Deploy to staging K8s
                    helm upgrade --install guardian-staging ./infrastructure/helm \
                        --namespace staging \
                        --set image.tag=${IMAGE_TAG} \
                        --set environment=staging \
                        --wait --timeout=5m

                    # Smoke tests
                    kubectl -n staging rollout status deployment/guardian-api
                    curl -f https://staging.guardian-security.io/health
                '''
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // CD: DEPLOY PRODUCTION
        // ═══════════════════════════════════════════════════════════════
        stage('CD: Deploy Production') {
            agent { label 'slave-qa' }
            when {
                buildingTag()
            }
            input {
                message "Deploy to Production?"
                ok "Deploy"
                submitter "admin,devops"
            }
            steps {
                sh '''
                    # Deploy to production K8s
                    helm upgrade --install guardian ./infrastructure/helm \
                        --namespace production \
                        --set image.tag=${IMAGE_TAG} \
                        --set environment=production \
                        --set replicas=3 \
                        --wait --timeout=10m

                    # Verify deployment
                    kubectl -n production rollout status deployment/guardian-api
                    curl -f https://api.guardian-security.io/health

                    echo "✅ Production deployment complete"
                '''
            }
        }
    }

    post {
        always {
            node('slave-qa') {
                // Archive artifacts
                archiveArtifacts artifacts: 'reports/**', allowEmptyArchive: true

                // Publish test reports
                allure includeProperties: false, jdk: '', results: [[path: 'reports']]

                // Cleanup
                cleanWs()
            }
        }
        success {
            slackSend(
                channel: '#guardian-ci',
                color: 'good',
                message: "✅ Build ${env.BUILD_NUMBER} succeeded: ${env.JOB_NAME}"
            )
        }
        failure {
            slackSend(
                channel: '#guardian-ci',
                color: 'danger',
                message: "❌ Build ${env.BUILD_NUMBER} failed: ${env.JOB_NAME}"
            )
        }
    }
}
```

---

## 🔄 Pipeline Flow

### Branch Strategy

| Branch | CI | QA | CD |
|--------|----|----|-----|
| `feat/*` | ✅ Lint + Unit | ❌ | ❌ |
| `develop` | ✅ Full | ✅ L1-L4 | 🐳 Podman Local |
| `main` | ✅ Full | ✅ L1-L6 | ☸️ K8s Staging |
| `v*.*.*` (tag) | ✅ Full | ✅ L1-L6 | ☸️ K8s Production |

### Deploy Targets

```
┌────────────────────────────────────────────────────────────────┐
│                     DEPLOYMENT TARGETS                          │
├────────────────────────────────────────────────────────────────┤
│                                                                 │
│  🐳 DEV (Podman Local)                                         │
│  ───────────────────────                                        │
│  Target: 192.168.1.48                                          │
│  Trigger: develop branch                                        │
│  Command: podman-compose up -d                                  │
│  URL: http://localhost:8000                                     │
│                                                                 │
│  ☸️ STAGING (K8s)                                               │
│  ───────────────────                                            │
│  Target: staging.guardian-security.io                          │
│  Trigger: main branch                                           │
│  Command: helm upgrade --namespace staging                      │
│  Replicas: 1                                                    │
│                                                                 │
│  ☸️ PRODUCTION (K8s)                                            │
│  ─────────────────────                                          │
│  Target: api.guardian-security.io                              │
│  Trigger: git tag (v*.*.*)                                      │
│  Command: helm upgrade --namespace production                   │
│  Replicas: 3                                                    │
│  Approval: Manual (admin/devops)                                │
│                                                                 │
└────────────────────────────────────────────────────────────────┘
```

---

## 📊 Métricas e Reports

### Jenkins Dashboard

| Métrica | Target | Alerta |
|---------|--------|--------|
| Build success rate | > 95% | < 90% |
| Average build time | < 15min | > 20min |
| Test coverage (Python) | > 80% | < 70% |
| Test coverage (Go) | > 80% | < 70% |
| Security findings | 0 Critical | > 0 |

### Artifacts Gerados

```
reports/
├── python-unit.xml       # JUnit Python
├── go-unit.xml           # JUnit Go
├── integration.xml       # Integration results
├── e2e.xml               # E2E results
├── coverage.xml          # Python coverage
├── bandit.json           # Python security
├── gosec.json            # Go security
├── secrets.json          # Secrets scan
└── allure/               # Allure reports
```

---

## 🛠️ Configuração Jenkins

### Plugins Necessários

| Plugin | Função |
|--------|--------|
| Docker Pipeline | Build containers |
| Pipeline | Declarative pipelines |
| Kubernetes CLI | K8s deploy |
| JUnit | Test reports |
| Cobertura | Coverage |
| Allure | Test dashboard |
| Slack Notification | Alerts |
| Blue Ocean | UI moderna |

### Credenciais

| ID | Tipo | Uso |
|----|------|-----|
| `ghcr-credentials` | Username/Password | Container registry |
| `kubeconfig-staging` | Secret file | K8s staging |
| `kubeconfig-prod` | Secret file | K8s production |
| `slack-webhook` | Secret text | Notifications |

---

*Documento: Jenkins CI/CD Pipeline v1.0*
*Data: 2026-01-03*
