---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_b7d256_ARCHITECTURE_DEEP_DIVE"
original_path: "Project_Documentations/18_Guardian_CLI/ARCHITECTURE_DEEP_DIVE.md"
migration_date: "2026-01-31"
---

# Architecture Deep Dive

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/ARCHITECTURE_DEEP_DIVE.md`*

---

# 🦅 Guardian CLI v4.1 - Architecture Deep Dive

> **Version**: 4.1 (Sovereign Edition)
> **Stack**: Go 1.24, Bubble Tea, Cobra, Mongo Driver, Redis Client
> **Focus**: Nervous System, Sovereign Data, & TUI

---

## 🏗️ High-Level Architecture

The Guardian CLI is not just a script runner; it is a **Sovereign Node** in the security mesh. It operates as a monolithic binary with a decentralized internal architecture, connected via the **Matrix Nervous System**.

### System Context Diagram

![Guardian System Architecture](images/system_context.png)

```mermaid
graph TD
    User((👮 User))

    subgraph "Guardian CLI (Go)"
        TUI["🖥️ TUI (Bubble Tea)"]
        CMD["⚙️ Command Layer (Cobra)"]
        Matrix["🧠 Matrix (Event Bus)"]
        Engine["🛡️ Execution Engine"]
        Gov["📜 Governance (Decrees)"]
        Auth["🔑 Gatekeeper (Identity)"]
    end

    subgraph "Infrastructure"
        AWS["☁️ AWS Cloud"]
        GCP["☁️ GCP (Thoth)"]
    end

    subgraph "Sovereign Layer"
        Mongo[("🗄️ MongoDB\n(Findings/Decrees)")]
        Redis[("⚡ Redis\n(Session Cache)")]
        API["📡 Guardian API\n(Python Gateway)"]
    end

    User -->|Interaction| TUI
    TUI -->|Commands| CMD
    CMD -->|Triggers| Engine

    Engine -->|Events| Matrix
    Matrix -->|Updates| TUI

    Engine -->|Scans| AWS
    Engine -->|Simulates| GCP

    Engine -->|Read/Write| Mongo
    Engine -->|Check Policy| Gov
    Gov -->|Fetch| Mongo

    Auth -->|Cache Session| Redis
    CMD -->|Sync| API
```

---

## 🧠 The Matrix Nervous System

The **Matrix** (`internal/matrix`) is the Central Nervous System of the CLI. Unlike traditional logging, the Matrix broadcasts **Events** (Impulses) that any component can subscribe to. This allows the TUI to be reactive without tight coupling to the business logic.

- **Type**: In-Memory Event Bus (Go Channels & Mutexes).
- **Pattern**: Publish-Subscribe (Pub/Sub).
- **Components**: `Pulse` (Heartbeat), `Senses` (Scanners), `Reflexes` (UI Updates).

### Event Flow Sequence

![Matrix Nervous System](images/matrix_nervous.png)

```mermaid
sequenceDiagram
    participant User
    participant CMD as Command Layer
    participant Matrix as 🧠 Matrix
    participant Engine as Execution Engine
    participant TUI as 🖥️ TUI

    User->>CMD: guardian scan
    CMD->>Matrix: Publish(SCAN_START)
    Matrix->>TUI: Update Status: "Initializing..."

    CMD->>Engine: StartScan()
    activate Engine

    loop Every Resource
        Engine->>Engine: Scan Resource (EC2/S3)
        Engine->>Matrix: Publish(THREAT_DETECTED, "High Risk")
        Matrix->>TUI: Update Stats: +1 Critical Finding
    end

    Engine->>Matrix: Publish(SCAN_COMPLETE)
    deactivate Engine

    Matrix->>TUI: Render Final Report Table
    TUI->>User: Display Results
```

---

## 💾 Sovereign Data Persistence

The CLI communicates directly with the **Sovereign Data Layer** (MongoDB) to enforce Decrees (Compliance Rules) and store Findings. It does not rely on the Python API for critical path operations, ensuring **Sovereignty**.

### Data Access Layer (`internal/mongodb`)

```mermaid
classDiagram
    class Client {
        +Connect(ctx)
        +Disconnect(ctx)
        +DemoDB() *mongo.Database
        +AgentDB() *mongo.Database
    }

    class Config {
        +URI string
        +DatabaseDemo string
        +DatabaseAgent string
    }

    class FindingRepository {
        +Save(finding)
        +GetBySeverity(sev)
    }

    class DecreeRepository {
        +GetActiveDecrees()
        +Validate(resource)
    }

    Client *-- Config : uses
    Client "1" -- "1" FindingRepository : provides connection
    Client "1" -- "1" DecreeRepository : provides connection
