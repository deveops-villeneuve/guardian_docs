---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_9f6306_FRONTEND_EGO"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/FRONTEND_EGO.md"
migration_date: "2026-01-31"
---

# Frontend Ego

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/FRONTEND_EGO.md`*

---

# 🎭 Frontend EGO - Identidade e Rede de Componentes

> **O "EU" do Frontend - Componentes e Como Eles Se Comunicam**

Este documento define a identidade do frontend, seus componentes e a rede neural de comunicação entre eles.

---

## 🌟 O EGO do Frontend

```
┌─────────────────────────────────────────────────────────────┐
│                     FRONTEND EGO                             │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│           ┌─────────────────────────────┐                   │
│           │      USER EXPERIENCE        │                   │
│           │   (A Face para o Mundo)     │                   │
│           └──────────────┬──────────────┘                   │
│                          │                                   │
│     ┌────────────────────┼────────────────────┐             │
│     │                    │                    │             │
│     ▼                    ▼                    ▼             │
│ ┌─────────┐       ┌───────────┐       ┌───────────┐        │
│ │  🌐 WEB │       │  💻 CLI   │       │  🤖 BOT   │        │
│ │ (Visual)│       │(Terminal) │       │  (Chat)   │        │
│ └────┬────┘       └─────┬─────┘       └─────┬─────┘        │
│      │                  │                   │               │
│      └──────────────────┼───────────────────┘               │
│                         ▼                                    │
│              ┌─────────────────────┐                        │
│              │   🔌 API CLIENT     │                        │
│              │  (Sistema Nervoso)  │                        │
│              └─────────────────────┘                        │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🌐 Web Dashboard - Componentes

### Rede de Componentes

```mermaid
flowchart TB
    subgraph APP["🌐 React App"]
        direction TB

        subgraph LAYOUT["Layout Layer"]
            HEADER["Header"]
            SIDEBAR["Sidebar"]
            MAIN["Main Content"]
            FOOTER["Footer"]
        end

        subgraph PAGES["Page Components"]
            DASH_PAGE["DashboardPage"]
            SCAN_PAGE["ScanPage"]
            FIND_PAGE["FindingsPage"]
            DETAIL_PAGE["DetailPage"]
            SETTINGS["SettingsPage"]
        end

        subgraph WIDGETS["Widget Components"]
            SCORE["SecurityScore"]
            CHART["SeverityChart"]
            TREND["TrendGraph"]
            TABLE["FindingsTable"]
            CARD["FindingCard"]
        end

        subgraph CORE["Core Components"]
            BUTTON["Button"]
            INPUT["Input"]
            MODAL["Modal"]
            TOAST["Toast"]
            SPINNER["Spinner"]
        end
    end

    HEADER --> PAGES
    SIDEBAR --> PAGES
    MAIN --> PAGES

    DASH_PAGE --> SCORE
    DASH_PAGE --> CHART
    DASH_PAGE --> TREND
    FIND_PAGE --> TABLE
    DETAIL_PAGE --> CARD

    WIDGETS --> CORE

    style LAYOUT fill:#e3f2fd,stroke:#1565c0
    style PAGES fill:#e8f5e9,stroke:#2e7d32
    style WIDGETS fill:#fff3e0,stroke:#ef6c00
    style CORE fill:#fce4ec,stroke:#c2185b
```

### Hierarquia de Componentes

