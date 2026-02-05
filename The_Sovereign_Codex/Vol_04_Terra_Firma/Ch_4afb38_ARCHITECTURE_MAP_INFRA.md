---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_4afb38_ARCHITECTURE_MAP_INFRA"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/00_overview/ARCHITECTURE_MAP_INFRA.md"
migration_date: "2026-01-31"
---

# Architecture Map Infra

> *From 📙 O Território Físico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/00_overview/ARCHITECTURE_MAP_INFRA.md`*

---

# 🗺️ Architecture Map - Infrastructure & Flows

> **Part 3 of 3** - Continued from [layers](./ARCHITECTURE_MAP_LAYERS.md)

---

## 🐳 7. Microservices Architecture

```mermaid
flowchart TB
    subgraph USER["User Layer"]
        U_CLI["Guardian CLI"]
        U_WEB["Web UI"]
    end

    subgraph API_LAYER["API Layer"]
        API_GW["guardian-api<br/>:8000"]
    end

    subgraph CORE["Core Services"]
        BOT_S["guardian-bot"]
        FIN["guardian-finance"]
        MCP_S["guardian-mcp"]
        REM["guardian-remediation"]
        CORE_S["guardian-core"]
    end

    subgraph AI["AI/ML Layer"]
        AI_ANOM["guardian-ai-anomaly"]
        AI_COMP["guardian-ai-compliance"]
        AI_COST["guardian-ai-cost"]
        AI_ORCH["guardian-ai-orchestrator"]
    end

    subgraph SCANNERS["Scanner Layer"]
        SC_INFRA["scanner-infrastructure<br/>EC2, S3, RDS, VPC"]
        SC_SEC["scanner-security<br/>IAM, KMS, WAF"]
        SC_SPEC["scanner-specialized<br/>ML, IoT, Media"]
    end

    subgraph ORCH_LAYER["Orchestration"]
        CELERY["guardian-celery"]
        FLOWER["guardian-flower<br/>:5555"]
    end

    subgraph DATA["Data Layer"]
        REDIS_D[("Redis")]
        MONGO_D[("MongoDB")]
    end

    U_CLI --> API_GW
    U_WEB --> API_GW
    API_GW --> CORE_S
    CORE_S --> BOT_S
    CORE_S --> FIN
    CORE_S --> MCP_S
    CORE_S --> REM
    CORE_S --> AI_ORCH
    AI_ORCH --> AI_ANOM
    AI_ORCH --> AI_COMP
    AI_ORCH --> AI_COST
    CELERY --> SC_INFRA
    CELERY --> SC_SEC
    CELERY --> SC_SPEC
    FLOWER --> CELERY
    CORE_S --> REDIS_D
    CORE_S --> MONGO_D
    SCANNERS --> MONGO_D

    style API_LAYER fill:#e3f2fd,stroke:#1565c0
    style CORE fill:#e8f5e9,stroke:#2e7d32
    style AI fill:#fff3e0,stroke:#ef6c00
    style SCANNERS fill:#fce4ec,stroke:#c2185b
    style DATA fill:#f3e5f5,stroke:#7b1fa2
```

---

## 🔌 8. API Flow

```mermaid
sequenceDiagram
    participant U as User/Client
    participant GW as API Gateway
    participant AUTH as Auth Service
    participant SCAN as Scanner Service
    participant AI as AI Service
    participant DB as MongoDB
    participant CACHE as Redis

    U->>GW: POST /v1/scans
    GW->>AUTH: Validate JWT
    AUTH-->>GW: ✓ Valid
    GW->>SCAN: Queue scan job
    SCAN->>DB: Save job metadata
    GW-->>U: 202 Accepted {job_id}

    Note over SCAN,AI: Async Processing

    SCAN->>SCAN: Execute scan
    SCAN->>DB: Save resources
    SCAN->>AI: Analyze findings
    AI->>AI: GNN Correlation
    AI->>DB: Save insights

    U->>GW: GET /v1/scans/{job_id}
    GW->>CACHE: Check cache
    CACHE-->>GW: Cache miss
    GW->>DB: Get scan status
    DB-->>GW: Status + results
    GW->>CACHE: Update cache
    GW-->>U: 200 OK {status, findings}
```

---

## 🔗 9. Document Connections

```mermaid
flowchart TB
    subgraph CORE_DOCS["Core Concepts"]
        EGO["APPLICATION_EGO.md"]
        IDENTITY["IDENTITY.md"]
        NEURAL["NEURAL_NETWORK_ARCHITECTURE.md"]
        FUNC["FUNCTIONAL_LAYERS.md"]
    end

    subgraph FRONTEND_DOCS["Frontend"]
        FE_EGO["FRONTEND_EGO.md"]
        FE_ARCH["FRONTEND_ARCHITECTURE.md"]
        FE_JOURNEY["FRONTEND_JOURNEY.md"]
        UX_EVO["UX_UI_EVOLUTION.md"]
        UX_WIRE["UX_WIREFRAMES.md"]
    end

    subgraph INFRA_DOCS["Infrastructure"]
        MICRO["MICROSERVICES_ARCHITECTURE.md"]
        REF_ARCH["REFERENCE_ARCHITECTURE.md"]
    end

    subgraph CORE_SUBDOCS["core/"]
        AI_GUIDE["AI_AGENT_ARCHITECTURE_GUIDE.md"]
        API_GUIDE["API_ARCHITECTURE_GUIDE.md"]
        MCP_GUIDE["MCP_ARCHITECTURE_GUIDE.md"]
        SCAN_GUIDE["SCANNER_ARCHITECTURE.md"]
    end

    EGO --> NEURAL
    EGO --> AI_GUIDE
    NEURAL --> FUNC
    FUNC --> MICRO

    FE_EGO --> FE_ARCH
    FE_ARCH --> FE_JOURNEY
    FE_JOURNEY --> UX_EVO
    UX_EVO --> UX_WIRE

    AI_GUIDE --> API_GUIDE
    API_GUIDE --> SCAN_GUIDE

    MICRO --> REF_ARCH

    style CORE_DOCS fill:#e3f2fd,stroke:#1565c0
    style FRONTEND_DOCS fill:#e8f5e9,stroke:#2e7d32
    style INFRA_DOCS fill:#fff3e0,stroke:#ef6c00
    style CORE_SUBDOCS fill:#fce4ec,stroke:#c2185b
```

---

**Back to:** [Architecture Map](./ARCHITECTURE_MAP.md)
