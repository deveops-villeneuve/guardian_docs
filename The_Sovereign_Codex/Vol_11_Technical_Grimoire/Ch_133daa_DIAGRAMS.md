---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_133daa_DIAGRAMS"
original_path: "Project_Documentations/04_Architecture/02_data/DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Diagrams

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/02_data/DIAGRAMS.md`*

---

# 📊 02_Data Diagrams

> **Diagramas Mermaid da Arquitetura de Dados**

---

## 🔀 Dual-Path Data Universe

```mermaid
flowchart TB
    subgraph UNIFIED["🔗 Unified Data Interface"]
        SCANNER["Scanner"]
        ANALYZER["Analyzer"]
    end

    subgraph ISIS["🪞 ISIS MIRROR (Demo Tier)"]
        ISIS_SESSION["IsisSession"]
        ISIS_SCHEMAS["21,744 JSON Schemas"]
        ISIS_MATRIX["MatrixService"]
    end

    subgraph HORUS["🦅 HORUS REAL (Pro+ Tiers)"]
        HORUS_SESSION["HorusSession"]
        BOTO["boto3 Client"]
        AWS["AWS APIs"]
        MONGO[(MongoDB)]
        REDIS[(Redis)]
    end

    SCANNER --> ISIS_SESSION
    SCANNER --> HORUS_SESSION

    ISIS_SESSION --> ISIS_SCHEMAS
    ISIS_SCHEMAS --> ISIS_MATRIX
    ISIS_MATRIX --> ANALYZER

    HORUS_SESSION --> BOTO
    BOTO --> AWS
    AWS --> MONGO
    AWS --> REDIS
    MONGO --> ANALYZER

    style UNIFIED fill:#fff9c4,stroke:#fbc02d
    style ISIS fill:#e1bee7,stroke:#7b1fa2
    style HORUS fill:#c8e6c9,stroke:#388e3c
```

---

## 🪞 ISIS Data Journey

```mermaid
sequenceDiagram
    participant U as Demo User
    participant CLI as Guardian CLI
    participant M as MatrixService
    participant I as IsisSession
    participant S as ISIS Schemas
    participant A as Analyzer

    U->>CLI: guardian go
    CLI->>M: Detect tier=demo
    M->>I: Create session
    I->>S: Load JSON files
    S-->>I: 21,744 schemas
    I->>A: Simulated resources
    A->>A: Compliance analysis
    A-->>CLI: Demo report
    CLI-->>U: Display findings

    Note over U,S: Zero AWS calls<br/>Zero cost<br/>100% simulated
```

---

## 🦅 HORUS Data Journey

```mermaid
sequenceDiagram
    participant U as Enterprise User
    participant CLI as Guardian CLI
    participant H as HorusSession
    participant B as boto3
    participant AWS as AWS APIs
    participant DB as MongoDB
    participant A as Analyzer

    U->>CLI: guardian scan
    CLI->>H: Create session
    H->>B: Configure client
    B->>AWS: DescribeInstances
    AWS-->>B: EC2 data
    B->>AWS: ListBuckets
    AWS-->>B: S3 data
    B->>DB: Persist resources
    DB-->>A: Load for analysis
    A->>A: Compliance analysis
    A->>DB: Save findings
    A-->>CLI: Real report
    CLI-->>U: Display findings

    Note over U,AWS: Real AWS calls<br/>Billed usage<br/>Live data