```

- **Databases**:
  - `guardian_demo`: User context, identity, organization data.
  - `guardian_agent`: Operational data, findings, scan history.
- **Connection**: Handles reconnection, timeouts, and connection pooling automatically.

---

## 🔑 Gatekeeper & Identity

Authentication is handled by the **Gatekeeper** (`internal/auth`), which interfaces with **Redis** to cache session tokens. This ensures `guardian-cli` feels "snappy" without re-authenticating against the API for every command.

```mermaid
flowchart LR
    CMD[Command] --> Auth[Gatekeeper]
    Auth -->|Check Cache| Redis[("⚡ Redis")]

    subgraph Logic
    direction TB
    Valid?{Valid Token?}
    end

    Redis --> Valid?
    Valid? -->|Yes| Proceed[Execute Command]
    Valid? -->|No| Login[Trigger Login Flow]
    Login --> API["📡 Guardian API"]
    API -->|JWT| Redis
```

---

## 🌐 External API Communication

For orchestration and heavy lifting (like generating PDF reports or triggering extensive background jobs), the CLI talks to the **Guardian API**.

- **Client**: `internal/api/client.go`
- **Protocol**: REST / JSON over HTTP.
- **Components**: `Dashboard`, `Isis` (Simulation), `Compliance`.

```go
// Example Interface
type GuardianClient interface {
    GetComplianceSummary(ctx context.Context) (*Summary, error)
    TriggerSimulation(ctx context.Context, scenarioID string) (*Session, error)
}
```

---

## 📁 Directory Structure Mapping

| Path                   | Component          | Description                              |
| :--------------------- | :----------------- | :--------------------------------------- |
| `cmd/`                 | **Cobra**          | Command definitions (root, scan, pulse). |
| `internal/matrix/`     | **Nervous System** | Event definitions, Pub/Sub service.      |
| `internal/mongodb/`    | **Persistence**    | MongoDB driver wrapper and repositories. |
| `internal/tui/`        | **Presentation**   | Bubble Tea models and views.             |
| `internal/governance/` | **Logic**          | Decree enforcement engine.               |
| `internal/aws/`        | **Scanner**        | AWS SDK v2 clients and logic.            |
| `internal/api/`        | **Client**         | HTTP client for Guardian API.            |
| `config/`              | **Configuration**  | Viper/YAML config loading.               |

---

> **Note**: This architecture ensures the Guardian CLI is **Resilient** (Direct DB access), **Reactive** (Matrix/TUI), and **Sovereign** (Local execution focus).

---

## ⚡ Feature Entitlement Matrix (The Gatekeeper)

Access to capabilities is governed by the **Sovereign Tier System** (`internal/auth/features.go`). The `FeatureManager` acts as the enforcer at runtime.

### 🏛️ Tier Hierarchy

![Tier Hierarchy](images/tier_hierarchy.png)

| Tier        | Code Name   | Realm      | Symbol | Description                       | Price (Monthly) |
| :---------- | :---------- | :--------- | :----- | :-------------------------------- | :-------------- |
| **DEMO**    | _Initiate_  | **Isis**   | 🌙     | Dream World Simulation (Sandbox)  | $0.00           |
| **PRO**     | _Guardian_  | **Osiris** | ⚖️     | Real AWS (Single Account)         | $9.99           |
| **PREMIUM** | _Watcher_   | **Horus**  | 👁️     | Multi-Account + Auto-Remediation  | $29.99          |
| **ULTRA**   | _Oracle_    | **Ra**     | ☀️     | Predictive AI + Cost Optimization | $99.99          |
| **ENT**     | _Sovereign_ | **Maat**   | ⚡     | Full Compliance + White-Label     | $399.99         |

### 🛠️ Feature Breakdown

Each Tier inherits all features from the levels below it.

```mermaid
graph TD
    Demo[🌙 DEMO / Isis]
    Pro[⚖️ PRO / Osiris]
    Prem[👁️ PREMIUM / Horus]
    Ultra[☀️ ULTRA / Ra]
    Ent[⚡ ENTERPRISE / Maat]

    Demo -->|Simulated Scans| Pro
    Pro -->|Real AWS Read| Prem
    Prem -->|Auto-Fix & Multi-Account| Ultra
    Ultra -->|AI Prediction| Ent
    Ent -->|Audit & SSO| GodMode((👑 GOD MODE))
