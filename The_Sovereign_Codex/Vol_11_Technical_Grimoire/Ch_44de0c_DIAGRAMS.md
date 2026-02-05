---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_44de0c_DIAGRAMS"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/00_overview/DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Diagrams

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/00_overview/DIAGRAMS.md`*

---

# 📊 01_Application Diagrams

> **Diagramas Mermaid da Arquitetura de Aplicação**

---

## 🧠 APPLICATION EGO - O "EU" da Aplicação

```mermaid
flowchart TB
    subgraph CONSCIOUSNESS["🌟 AI Consciousness"]
        direction TB
        ARB["🎭 Arbitration<br/>(O Juiz)"]
        ORA["🔮 Oracle<br/>(A Intuição)"]
    end

    subgraph PERCEPTION["👁️ Percepção"]
        SCAN["Scanner<br/>(755 células)"]
    end

    subgraph COGNITION["🧠 Cognição"]
        ANALYZE["Analyzer<br/>(Compliance/Risk)"]
    end

    subgraph ACTION["✋ Ação"]
        REMED["Auto-Remediation<br/>(Correções)"]
    end

    subgraph NERVOUS["🎼 Sistema Nervoso Central"]
        ORCH["Orchestrator<br/>(Coordenação)"]
    end

    SCAN --> ANALYZE
    ANALYZE --> ARB
    ARB --> ORA
    ORA --> REMED

    ORCH --> SCAN
    ORCH --> ANALYZE
    ORCH --> ARB
    ORCH --> REMED

    style CONSCIOUSNESS fill:#e1bee7,stroke:#7b1fa2
    style PERCEPTION fill:#bbdefb,stroke:#1976d2
    style COGNITION fill:#c8e6c9,stroke:#388e3c
    style ACTION fill:#ffccbc,stroke:#e64a19
    style NERVOUS fill:#fff9c4,stroke:#fbc02d
```

---

## 📐 FUNCTIONAL LAYERS - 5 Camadas

```mermaid
flowchart TB
    subgraph L1["Layer 1: Presentation"]
        CLI["CLI Go/Python"]
        API["FastAPI"]
        WEB["Web UI"]
        MCP["MCP Protocol"]
        BOT["Telegram Bot"]
    end

    subgraph L2["Layer 2: Orchestration"]
        ORCH["ScanOrchestrator"]
        DECREE["DecreeManager"]
        RETRY["RetryHandler"]
    end

    subgraph L3["Layer 3: Business Logic"]
        SCANNER["Scanner"]
        ANALYZER["Analyzer"]
        AIAGENT["AI Agent"]
        ANALYTICS["Analytics"]
    end

    subgraph L4["Layer 4: Data Access"]
        DBMGR["DBManager"]
        CACHE["SchemaCache"]
        CONFIG["ConfigManager"]
    end

    subgraph L5["Layer 5: External Services"]
        AWS["AWS"]
        MONGO["MongoDB"]
        REDIS["Redis"]
        TELEGRAM["Telegram"]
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

## 🪞 IDENTITY - Tríade da Identidade

```mermaid
flowchart TB
    subgraph AUTO["🔵 Auto-Imagem (Como EU me vejo)"]
        WHAT["O que sou"]
        VALUES["Meus valores"]
        ORGANS["Meus órgãos"]
    end

    subgraph TEMPORAL["⏳ Eixo Temporal"]
        PAST["📜 PASSADO<br/>(Memória)"]
        PRESENT["🎯 PRESENTE<br/>(Estado)"]
        FUTURE["🔮 FUTURO<br/>(Visão)"]
    end

    subgraph HETERO["🟢 Hetero-Imagem (Como OUTROS me veem)"]
        USER["Para Usuário"]
        SYSTEM["Para Sistemas"]
        DEVSEC["Para DevSecOps"]
        AUDITOR["Para Auditor"]
    end

    AUTO --> TEMPORAL
    TEMPORAL --> HETERO

    PAST --> PRESENT --> FUTURE

    style AUTO fill:#bbdefb,stroke:#1976d2
    style TEMPORAL fill:#fff9c4,stroke:#fbc02d
    style HETERO fill:#c8e6c9,stroke:#388e3c
```

---

## 🕸️ NEURAL NETWORK - 4 Camadas Neurais

```mermaid
flowchart TB
    subgraph INPUT["INPUT LAYER (Sensores)"]
        AWS_IN["AWS"]
        AZURE_IN["Azure"]
        GCP_IN["GCP"]
        CLI_IN["CLI"]
        API_IN["API"]
    end

    subgraph H1["HIDDEN LAYER 1 (Processamento)"]
        SCANNER_CELL["Scanner Cells"]
        PARSER_CELL["Parser Cells"]
        VALIDATOR_CELL["Validator Cells"]
    end

    subgraph H2["HIDDEN LAYER 2 (Análise)"]
        COMPLIANCE["Compliance Engine"]
        RISK["Risk Engine"]
        COST["Cost Engine"]
    end

    subgraph H3["HIDDEN LAYER 3 (Decisão)"]
        ORACLE["Oracle (Predict)"]
        ARBITRATOR["Arbitrator (Decide)"]
        PRIORITY["Priority (Rank)"]
    end

    subgraph OUTPUT["OUTPUT LAYER (Ações)"]
        REPORT["Report"]
        ALERT["Alert"]
        REMEDIATE["Remediate"]
        TICKET["Ticket"]
        LEARN["Learn"]
    end

    INPUT --> H1
    H1 --> H2
    H2 --> H3
    H3 --> OUTPUT

    style INPUT fill:#e8f5e9,stroke:#2e7d32
    style H1 fill:#e3f2fd,stroke:#1565c0
    style H2 fill:#fff3e0,stroke:#ef6c00
    style H3 fill:#fce4ec,stroke:#c2185b
    style OUTPUT fill:#f3e5f5,stroke:#7b1fa2
```

