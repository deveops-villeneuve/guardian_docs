---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_e13551_DIAGRAMS"
original_path: "Project_Documentations/04_Architecture/03_technology/DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Diagrams

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/DIAGRAMS.md`*

---

# 📊 03_Technology Diagrams

> **Diagramas Mermaid da Arquitetura de Infraestrutura**

---

## 🏗️ Infrastructure Stack Completo

```mermaid
flowchart TB
    subgraph CLOUD["☁️ Cloud Providers"]
        AWS["AWS"]
        AZURE["Azure"]
        GCP["GCP"]
    end

    subgraph ORCHESTRATION["🎼 Orchestration"]
        K3S["K3s Cluster"]
        NODES["Worker Nodes"]
    end

    subgraph CONTAINERS["🐳 Container Runtime"]
        DISTROLESS["Distroless Images"]
        PODS["Pods"]
    end

    subgraph NETWORK["🌐 Network"]
        INGRESS["Ingress Controller"]
        POLICIES["Network Policies"]
        SVC["Services"]
    end

    subgraph DATA["💾 Data Layer"]
        MONGO[(MongoDB)]
        REDIS[(Redis)]
    end

    subgraph SECURITY["🔐 Security"]
        VAULT["Secrets Manager"]
        TLS["mTLS"]
    end

    CLOUD --> ORCHESTRATION
    ORCHESTRATION --> CONTAINERS
    CONTAINERS --> NETWORK
    NETWORK --> DATA
    SECURITY --> CONTAINERS
    SECURITY --> DATA

    style CLOUD fill:#e3f2fd,stroke:#1565c0
    style ORCHESTRATION fill:#e8f5e9,stroke:#2e7d32
    style CONTAINERS fill:#fff3e0,stroke:#ef6c00
    style NETWORK fill:#fce4ec,stroke:#c2185b
    style DATA fill:#f3e5f5,stroke:#7b1fa2
    style SECURITY fill:#fff9c4,stroke:#fbc02d
```

---

## 🔄 CI/CD Pipeline

```mermaid
flowchart LR
    subgraph SOURCE["📝 Source"]
        GIT["Git Repository"]
    end

    subgraph BUILD["🔨 Build"]
        JENKINS["Jenkins"]
        DOCKER["Docker Build"]
        TEST["Tests"]
    end

    subgraph REGISTRY["📦 Registry"]
        ECR["Container Registry"]
    end

    subgraph DEPLOY["🚀 Deploy"]
        STAGING["Staging"]
        PROD["Production"]
    end

    subgraph MONITOR["📊 Monitor"]
        PROM["Prometheus"]
        GRAFANA["Grafana"]
        LOKI["Loki"]
    end

    GIT --> JENKINS
    JENKINS --> DOCKER
    DOCKER --> TEST
    TEST --> ECR
    ECR --> STAGING
    STAGING --> PROD
    PROD --> PROM
    PROM --> GRAFANA

    style SOURCE fill:#e3f2fd,stroke:#1565c0
    style BUILD fill:#e8f5e9,stroke:#2e7d32
    style REGISTRY fill:#fff3e0,stroke:#ef6c00
    style DEPLOY fill:#fce4ec,stroke:#c2185b
    style MONITOR fill:#f3e5f5,stroke:#7b1fa2
```

---

## 🛡️ Defense in Depth

```mermaid
flowchart TB
    subgraph L1["Layer 1: Secrets"]
        VAULT["Vault/AWS Secrets"]
    end

    subgraph L2["Layer 2: Network"]
        NETPOL["NetworkPolicies"]
        ZEROTRUST["Zero Trust"]
    end

    subgraph L3["Layer 3: Container"]
        DISTROLESS["Distroless"]
        NOSHELL["No Shell"]
    end

    subgraph L4["Layer 4: Runtime"]
        READONLY["Read-Only FS"]
        DROPCAPS["Drop Capabilities"]
        NONROOT["Non-Root User"]
    end

    subgraph L5["Layer 5: Observability"]
        PLG["Prometheus/Loki/Grafana"]
        ALERTS["Alerts"]
    end

    subgraph L6["Layer 6: Recovery"]
        ROLLBACK["Auto-Rollback"]
        FIXFWD["Fix Forward"]
    end

    L1 --> L2 --> L3 --> L4 --> L5 --> L6

    style L1 fill:#ffcdd2,stroke:#c62828
    style L2 fill:#f8bbd0,stroke:#ad1457
    style L3 fill:#e1bee7,stroke:#7b1fa2
    style L4 fill:#d1c4e9,stroke:#512da8
    style L5 fill:#c5cae9,stroke:#303f9f
    style L6 fill:#bbdefb,stroke:#1976d2
```

---

## 🐳 Distroless Container Build

```mermaid
flowchart TB
    subgraph STAGE1["Stage 1: Builder"]
        PYTHON["python:3.11-slim"]
        DEPS["Install Dependencies"]
        VENV["Create venv"]
    end

    subgraph STAGE2["Stage 2: Runtime"]
        DISTRO["gcr.io/distroless/python3"]
        COPY["Copy venv + src"]
        RUN["ENTRYPOINT"]
    end

    subgraph RESULT["Final Image"]
        SIZE["~50MB"]
        NOSH["No Shell"]
        SECURE["Secure"]
    end

    PYTHON --> DEPS --> VENV
    VENV --> DISTRO
    DISTRO --> COPY --> RUN
    RUN --> RESULT

    style STAGE1 fill:#e3f2fd,stroke:#1565c0
    style STAGE2 fill:#e8f5e9,stroke:#2e7d32
    style RESULT fill:#c8e6c9,stroke:#388e3c