```

#### Detailed Capabilities

| Feature Key             | Description                        | 🌙  | ⚖️  | 👁️  | ☀️  | ⚡  |
| :---------------------- | :--------------------------------- | :-: | :-: | :-: | :-: | :-: |
| `mock_engine_active`    | **Isis Mirror World** (Simulation) | ✅  | ✅  | ✅  | ✅  | ✅  |
| `aws_read_access`       | **Real AWS Scanning**              | ❌  | ✅  | ✅  | ✅  | ✅  |
| `manual_remediation`    | **Interactive Fix** (`fix id`)     | ❌  | ✅  | ✅  | ✅  | ✅  |
| `ai_recommendations`    | **LLM Insights** (Basic)           | ❌  | ✅  | ✅  | ✅  | ✅  |
| `auto_remediation`      | **Bulk Enforcement** (`--enforce`) | ❌  | ❌  | ✅  | ✅  | ✅  |
| `multi_account_support` | **Organization Scan** (Multi-Acct) | ❌  | ❌  | ✅  | ✅  | ✅  |
| `cost_prediction_ai`    | **Cost Forecasting**               | ❌  | ❌  | ❌  | ✅  | ✅  |
| `ai_predictive`         | **Attack Prediction**              | ❌  | ❌  | ❌  | ✅  | ✅  |
| `audit_logs_immutable`  | **Forensic Audit Trails**          | ❌  | ❌  | ❌  | ❌  | ✅  |
| `sso_integration`       | **SAML/OIDC Login**                | ❌  | ❌  | ❌  | ❌  | ✅  |

---

## 🖥️ User Experience & Modal Architecture

The Guardian CLI v4.1 is polymorphic, offering three distinct interaction modes suited for different user personas.

### 1. The Trinity Modes

```mermaid
graph TD
    Entry((🚀 guardian))

    CLI[("💻 CLI Mode\n(Scriptable)")]
    Shell[("🐚 Shell Mode\n(Interactive)")]
    TUI[("📊 TUI Mode\n(Visual)")]

    Entry -->|scan/auth/fix| CLI
    Entry -->|shell| Shell
    Entry -->|pulse/dashboard| TUI

    CLI -->|Exit 0/1| Automation[CI/CD Pipelines]
    Shell -->|Sessions| Analyst[Human Analyst]
    TUI -->|Real-time| Ops[NOC/SOC Operator]
```

### 2. Emulated Shell Environment (`guardian shell`)

A persistent **Read-Eval-Print Loop (REPL)** (`cmd/guardian-cli/shell_cmd.go`) that maintains session state.

- **Features**:
  - `readline` Integration: History (`~/.guardian_history`), Auto-complete (Tab).
  - **Context Awareness**: Remembers active Account/Region/Tier.
  - **Dynamic Prompt**: `guardian | Osiris >` shows current realm.

```mermaid
sequenceDiagram
    participant User
    participant REPL as Shell Loop
    participant Dispatch as Command Dispatcher
    participant Agent as Agent Logic

    User->>REPL: "scan ec2"
    REPL->>Dispatch: Parse & Validate
    Dispatch->>Agent: Execute Tool(Scan, EC2)
    Agent-->>Dispatch: Finding[]
    Dispatch-->>REPL: Render Table
    REPL-->>User: Show Prompt
```

### 3. Agent Modalities (`internal/agent`)

![Agent Modalities](images/agent_modalities.png)

Within the Shell, the **Agent** is not just a tool runner—it possesses specific **Modalities** (Skill Sets) defined in `interactive_help.go`.

| Modality          | Focus           | Key Tools                     | Trigger              |
| :---------------- | :-------------- | :---------------------------- | :------------------- |
| **Identity**      | IAM & Access    | `IAM List`, `Auth Check`      | "Who has access?"    |
| **Security**      | Vulnerabilities | `Scan`, `Check Connectivity`  | "Is it safe?"        |
| **Ops**           | Infrastructure  | `Deploy`, `Simulate`, `Admin` | "deploy this"        |
| **Governance**    | Compliance      | `Decree Check`, `Policy`      | "Is this compliant?" |
| **Observability** | Monitoring      | `Logs`, `Topology`            | "Show me logs"       |

```mermaid
mindmap
  root((🤖 Guardian Agent))
    Identity
      IAM User Audit
      Role Analysis
    Security
      Vulnerability Scan
      Network Reachability
    Ops
      Resource Wiping
      Simulation (Isis)
    Governance
      Decree Enforcement
      Audit Logs
    Observability
      Logs
      Topology
```

#### 🛡️ Modality Architectures (Tier-Adaptive)

The Agent behaves differently depending on the active Tier.

##### 1. Identity Modality (Access Control)

> **Trigger**: Who has access?

```mermaid
sequenceDiagram
    participant User
    participant Agent
    participant GK as Gatekeeper
    participant AWS as AWS IAM
    participant Mock as Mock Identity

    User->>Agent: "List IAM Users"
    Agent->>GK: Check Tier

    alt is DEMO (Isis)
        GK-->>Agent: Use Mock
        Agent->>Mock: GetMockUsers()
        Mock-->>Agent: ["Alice (Mock)", "Bob (Mock)"]
    else is PRO/ENT (Osiris+)
        GK-->>Agent: Use Real AWS
        Agent->>AWS: ListUsers()
        AWS-->>Agent: ["villeneuve-admin", "ci-cd-bot"]
    end

    Agent-->>User: Render Identity Table