```
src/
├── App.tsx                     # Root component
├── components/
│   ├── layout/                 # 🏗️ Layout Layer
│   │   ├── Header.tsx          # Navigation, user menu
│   │   ├── Sidebar.tsx         # Menu lateral
│   │   ├── MainContent.tsx     # Content wrapper
│   │   └── Footer.tsx          # Status bar
│   │
│   ├── pages/                  # 📄 Page Components
│   │   ├── Dashboard/
│   │   │   ├── DashboardPage.tsx
│   │   │   └── index.ts
│   │   ├── Scan/
│   │   │   ├── ScanPage.tsx
│   │   │   └── ScanProgress.tsx
│   │   ├── Findings/
│   │   │   ├── FindingsPage.tsx
│   │   │   └── FindingDetail.tsx
│   │   └── Settings/
│   │       └── SettingsPage.tsx
│   │
│   ├── widgets/                # 📊 Widget Components
│   │   ├── SecurityScore.tsx   # Gauge component
│   │   ├── SeverityChart.tsx   # Donut chart
│   │   ├── TrendGraph.tsx      # Line chart
│   │   ├── FindingsTable.tsx   # Data table
│   │   └── FindingCard.tsx     # Detail card
│   │
│   └── ui/                     # 🎨 Core Components
│       ├── Button.tsx          # Action buttons
│       ├── Input.tsx           # Form inputs
│       ├── Modal.tsx           # Dialog windows
│       ├── Toast.tsx           # Notifications
│       └── Spinner.tsx         # Loading states
│
├── hooks/                      # 🪝 Custom Hooks
│   ├── useScan.ts              # Scan state
│   ├── useFindings.ts          # Findings data
│   ├── useAuth.ts              # Authentication
│   └── useWebSocket.ts         # Real-time updates
│
├── services/                   # 🔌 API Services
│   ├── api.ts                  # Axios client
│   ├── scanService.ts          # Scan endpoints
│   ├── findingsService.ts      # Findings endpoints
│   └── authService.ts          # Auth endpoints
│
└── store/                      # 📦 State Management
    ├── index.ts                # Store config
    ├── authSlice.ts            # Auth state
    ├── scanSlice.ts            # Scan state
    └── findingsSlice.ts        # Findings state
```

### Fluxo de Dados Web

```mermaid
sequenceDiagram
    participant U as User
    participant C as Component
    participant H as Hook
    participant S as Service
    participant API as Backend API
    participant ST as Store

    U->>C: Click "Start Scan"
    C->>H: useScan.startScan()
    H->>S: scanService.start()
    S->>API: POST /api/scan
    API-->>S: { scanId: "123" }
    S-->>H: Response
    H->>ST: dispatch(scanStarted)
    ST-->>C: State update
    C-->>U: Show progress
```

---

## 💻 CLI - Componentes

### Rede de Componentes

```mermaid
flowchart TB
    subgraph CLI["💻 Guardian CLI (Go)"]
        direction TB

        subgraph ENTRY["Entry Layer"]
            MAIN["main.go"]
            ROOT_CMD["rootCmd"]
        end

        subgraph COMMANDS["Command Layer"]
            SCAN_CMD["scanCmd"]
            FINDINGS_CMD["findingsCmd"]
            REMEDIATE_CMD["remediateCmd"]
            CONFIG_CMD["configCmd"]
        end

        subgraph UI_LAYER["UI Layer"]
            TUI["TUI Screen"]
            PROGRESS["ProgressBar"]
            SPINNER["Spinner"]
            TABLE["TableView"]
            PROMPT["Prompt"]
        end

        subgraph INTERNAL["Internal Layer"]
            CLIENT["API Client"]
            CONFIG["Config Manager"]
            AUTH["Auth Manager"]
        end
    end

    MAIN --> ROOT_CMD
    ROOT_CMD --> COMMANDS
    COMMANDS --> UI_LAYER
    COMMANDS --> INTERNAL

    style ENTRY fill:#e3f2fd,stroke:#1565c0
    style COMMANDS fill:#e8f5e9,stroke:#2e7d32
    style UI_LAYER fill:#fff3e0,stroke:#ef6c00
    style INTERNAL fill:#fce4ec,stroke:#c2185b
```

### Hierarquia de Componentes