```

---

## 📊 Data Model Schema

```mermaid
erDiagram
    SCAN_SESSION ||--o{ RESOURCE : contains
    SCAN_SESSION ||--o{ FINDING : generates
    SCAN_SESSION {
        string session_id PK
        string source "isis|horus"
        string tier
        datetime timestamp
        string aws_account_id
    }

    RESOURCE ||--o{ FINDING : has
    RESOURCE {
        string resource_id PK
        string resource_type
        string region
        json attributes
        string session_id FK
    }

    FINDING ||--o{ REMEDIATION : may_have
    FINDING {
        string finding_id PK
        string severity
        string compliance_framework
        string rule_id
        string resource_id FK
    }

    REMEDIATION {
        string remediation_id PK
        string status
        datetime applied_at
        string finding_id FK
    }
```

---

## 🔄 Path Switch Logic

```mermaid
flowchart TD
    START([Start Scan]) --> CHECK{Check Tier}

    CHECK -->|tier == demo| ISIS_PATH["🪞 ISIS Path"]
    CHECK -->|tier != demo| HORUS_PATH["🦅 HORUS Path"]

    subgraph ISIS_FLOW["ISIS Flow"]
        ISIS_PATH --> LOAD_JSON["Load JSON Schemas"]
        LOAD_JSON --> PARSE["Parse Simulated Data"]
        PARSE --> ISIS_ANALYZE["Analyze (Mock AWS)"]
    end

    subgraph HORUS_FLOW["HORUS Flow"]
        HORUS_PATH --> AUTH["AWS Authentication"]
        AUTH --> BOTO["boto3 API Calls"]
        BOTO --> PERSIST["Persist to MongoDB"]
        PERSIST --> HORUS_ANALYZE["Analyze (Real AWS)"]
    end

    ISIS_ANALYZE --> REPORT["Generate Report"]
    HORUS_ANALYZE --> REPORT
    REPORT --> END([End])

    style ISIS_FLOW fill:#e1bee7,stroke:#7b1fa2
    style HORUS_FLOW fill:#c8e6c9,stroke:#388e3c
```

---

## 📈 Tier Data Access Matrix

```mermaid
flowchart LR
    subgraph TIERS["User Tiers"]
        DEMO["Demo"]
        PRO["Pro"]
        PREMIUM["Premium"]
        ULTRA["Ultra"]
        ENTERPRISE["Enterprise"]
    end

    subgraph PATHS["Data Paths"]
        ISIS["🪞 ISIS"]
        HORUS["🦅 HORUS"]
    end

    subgraph AWS_SVC["AWS Services"]
        BASIC["10 Services"]
        MEDIUM["25 Services"]
        ADVANCED["50 Services"]
        UNLIMITED["All Services"]
    end

    DEMO --> ISIS
    PRO --> HORUS --> BASIC
    PREMIUM --> HORUS --> MEDIUM
    ULTRA --> HORUS --> ADVANCED
    ENTERPRISE --> HORUS --> UNLIMITED

    style DEMO fill:#e1bee7,stroke:#7b1fa2
    style PRO fill:#c8e6c9,stroke:#388e3c
    style PREMIUM fill:#c8e6c9,stroke:#388e3c
    style ULTRA fill:#c8e6c9,stroke:#388e3c
    style ENTERPRISE fill:#c8e6c9,stroke:#388e3c
```

---

## 💾 MongoDB Collections

```mermaid
flowchart TB
    subgraph MONGO["MongoDB Database"]
        subgraph CORE["Core Collections"]
            SCANS[(scans)]
            RESOURCES[(resources)]
            FINDINGS[(findings)]
        end

        subgraph AUDIT["Audit Collections"]
            ACTIONS[(actions)]
            COMPLIANCE[(compliance_reports)]
        end

        subgraph USER["User Collections"]
            USERS[(users)]
            SESSIONS[(sessions)]
        end
    end

    SCANS --> RESOURCES
    RESOURCES --> FINDINGS
    FINDINGS --> ACTIONS
    ACTIONS --> COMPLIANCE
    USERS --> SESSIONS
    SESSIONS --> SCANS

    style CORE fill:#e3f2fd,stroke:#1565c0
    style AUDIT fill:#e8f5e9,stroke:#2e7d32
    style USER fill:#fff3e0,stroke:#ef6c00
```

---

*Diagrams updated: 2026-01-02 | Release 06*