```

##### 2. Security Modality (Vulnerability Scanning)

> **Trigger**: Run a scan

```mermaid
flowchart TD
    Start(User: 'scan ec2') --> GK{Tier Check}

    GK -->|DEMO| Mock[Load Mock Findings\n(Isis Mirror DB)]
    GK -->|PRO| Real[AWS DescribeInstances]
    GK -->|ENT| Setup[Setup Audit Context]

    Real --> Anal[Analyze Misconfigs]
    Setup --> Real

    Mock --> Report
    Anal --> Report[Generate Report]

    Report --> Remed{Auto-Fix?}
    Remed -->|No| End((Done))
    Remed -->|Yes| CheckTier{Tier >= PREMIUM?}

    CheckTier -->|No| Deny[⛔ Block: Upgrade Suggested]
    CheckTier -->|Yes| Fix[Execute Remediation]
```

##### 3. Ops Modality (Remediation & Action)

> **Trigger**: Fix this issue

```mermaid
sequenceDiagram
    participant User
    participant Ops as Ops Agent
    participant Decrees
    participant Infra

    User->>Ops: "Fix Issue #123 (Public S3)"
    Ops->>Decrees: Check 'Block Public Access' Decree

    alt is DEMO
        Ops-->>User: "✨ [SIMULATION] Bucket secured (Score +10)"
    else is PRO (Manual)
        Ops->>Infra: s3:PutPublicAccessBlock
        Infra-->>Ops: Success
        Ops-->>User: "✅ Resource patched successfully"
    else is ENT (Automated)
        Ops->>Ops: Check Change Request (CR)
        Ops->>Infra: Batch Fix (Multiple Buckets)
        Ops->>Log: Write Immutable Audit Log
    end
```

##### 4. Governance Modality (Decree Enforcement)

> **Trigger**: Check compliance

```mermaid
graph LR
    User[User] -->|Check Decrees| Gov[Governance Engine]

    Gov -->|Fetch| DB[(MongoDB)]

    subgraph "Decree Logic"
        DB -->|Load| Rules[Active Decrees]
        Rules -->|Filter| Mock{Is Mock?}
    end

    Mock -->|Yes| Sim[Simulate Compliance]
    Mock -->|No| Real[Eval Real Resources]

    Sim --> Score[Calc Score]
    Real --> Score

    Score --> TUI[Display Compliance Dashboard]
```

##### 5. Observability Modality

> **Trigger**: Show topology

```mermaid
graph TD
    User -->|Request| Obs[Observability Agent]

    Obs -->|Tier=DEMO| Static[Static Graph (Demo Data)]
    Obs -->|Tier=PRO+| Dynamic[Live AWS Topology]

    Dynamic -->|Fetch| EC2[EC2 Nodes]
    Dynamic -->|Fetch| RDS[RDS Nodes]
    Dynamic -->|Fetch| SG[Security Groups]

    EC2 --> Graph
    RDS --> Graph
    SG --> Graph


---

## ✅ Verification & Compliance

This architecture has been verified against the **User Journeys** (`1f607033.../USER_JOURNEYS.md`).

### Journey Alignment

| Journey | Mode | Compliance Check | Code Path |
| :--- | :--- | :--- | :--- |
| **Isis Init** | Simulation | ✅ Verified | `main.go` -> `identity.Tier(Demo)` -> `IsisScanner` |
| **Ascension** | Upgrade | ✅ Verified | `cmd/ascend` -> `PaymentGW` -> `db.UpdateTier` |
| **Osiris** | Read-Only | ✅ Verified | `cmd/scan` -> `Gatekeeper` -> `RealAWS.ReadOnly` |
| **Horus** | Write | ✅ Verified | `cmd/fix` -> `Gatekeeper` -> `RealAWS.Write` |

### Architectural Adherence rules
1.  **Rule 21 (Modularity)**: `internal/agent` separates Logic from UX.
2.  **Sovereignty**: `internal/mongodb` connects directly, bypassing API for critical ops.
3.  **Resilience**: `internal/matrix` ensures TUI doesn't freeze during heavy scans.
```

### 4. Visual Command Center (TUI)

Powered by **Bubble Tea**, the TUI (`cmd/guardian-cli/dashboard_cmd.go`) offers real-time visualization.

- **Pulse**: Neural activity monitor.
- **Dashboard**: Compliance scores and finding trends.
- **Interactive Tables**: navigate findings with keyboard/mouse.