```
src/guardian_cli_go/
├── cmd/guardian-cli/
│   └── main.go                 # 🚀 Entry point
│
├── internal/
│   ├── cmd/                    # 📋 Command Layer
│   │   ├── root.go             # Root command
│   │   ├── scan.go             # Scan command
│   │   ├── findings.go         # Findings command
│   │   ├── remediate.go        # Remediate command
│   │   └── config.go           # Config command
│   │
│   ├── ui/                     # 🎨 UI Layer
│   │   ├── tui.go              # Bubble Tea TUI
│   │   ├── progress.go         # Progress bars
│   │   ├── spinner.go          # Loading spinner
│   │   ├── table.go            # Rich tables
│   │   └── prompt.go           # User input
│   │
│   ├── client/                 # 🔌 API Client
│   │   ├── client.go           # HTTP client
│   │   ├── scan.go             # Scan API
│   │   └── findings.go         # Findings API
│   │
│   ├── config/                 # ⚙️ Configuration
│   │   ├── config.go           # Config manager
│   │   └── credentials.go      # Credential store
│   │
│   └── auth/                   # 🔐 Authentication
│       ├── auth.go             # Auth manager
│       └── device_flow.go      # Device flow
│
└── pkg/                        # 📦 Public Packages
    ├── grpc/                   # gRPC client
    └── scanners/               # Scanner interface
```

### Fluxo de Dados CLI

```mermaid
sequenceDiagram
    participant U as User
    participant CMD as Command
    participant UI as UI Layer
    participant C as Client
    participant API as Backend

    U->>CMD: guardian scan --all
    CMD->>UI: Show spinner
    CMD->>C: client.StartScan()
    C->>API: POST /api/scan

    loop Polling
        C->>API: GET /api/scan/{id}/status
        API-->>C: { progress: 50% }
        C->>UI: Update progress bar
    end

    API-->>C: { status: "complete" }
    C->>UI: Show results table
    UI-->>U: Display findings
```

---

## 🤖 Telegram Bot - Componentes

### Rede de Componentes

```mermaid
flowchart TB
    subgraph BOT["🤖 Guardian Bot"]
        direction TB

        subgraph HANDLERS["Handler Layer"]
            START["StartHandler"]
            SCAN["ScanHandler"]
            ALERT["AlertHandler"]
            SETTINGS["SettingsHandler"]
        end

        subgraph KEYBOARDS["Keyboard Layer"]
            MAIN_KB["MainKeyboard"]
            INLINE["InlineKeyboards"]
            ACTION["ActionButtons"]
        end

        subgraph MESSAGES["Message Layer"]
            FORMATTER["MessageFormatter"]
            CARDS["AlertCard"]
            SUMMARY["SummaryCard"]
        end

        subgraph CORE["Core Layer"]
            DISPATCHER["Dispatcher"]
            SESSION["SessionManager"]
            NOTIFIER["Notifier"]
        end
    end

    HANDLERS --> KEYBOARDS
    HANDLERS --> MESSAGES
    HANDLERS --> CORE
    KEYBOARDS --> CORE
    MESSAGES --> CORE

    style HANDLERS fill:#e3f2fd,stroke:#1565c0
    style KEYBOARDS fill:#e8f5e9,stroke:#2e7d32
    style MESSAGES fill:#fff3e0,stroke:#ef6c00
    style CORE fill:#fce4ec,stroke:#c2185b
```

### Hierarquia de Componentes

```
src/bot/
├── main.py                     # 🚀 Entry point
│
├── handlers/                   # 📋 Handler Layer
│   ├── start.py                # /start command
│   ├── scan.py                 # /scan command
│   ├── alerts.py               # Alert settings
│   └── settings.py             # User settings
│
├── keyboards/                  # ⌨️ Keyboard Layer
│   ├── main.py                 # Main menu
│   ├── inline.py               # Inline keyboards
│   └── actions.py              # Action buttons
│
├── messages/                   # 💬 Message Layer
│   ├── formatter.py            # Markdown formatter
│   ├── cards.py                # Alert cards
│   └── summary.py              # Summary cards
│
├── core/                       # ⚙️ Core Layer
│   ├── dispatcher.py           # Update dispatcher
│   ├── session.py              # Session manager
│   └── notifier.py             # Push notifications
│
└── services/                   # 🔌 API Services
    ├── api.py                  # Backend client
    └── cache.py                # Redis cache
```

### Fluxo de Dados Bot

