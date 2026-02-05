---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_fa3668_ARCHITECTURE_MAP_LAYERS"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/00_overview/ARCHITECTURE_MAP_LAYERS.md"
migration_date: "2026-01-31"
---

# Architecture Map Layers

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/00_overview/ARCHITECTURE_MAP_LAYERS.md`*

---

# 🗺️ Architecture Map - Layers & Interfaces

> **Part 2 of 3** - Continued from [Architecture Map](./ARCHITECTURE_MAP.md)

---

## 🏗️ 4. Functional Layers (5 Camadas)

```mermaid
flowchart TB
    subgraph L1["Layer 1: PRESENTATION"]
        CLI_L["CLI Go/Python"]
        API_L["FastAPI REST"]
        WEB_L["Web Dashboard"]
        MCP_L["MCP Protocol"]
        BOT_L["Telegram Bot"]
    end

    subgraph L2["Layer 2: ORCHESTRATION"]
        ORCH["ScanOrchestrator"]
        DECREE["DecreeManager"]
        RETRY["RetryHandler"]
    end

    subgraph L3["Layer 3: BUSINESS LOGIC"]
        SCANNER_L["Scanner<br/>755 files"]
        ANALYZER_L["Analyzer"]
        AI_AGENT["AI Agent"]
        ANALYTICS["Analytics"]
    end

    subgraph L4["Layer 4: DATA ACCESS"]
        DB_MGR["DBManager"]
        SCHEMA["SchemaCache"]
        CONFIG["ConfigManager"]
    end

    subgraph L5["Layer 5: EXTERNAL SERVICES"]
        AWS_E["AWS boto3"]
        MONGO["MongoDB"]
        REDIS["Redis"]
        TG["Telegram"]
        VAULT["Vault"]
    end

    L1 --> L2
    L2 --> L3
    L3 --> L4
    L4 --> L5

    style L1 fill:#e3f2fd,stroke:#1565c0
    style L2 fill:#e8f5e9,stroke:#2e7d32
    style L3 fill:#fff3e0,stroke:#ef6c00
    style L4 fill:#fce4ec,stroke:#c2185b
    style L5 fill:#f3e5f5,stroke:#7b1fa2
```

---

## 🤖 5. AI Agent Phases

```mermaid
flowchart LR
    subgraph P1["Phase 1: Foundation"]
        MLFLOW["MLflow"]
        FEATURE["Feature Store"]
        PIPELINE["Data Pipeline"]
        WORKERS["Background Workers"]
    end

    subgraph P2["Phase 2: Core Models"]
        ANOMALY["AnomalyDetector"]
        PREDICT["PredictiveCompliance"]
        CORRELATOR["IntelligentCorrelator"]
    end

    subgraph P3["Phase 3: Advanced"]
        GNN["GNN Correlation"]
        AUTO_REM["Auto-Remediation"]
        LLM["LLM Integration"]
    end

    P1 -->|"v3.5.4"| P2
    P2 -->|"v3.5.5"| P3

    style P1 fill:#e3f2fd,stroke:#1565c0
    style P2 fill:#fff3e0,stroke:#ef6c00
    style P3 fill:#e8f5e9,stroke:#2e7d32
```

---

## 🖥️ 6. Frontend Interfaces

```mermaid
flowchart TB
    subgraph FRONTENDS["🖥️ Frontend Interfaces"]
        WEB["🌐 Web Dashboard<br/>Next.js 14"]
        CLI_F["💻 CLI<br/>Go + Cobra"]
        BOT_F["🤖 Telegram Bot<br/>Python"]
    end

    subgraph SHARED["🔗 Shared Services"]
        API_CLIENT["API Client"]
        AUTH_SVC["Auth Service"]
        CACHE_L["Cache Layer"]
        WS["WebSocket"]
    end

    subgraph BACKEND["🔌 Backend"]
        GATEWAY["API Gateway<br/>FastAPI"]
        SERVICES["Microservices<br/>15 containers"]
    end

    WEB -->|"REST/WS"| API_CLIENT
    CLI_F -->|"gRPC/REST"| API_CLIENT
    BOT_F -->|"REST"| API_CLIENT

    API_CLIENT --> AUTH_SVC
    API_CLIENT --> CACHE_L
    WEB --> WS

    API_CLIENT --> GATEWAY
    WS --> GATEWAY
    GATEWAY --> SERVICES

    style FRONTENDS fill:#e3f2fd,stroke:#1565c0
    style SHARED fill:#e8f5e9,stroke:#2e7d32
    style BACKEND fill:#fff9c4,stroke:#fbc02d
```

---

**Next:** [Microservices & Infrastructure](./ARCHITECTURE_MAP_INFRA.md)