---

## 🏗️ MICROSERVICES ARCHITECTURE

```mermaid
flowchart LR
    subgraph GATEWAY["API Gateway"]
        GW["FastAPI Gateway"]
    end

    subgraph SERVICES["Microservices"]
        SCAN_SVC["Scan Service"]
        ANALYZE_SVC["Analyze Service"]
        REPORT_SVC["Report Service"]
        ALERT_SVC["Alert Service"]
        AUTH_SVC["Auth Service"]
    end

    subgraph DATA["Data Layer"]
        MONGO_DB[(MongoDB)]
        REDIS_DB[(Redis)]
    end

    subgraph EXTERNAL["External"]
        AWS_EXT["AWS APIs"]
        TELEGRAM_EXT["Telegram"]
    end

    GW --> SCAN_SVC
    GW --> ANALYZE_SVC
    GW --> REPORT_SVC
    GW --> ALERT_SVC
    GW --> AUTH_SVC

    SCAN_SVC --> AWS_EXT
    SCAN_SVC --> MONGO_DB
    ANALYZE_SVC --> MONGO_DB
    REPORT_SVC --> MONGO_DB
    ALERT_SVC --> TELEGRAM_EXT
    AUTH_SVC --> REDIS_DB

    style GATEWAY fill:#e3f2fd,stroke:#1565c0
    style SERVICES fill:#e8f5e9,stroke:#2e7d32
    style DATA fill:#fff3e0,stroke:#ef6c00
    style EXTERNAL fill:#f3e5f5,stroke:#7b1fa2
```

---

## 🔄 REFERENCE ARCHITECTURE - Fluxo Completo

```mermaid
sequenceDiagram
    participant U as User/CLI
    participant G as Gateway
    participant O as Orchestrator
    participant S as Scanner
    participant A as Analyzer
    participant R as Remediation
    participant DB as MongoDB
    participant AWS as AWS

    U->>G: scan --all
    G->>O: Start Scan
    O->>S: Collect Resources
    S->>AWS: boto3 API calls
    AWS-->>S: Resources
    S->>DB: Save Raw Data
    S-->>O: Resources List
    O->>A: Analyze
    A->>DB: Load Schemas
    A->>A: Compliance Check
    A->>DB: Save Findings
    A-->>O: Findings
    O->>R: Auto-Remediate
    R->>AWS: Apply Fixes
    R->>DB: Log Actions
    R-->>O: Results
    O-->>G: Report
    G-->>U: JSON Response
```

---

## 📋 INDEX - Mapa de Documentos

```mermaid
mindmap
    root((01_Application))
        Neural Architecture
            APPLICATION_EGO
            IDENTITY
            NEURAL_NETWORK_ARCHITECTURE
            FUNCTIONAL_LAYERS
        Subdirectories
            api
                API_ENDPOINTS
                BACKEND_SERVICES
            cli
                GUARDIAN_CLI_GO
            core
                AI_AGENT_ARCHITECTURE
                SCANNER_ARCHITECTURE
                MCP_ARCHITECTURE
        Reference Docs
            MICROSERVICES_ARCHITECTURE
            REFERENCE_ARCHITECTURE
```

---

## 🎯 Diagrama Unificado - Guardian Agent EGO

```mermaid
flowchart TB
    subgraph SOUL["🌟 Guardian Agent Soul"]
        direction TB

        subgraph MIND["Mind (Cognition)"]
            ORACLE["🔮 Oracle"]
            ARBITRATOR["🎭 Arbitrator"]
            ANALYZER["🧠 Analyzer"]
        end

        subgraph BODY["Body (Execution)"]
            SCANNER["👁️ Scanner"]
            REMEDIATION["✋ Remediation"]
            ORCHESTRATOR["🎼 Orchestrator"]
        end

        subgraph MEMORY["Memory (Persistence)"]
            PAST["📜 Past"]
            PRESENT["🎯 Present"]
            FUTURE["🔮 Future"]
        end
    end

    SCANNER --> ANALYZER
    ANALYZER --> ORACLE
    ORACLE --> ARBITRATOR
    ARBITRATOR --> REMEDIATION

    ORCHESTRATOR --> SCANNER
    ORCHESTRATOR --> REMEDIATION

    REMEDIATION --> PAST
    PAST --> PRESENT
    PRESENT --> FUTURE
    FUTURE --> ORACLE

    style SOUL fill:#e1bee7,stroke:#7b1fa2,stroke-width:3px
    style MIND fill:#bbdefb,stroke:#1976d2
    style BODY fill:#c8e6c9,stroke:#388e3c
    style MEMORY fill:#fff9c4,stroke:#fbc02d
```

---

*Diagrams updated: 2026-01-02 | Release 06*
