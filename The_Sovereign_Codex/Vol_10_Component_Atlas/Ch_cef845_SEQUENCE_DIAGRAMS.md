---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_cef845_SEQUENCE_DIAGRAMS"
original_path: "Project_Documentations/07_Components/cli/SEQUENCE_DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Sequence Diagrams

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/cli/SEQUENCE_DIAGRAMS.md`*

---

# 🖥️ CLI Go - Sequence Diagrams

> Diagramas de sequência do Guardian CLI (Go)

---

## 1. Auth Login (Device Flow)

```mermaid
sequenceDiagram
    autonumber
    participant User as User
    participant CLI as guardian-cli
    participant DeviceFlow as Device Flow Module
    participant API as Backend API
    participant Storage as Local Storage
    participant Browser as Web Browser

    User->>CLI: guardian-cli auth login
    CLI->>DeviceFlow: InitiateDeviceFlow()
    DeviceFlow->>API: POST /auth/device/authorization
    API-->>DeviceFlow: {device_code, user_code, verification_uri}

    DeviceFlow->>CLI: Display to user
    CLI->>User: "Enter code XXXX-YYYY at https://..."

    Note over User,Browser: User action
    User->>Browser: Navigate to URL
    Browser->>User: Enter code

    loop Poll every 5s (max 120s)
        DeviceFlow->>API: POST /auth/device/token
        alt Pending
            API-->>DeviceFlow: {error: "authorization_pending"}
            DeviceFlow->>DeviceFlow: Wait 5s
        else Approved
            API-->>DeviceFlow: {access_token, refresh_token, tier}
            DeviceFlow->>Storage: Save tokens to ~/.guardian/credentials
            DeviceFlow-->>CLI: Success
            CLI-->>User: "✅ Logged in as user@email.com (Pro tier)"
        else Denied/Expired
            API-->>DeviceFlow: {error: "access_denied/expired"}
            DeviceFlow-->>CLI: Failure
            CLI-->>User: "❌ Login failed"
        end
    end
```

---

## 2. Admin Supreme Revoke-All

```mermaid
sequenceDiagram
    autonumber
    participant Admin as Admin User
    participant CLI as guardian-cli
    participant Gate as Admin Gate
    participant API as Backend API
    participant Redis as Redis
    participant Audit as Audit Log

    Admin->>CLI: guardian-cli admin revoke-all --confirm
    CLI->>Gate: VerifyAdminAccess()
    Gate->>Gate: Check stored credentials
    Gate->>API: GET /auth/entitlements
    API-->>Gate: {tier: "enterprise", role: "admin"}

    alt Not admin
        Gate-->>CLI: AccessDenied
        CLI-->>Admin: "❌ Unauthorized"
    end

    Gate-->>CLI: Authorized
    CLI->>CLI: Display confirmation prompt
    Admin->>CLI: Confirm "YES"

    CLI->>API: POST /admin/revoke-all
    API->>Redis: KEYS session:*
    Redis-->>API: session_keys[]

    loop For each session
        API->>Redis: DEL session:{key}
    end

    API->>Audit: LOG {action: "REVOKE_ALL", admin_id, timestamp}
    API-->>CLI: {revoked_count: 150}
    CLI-->>Admin: "🔒 Revoked 150 sessions"
```

---

## 3. Scan Execution with Auto-Healing

```mermaid
sequenceDiagram
    autonumber
    participant User as User
    participant CLI as guardian-cli
    participant Session as Session Manager
    participant Scanner as Concurrent Scanner
    participant AWS as AWS API
    participant Healing as Auto-Healing
    participant UI as Vault-Tec UI

    User->>CLI: guardian-cli scan --account 123... --all
    CLI->>Session: GetSovereignConfig(tier)
    Session-->>CLI: aws.Config

    CLI->>Scanner: Execute(config, services)
    Scanner->>Scanner: Create goroutine pool

    par Parallel scans
        Scanner->>AWS: EC2 DescribeInstances
        AWS-->>Scanner: instances[]
    and
        Scanner->>AWS: S3 ListBuckets
        AWS-->>Scanner: buckets[]
    and
        Scanner->>AWS: IAM ListUsers
        alt Throttled
            AWS-->>Scanner: ThrottlingException
            Scanner->>Healing: HandleError(err)
            Healing->>Healing: Exponential backoff
            Healing->>AWS: Retry with delay
            AWS-->>Scanner: users[]
        else Success
            AWS-->>Scanner: users[]
        end
    end

    Scanner->>Scanner: Aggregate findings
    Scanner-->>CLI: findings[]

    CLI->>UI: RenderFindings(findings)
    UI->>UI: ASCII art generation
    UI-->>User: Vault-Tec styled output
