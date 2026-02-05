---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_b30378_ARCHITECTURE_MAP"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/00_overview/ARCHITECTURE_MAP.md"
migration_date: "2026-01-31"
---

# Architecture Map

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/00_overview/ARCHITECTURE_MAP.md`*

---

# 🗺️ Application Architecture Map

> **Mapa Visual da Arquitetura de Aplicação**
> Diagramas interativos Mermaid conectando todos os conceitos.
>
> *Nota: Este mapa foi dividido em 3 partes para otimizar a renderização.*

**Seções:**

1. **`Core Concepts (EGO, Neural, Dual Path)`** (Esta página)
2. **[Functional Layers & Frontend](./ARCHITECTURE_MAP_LAYERS.md)**
3. **[Infrastructure & Microservices](./ARCHITECTURE_MAP_INFRA.md)**

---

## 🧠 1. EGO - Identidade do Guardian Agent

```mermaid
flowchart TB
    subgraph EGO["🧠 GUARDIAN AGENT EGO"]
        direction TB

        subgraph PERCEPTION["👁️ Percepção"]
            SCANNER["Scanner<br/>755 células"]
        end

        subgraph COGNITION["🧠 Cognição"]
            ANALYZER["Analyzer<br/>Brain"]
            ORACLE["Oracle<br/>Intuition"]
            ARBITRATOR["Arbitration<br/>Judge"]
        end

        subgraph ACTION["✋ Ação"]
            REMEDIATION["Remediation<br/>Hands"]
        end

        subgraph COORDINATION["🎼 Coordenação"]
            ORCHESTRATOR["Orchestrator<br/>Nervous System"]
        end
    end

    SCANNER --> ANALYZER
    ANALYZER --> ORACLE
    ORACLE --> ARBITRATOR
    ARBITRATOR --> REMEDIATION
    REMEDIATION -.-> SCANNER
    ORCHESTRATOR --> SCANNER
    ORCHESTRATOR --> ANALYZER
    ORCHESTRATOR --> REMEDIATION

    style PERCEPTION fill:#e3f2fd,stroke:#1565c0
    style COGNITION fill:#fff3e0,stroke:#ef6c00
    style ACTION fill:#e8f5e9,stroke:#2e7d32
    style COORDINATION fill:#fce4ec,stroke:#c2185b
```

---

## 🕸️ 2. Neural Network Architecture

```mermaid
flowchart TB
    subgraph INPUT["🔵 INPUT LAYER"]
        AWS["AWS"]
        AZURE["Azure"]
        GCP["GCP"]
        CLI["CLI"]
        API["API"]
    end

    subgraph H1["🟡 HIDDEN LAYER 1 - Processing"]
        SCAN_CELLS["Scanner Cells"]
        PARSER["Parser Cells"]
        VALIDATOR["Validator"]
    end

    subgraph H2["🟠 HIDDEN LAYER 2 - Analysis"]
        COMPLIANCE["Compliance<br/>Engine"]
        RISK["Risk<br/>Engine"]
        COST["Cost<br/>Engine"]
    end

    subgraph H3["🔴 HIDDEN LAYER 3 - Decision"]
        ORACLE_N["Oracle<br/>Predict"]
        ARBITRATOR_N["Arbitrator<br/>Decide"]
        PRIORITY["Priority<br/>Rank"]
    end

    subgraph OUTPUT["🟢 OUTPUT LAYER"]
        REPORT["Report"]
        ALERT["Alert"]
        REMED["Remediate"]
        TICKET["Ticket"]
        LEARN["Learn"]
    end

    INPUT --> H1
    H1 --> H2
    H2 --> H3
    H3 --> OUTPUT

    style INPUT fill:#e3f2fd,stroke:#1565c0
    style H1 fill:#fff9c4,stroke:#fbc02d
    style H2 fill:#ffe0b2,stroke:#ff9800
    style H3 fill:#ffcdd2,stroke:#f44336
    style OUTPUT fill:#c8e6c9,stroke:#4caf50
```

---

## ⚡ 3. Dual Path Processing

```mermaid
flowchart LR
    INPUT_DATA["📥 Input Data"]

    subgraph FAST["⚡ FAST PATH (<100ms)"]
        direction TB
        PATTERN["Pattern Matching"]
        KNOWN["Known Threats"]
        CACHE["Cached Decisions"]
    end

    subgraph SLOW["🧠 SLOW PATH (1-10s)"]
        direction TB
        DEEP["Deep Analysis"]
        UNKNOWN["Unknown Patterns"]
        NEW_DEC["New Decisions"]
    end

    INPUT_DATA --> CLASSIFIER{"Classifier"}
    CLASSIFIER -->|"Known Pattern"| FAST
    CLASSIFIER -->|"Unknown"| SLOW
    FAST --> RESPONSE["🎯 Response"]
    SLOW --> RESPONSE

    style FAST fill:#c8e6c9,stroke:#4caf50
    style SLOW fill:#fff3e0,stroke:#ef6c00
```

---

**Next:** [Functional Layers & Frontend](./ARCHITECTURE_MAP_LAYERS.md)

---

## 📊 Quick Reference

| Conceito | Diagrama | Seção |
|----------|----------|-------|
| Identidade | EGO | [1. EGO](#-1-ego---identidade-do-guardian-agent) |
| Processamento | Neural Network | [2. Neural Network](#%EF%B8%8F-2-neural-network-architecture) |
| Fast/Slow Path | Dual Path | [3. Dual Path](#-3-dual-path-processing) |
| Camadas | Functional Layers | `Part 2: Layers` |
| AI Evolution | Phases | `Part 2: AI Phases` |
| Interfaces | Frontend | `Part 2: Frontend` |
| Containers | Microservices | `Part 3: Microservices` |
| API Flow | Sequence | `Part 3: API Flow` |
| Docs Map | Connections | `Part 3: Docs Maps` |

---

*Atualizado: 2026-01-10 | Optimized for Rendering Speed 🚀*