```mermaid
sequenceDiagram
    participant T as Telegram
    participant D as Dispatcher
    participant H as Handler
    participant K as Keyboards
    participant M as Messages
    participant API as Backend

    T->>D: New message: /scan
    D->>H: Route to ScanHandler
    H->>API: POST /api/scan
    API-->>H: { scanId: "123" }
    H->>M: Format progress message
    M-->>H: Formatted text
    H->>K: Create inline keyboard
    K-->>H: Keyboard markup
    H->>T: Send message + keyboard

    Note over T,API: Real-time updates via webhook

    API->>H: Webhook: scan_complete
    H->>M: Format results card
    H->>K: Create action buttons
    H->>T: Send alert card
```

---

## 🔄 Rede de Comunicação Entre Frontends

```mermaid
flowchart TB
    subgraph FRONTENDS["🖥️ Frontend Interfaces"]
        WEB["🌐 Web Dashboard"]
        CLI["💻 CLI"]
        BOT["🤖 Telegram Bot"]
    end

    subgraph SHARED["🔗 Shared Services"]
        API_CLIENT["API Client"]
        AUTH_SERVICE["Auth Service"]
        CACHE["Cache Layer"]
        WEBSOCKET["WebSocket"]
    end

    subgraph BACKEND["🔌 Backend"]
        GATEWAY["API Gateway"]
        SERVICES["Microservices"]
    end

    WEB -->|"REST/WS"| API_CLIENT
    CLI -->|"gRPC/REST"| API_CLIENT
    BOT -->|"REST"| API_CLIENT

    API_CLIENT --> AUTH_SERVICE
    API_CLIENT --> CACHE
    WEB --> WEBSOCKET

    API_CLIENT --> GATEWAY
    WEBSOCKET --> GATEWAY
    GATEWAY --> SERVICES

    style FRONTENDS fill:#e3f2fd,stroke:#1565c0
    style SHARED fill:#e8f5e9,stroke:#2e7d32
    style BACKEND fill:#fff9c4,stroke:#fbc02d
```

---

## 📊 Matriz de Componentes por Interface

| Camada | Web | CLI | Bot |
|--------|-----|-----|-----|
| **Entry** | App.tsx | main.go | main.py |
| **Routing** | React Router | Cobra | Dispatcher |
| **Pages/Cmds** | Pages/ | cmd/ | handlers/ |
| **Widgets** | widgets/ | ui/ | messages/ |
| **Core UI** | ui/ | lipgloss | keyboards/ |
| **API Client** | services/ | client/ | services/ |
| **State** | Redux | Config | Session |
| **Auth** | useAuth | device_flow | session |

---

## 🧠 Comunicação Neural

```
┌─────────────────────────────────────────────────────────────┐
│                   NEURAL COMMUNICATION                       │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  USER INPUT                                                  │
│      ↓                                                       │
│  ┌─────────────────────────────────────────────────────┐    │
│  │  PRESENTATION LAYER (Components)                    │    │
│  │  ─────────────────────────────────                  │    │
│  │  Recebe input, renderiza UI                         │    │
│  └─────────────────────────────────────────────────────┘    │
│      ↓                                                       │
│  ┌─────────────────────────────────────────────────────┐    │
│  │  STATE LAYER (Store/Config/Session)                 │    │
│  │  ───────────────────────────────────                │    │
│  │  Gerencia estado local                              │    │
│  └─────────────────────────────────────────────────────┘    │
│      ↓                                                       │
│  ┌─────────────────────────────────────────────────────┐    │
│  │  SERVICE LAYER (API Client)                         │    │
│  │  ───────────────────────────                        │    │
│  │  Comunica com backend                               │    │
│  └─────────────────────────────────────────────────────┘    │
│      ↓                                                       │
│  BACKEND API                                                 │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔗 Referências

- [FRONTEND_ARCHITECTURE.md](./FRONTEND_ARCHITECTURE.md)
- [FRONTEND_JOURNEY.md](./FRONTEND_JOURNEY.md)
- `APPLICATION_EGO.md`

---

*Atualizado: 2026-01-02 | Release 06*