```

---

## 4. Oracle Cost Simulation

```mermaid
sequenceDiagram
    autonumber
    participant User as User
    participant CLI as guardian-cli
    participant gRPC as gRPC Client
    participant Oracle as Matrix Oracle Server
    participant UI as UI Renderer

    User->>CLI: guardian-cli simulate --currency BRL
    CLI->>CLI: Load last scan findings

    CLI->>gRPC: CreateConnection(oracle_addr)
    gRPC->>Oracle: gRPC Handshake

    loop For each finding
        CLI->>gRPC: PredictCost(finding)
        gRPC->>Oracle: CostRequest{finding, currency}
        Oracle->>Oracle: Calculate costs
        Oracle-->>gRPC: CostPrediction{
            Note right of Oracle: remediation_cost,<br/>risk_if_unpatched,<br/>potential_savings
        }
        gRPC-->>CLI: prediction
    end

    CLI->>CLI: Aggregate predictions
    CLI->>UI: RenderOracleResults(predictions)
    UI-->>User:
    Note over User: ╔═══════════════════════════╗<br/>║ 💰 ORACLE PREDICTIONS      ║<br/>╠═══════════════════════════╣<br/>║ Remediation:  R$ 1,234.56 ║<br/>║ Risk (30d):   R$ 45,678   ║<br/>║ Savings:      R$ 44,443   ║<br/>╚═══════════════════════════╝
```

---

## 5. Dashboard TUI Flow

```mermaid
sequenceDiagram
    autonumber
    participant User as User
    participant CLI as guardian-cli
    participant TUI as Bubble Tea TUI
    participant API as Backend API
    participant WS as WebSocket

    User->>CLI: guardian-cli dashboard
    CLI->>TUI: Initialize TUI
    TUI->>TUI: Setup terminal
    TUI->>TUI: Render initial layout

    TUI->>API: GET /scans/recent
    API-->>TUI: recent_scans[]
    TUI->>TUI: Render scans panel

    TUI->>API: GET /findings/summary
    API-->>TUI: severity_counts
    TUI->>TUI: Render findings panel

    TUI->>WS: Subscribe to updates

    loop Real-time updates
        WS-->>TUI: {type: "scan_progress", data}
        TUI->>TUI: Update progress bar
    and
        WS-->>TUI: {type: "new_finding", data}
        TUI->>TUI: Flash finding in list
    end

    User->>TUI: Keypress 'q'
    TUI->>TUI: Cleanup terminal
    TUI-->>CLI: Exit
```

---

## Estrutura de Arquivos

```
src/guardian_cli_go/
├── cmd/
│   └── guardian-cli/
│       ├── main.go                  # Entry point
│       └── commands/
│           ├── auth.go              # Diagram 1
│           ├── admin.go
│           ├── admin_supreme.go     # Diagram 2
│           ├── simulate.go          # Diagram 4
│           └── scan.go              # Diagram 3
├── internal/
│   ├── auth/
│   │   ├── device_flow.go           # Diagram 1
│   │   └── admin_gate.go            # Diagram 2
│   ├── aws/
│   │   └── session_manager.go       # Diagram 3
│   ├── resilience/
│   │   └── auto_healing.go          # Diagram 3
│   ├── engine/
│   │   └── concurrent_scanner.go    # Diagram 3
│   ├── client/
│   │   └── matrix_grpc.go           # Diagram 4
│   └── ui/
│       └── renderer.go              # All diagrams
└── config/
    └── storage.go                   # Credentials storage
```