```

---

## 🌐 Network Policies (Zero Trust)

```mermaid
flowchart LR
    subgraph EXTERNAL["🌍 External"]
        INTERNET["Internet"]
        LB["Load Balancer"]
    end

    subgraph INGRESS_NS["ingress-nginx"]
        NGINX["Ingress Controller"]
    end

    subgraph APP_NS["security-tools"]
        GUARDIAN["Guardian Agent"]
    end

    subgraph DATA_NS["databases"]
        MONGO[(MongoDB)]
        REDIS[(Redis)]
    end

    subgraph AWS_NS["☁️ AWS"]
        SECRETS["Secrets Manager"]
        S3["S3"]
    end

    INTERNET --> LB
    LB --> NGINX
    NGINX -->|"✅ Allowed"| GUARDIAN
    GUARDIAN -->|"✅ Allowed"| MONGO
    GUARDIAN -->|"✅ Allowed"| REDIS
    GUARDIAN -->|"✅ Allowed (443)"| SECRETS

    INTERNET -.->|"❌ Blocked"| GUARDIAN
    GUARDIAN -.->|"❌ Blocked"| S3

    style EXTERNAL fill:#ffcdd2,stroke:#c62828
    style INGRESS_NS fill:#bbdefb,stroke:#1976d2
    style APP_NS fill:#c8e6c9,stroke:#388e3c
    style DATA_NS fill:#fff9c4,stroke:#fbc02d
    style AWS_NS fill:#e1bee7,stroke:#7b1fa2
```

---

## 📊 Observability Stack (PLG)

```mermaid
flowchart TB
    subgraph APPS["📱 Applications"]
        APP1["Guardian Agent"]
        APP2["API"]
        APP3["CLI"]
    end

    subgraph COLLECT["📥 Collection"]
        PROM["Prometheus"]
        PROMTAIL["Promtail"]
    end

    subgraph STORE["💾 Storage"]
        TSDB["Prometheus TSDB"]
        LOKI["Loki"]
    end

    subgraph VISUALIZE["📊 Visualization"]
        GRAFANA["Grafana"]
    end

    subgraph ALERT["🔔 Alerting"]
        ALERTMGR["AlertManager"]
        TELEGRAM["Telegram"]
    end

    APP1 --> PROM
    APP2 --> PROM
    APP3 --> PROM
    APP1 --> PROMTAIL

    PROM --> TSDB
    PROMTAIL --> LOKI

    TSDB --> GRAFANA
    LOKI --> GRAFANA

    TSDB --> ALERTMGR
    ALERTMGR --> TELEGRAM

    style APPS fill:#e3f2fd,stroke:#1565c0
    style COLLECT fill:#e8f5e9,stroke:#2e7d32
    style STORE fill:#fff3e0,stroke:#ef6c00
    style VISUALIZE fill:#fce4ec,stroke:#c2185b
    style ALERT fill:#f3e5f5,stroke:#7b1fa2
```

---

## 🔥 Disaster Recovery Flow

```mermaid
sequenceDiagram
    participant D as Developer
    participant CI as Jenkins
    participant K8S as Kubernetes
    participant MON as Prometheus
    participant ALERT as AlertManager

    D->>CI: Push bad code
    CI->>K8S: Deploy v1.0.1
    K8S->>K8S: Pod starts
    K8S->>K8S: ReadinessProbe FAILS
    K8S-->>CI: Rollout blocked

    Note over K8S: Old pods still serving

    K8S->>MON: Metrics: restart_count++
    MON->>ALERT: Alert: DeployFailed
    ALERT->>D: Telegram: ❌ Deploy failed!

    D->>CI: Fix and push v1.0.2
    CI->>K8S: Deploy v1.0.2
    K8S->>K8S: ReadinessProbe PASS
    K8S-->>CI: Rollout success

    Note over K8S: Zero downtime achieved
```

---

## 🔐 Secrets Management Flow

```mermaid
sequenceDiagram
    participant TF as Terraform
    participant RDS as AWS RDS
    participant SM as Secrets Manager
    participant APP as Guardian Agent

    TF->>TF: Generate random_password
    TF->>RDS: Create DB with password
    TF->>SM: Store credentials (JSON)

    Note over SM: Credentials encrypted at rest

    APP->>APP: Startup
    APP->>SM: Get secret (IAM Role auth)
    SM-->>APP: Return credentials
    APP->>RDS: Connect with credentials

    Note over APP: Credentials never in env vars
```

---

## 📋 K8s Deployment Security

```mermaid
flowchart TB
    subgraph POD["Pod Specification"]
        subgraph SEC_CTX["securityContext"]
            NONROOT["runAsNonRoot: true"]
            UID["runAsUser: 65532"]
        end

        subgraph CONTAINER["Container"]
            PRIV["allowPrivilegeEscalation: false"]
            RO["readOnlyRootFilesystem: true"]
            DROP["capabilities: drop ALL"]
        end

        subgraph RESOURCES["Resources"]
            REQ["requests: cpu/memory"]
            LIM["limits: cpu/memory"]
        end

        subgraph PROBES["Health Probes"]
            LIVE["livenessProbe"]
            READY["readinessProbe"]
        end
    end

    SEC_CTX --> CONTAINER
    CONTAINER --> RESOURCES
    RESOURCES --> PROBES

    style POD fill:#e8f5e9,stroke:#2e7d32
    style SEC_CTX fill:#ffcdd2,stroke:#c62828
    style CONTAINER fill:#fff9c4,stroke:#fbc02d
    style RESOURCES fill:#e3f2fd,stroke:#1565c0
    style PROBES fill:#f3e5f5,stroke:#7b1fa2
```

---

*Diagrams updated: 2026-01-02 | Release 06*
