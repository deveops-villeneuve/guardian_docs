---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_c91259_00_GUARDIAN_CLI_LAYERS"
original_path: "Project_Documentations/15_Knowledge/NotebookLM/00_GUARDIAN_CLI_LAYERS.md"
migration_date: "2026-01-31"
---

# 00 Guardian Cli Layers

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/15_Knowledge/NotebookLM/00_GUARDIAN_CLI_LAYERS.md`*

---

# Guardian CLI Layers - Consolidated Diagrams
>
> **Context**: High-density reference for "NotebookLM" knowledge base.
> **Scope**: All architectural layers of `guardian_cli_go`.

## 1. Interaction Layer (TUI/CLI)

### Component: `cmd/guardian-cli` & `internal/tui`

```mermaid
graph TD
    User((User))
    
    subgraph "Layer 1: Interaction"
        Shell[Shell Mode]
        CLI[One-Shot CLI]
        TUI[Interactive TUI]
    end

    User -->|'guardian shell'| Shell
    User -->|'guardian scan'| CLI
    User -->|'guardian pulse'| TUI

    Shell -->|Readline| Agent[Agent Logic]
    CLI -->|Cobra| Agent
    TUI -->|Bubble Tea| Matrix[Matrix Bus]
    
    Agent -->|Publish| Matrix
    Matrix -->|Subscribe| TUI
```

## 2. Nervous System Layer (Matrix)

### Component: `internal/matrix`

```mermaid
sequenceDiagram
    participant Source as Agent/Scanner
    participant Matrix as Event Bus
    participant TUI as TUI Renderer
    participant Log as Audit Logger (Ent)

    Source->>Matrix: Publish(Event)
    par Reflexes
        Matrix->>TUI: Update Model
    and Audit
        Matrix->>Log: Persist Event
    end
```

## 3. Governance Layer (Decrees)

### Component: `internal/governance` & `internal/auth`

```mermaid
flowchart LR
    Request(Command) --> Gate[Gatekeeper Middleware]
    
    Gate -->|Auth| Redis[(Redis Cache)]
    Redis -->|Token| Gate
    
    Gate -->|Authorize| Tier{Tier Check}
    
    Tier -->|Demo| Isis[Isis Sandbox]
    Tier -->|Pro| Osiris[Real AWS]
    Tier -->|Ent| Maat[Compliance Engine]
    
    Maat -->|Enforce| Decrees[(MongoDB Decrees)]
    Decrees -->|Rules| Maat
```

## 4. Execution Layer (Scanners)

### Component: `internal/aws` & `internal/isis`

```mermaid
classDiagram
    class Scanner {
        <<Interface>>
        +Scan() Results
    }
    
    class AWSScanner {
        +EC2()
        +S3()
    }
    
    class IsisScanner {
        +MockEC2()
        +MockS3()
    }
    
    class CompositeScanner {
        +Register(Scanner)
        +RunAll()
    }
    
    Scanner <|.. AWSScanner : Implements
    Scanner <|.. IsisScanner : Implements
    Scanner <|.. CompositeScanner : Composes
```

## 5. Data Layer (Sovereign Storage)

### Component: `internal/mongodb`

```mermaid
erDiagram
    TENANT ||--o{ USER : contains
    USER ||--o{ SESSION : has
    USER ||--o{ SCAN_HISTORY : owns
    
    SCAN_HISTORY ||--|{ FINDING : contains
    FINDING }|--|| RESOURCE : references
    
    RESOURCE }|--|| DECREE : violates
    
    TENANT {
        string org_id
        string tier
    }
    FINDING {
        string severity
        string description
        boolean remediated
    }
```
