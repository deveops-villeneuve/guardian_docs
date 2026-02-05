---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_6f78b1_FRONTEND_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/FRONTEND_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Frontend Architecture

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/FRONTEND_ARCHITECTURE.md`*

---

# 🖥️ Frontend Architecture

> **Arquitetura de Interface do Guardian Agent**

Este documento define a arquitetura das interfaces de usuário: Web Dashboard, CLI e Telegram Bot.

---

## 🌐 Visão Geral: Multiple Frontends

```
┌─────────────────────────────────────────────────────────────┐
│                   FRONTEND ECOSYSTEM                         │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐          │
│  │  🌐 WEB     │  │  💻 CLI     │  │  🤖 BOT     │          │
│  │  Dashboard  │  │  Terminal   │  │  Telegram   │          │
│  ├─────────────┤  ├─────────────┤  ├─────────────┤          │
│  │ React/Vite  │  │ Go + Python │  │ Python      │          │
│  │ Lucide Icons│  │ TUI/ANSI    │  │ aiogram     │          │
│  │ REST API    │  │ gRPC + REST │  │ Webhooks    │          │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘          │
│         │                │                │                  │
│         └────────────────┼────────────────┘                  │
│                          ▼                                   │
│              ┌─────────────────────┐                        │
│              │   🔌 API GATEWAY    │                        │
│              │   FastAPI Backend   │                        │
│              └─────────────────────┘                        │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🌐 Web Dashboard (React/Vite)

### Localização

```
src/web/frontend/
├── src/           # Componentes React
├── public/        # Assets estáticos
├── node_modules/  # Dependências
└── package.json   # Configuração
```

### Stack Tecnológico

| Tecnologia | Uso |
|------------|-----|
| **React 18** | UI Library |
| **Vite** | Build tool |
| **TypeScript** | Type safety |
| **Lucide React** | Icons |
| **TailwindCSS** | Styling |
| **React Router** | Navigation |

### Componentes Principais

```
src/
├── components/
│   ├── Dashboard/      # Overview principal
│   ├── Scan/           # Trigger scans
│   ├── Findings/       # Lista de findings
│   ├── Compliance/     # Reports de compliance
│   └── Settings/       # Configurações
├── hooks/              # Custom hooks
├── services/           # API clients
└── store/              # State management
```

### Jornada do Usuário Web

```mermaid
flowchart LR
    LOGIN["Login"] --> DASH["Dashboard"]
    DASH --> SCAN["Start Scan"]
    SCAN --> WAIT["Waiting..."]
    WAIT --> RESULTS["View Results"]
    RESULTS --> FINDING["Finding Detail"]
    FINDING --> REMEDIATE["Remediate"]
    REMEDIATE --> CONFIRM["Confirm"]
```

---

## 💻 CLI (Go + Python)

### Localização

```
src/guardian_cli_go/     # CLI principal (Go)
├── cmd/guardian-cli/    # Entrypoint
├── internal/cmd/        # Comandos
├── internal/ui/         # TUI components
└── pkg/                 # Utilities

src/cli/                 # CLI legacy (Python)
├── commands/            # Comandos Click
└── utils/               # Helpers
```

### Stack Tecnológico

| Tecnologia | Uso |
|------------|-----|
| **Go Cobra** | CLI framework |
| **Bubble Tea** | TUI framework |
| **Lipgloss** | Styling |
| **Python Click** | Legacy CLI |

### Comandos Principais

```bash
# Go CLI (principal)
guardian-cli scan        # Inicia scan
guardian-cli findings    # Lista findings
guardian-cli remediate   # Aplica correções
guardian-cli config      # Configurações

# Python CLI (compatibilidade)
guardian scan --all      # Scan completo
guardian go              # Demo mode (ISIS)
```

### Jornada do Usuário CLI

```mermaid
flowchart LR
    INSTALL["Install"] --> AUTH["Authenticate"]
    AUTH --> SCAN["guardian scan"]
    SCAN --> OUTPUT["JSON/Table Output"]
    OUTPUT --> REMEDIATE["guardian remediate"]
    REMEDIATE --> VERIFY["guardian verify"]
```

---

## 🤖 Telegram Bot

### Localização

```
src/bot/
├── handlers/       # Message handlers
├── keyboards/      # Inline keyboards
└── notifications/  # Alert senders
```

### Stack Tecnológico

| Tecnologia | Uso |
|------------|-----|
| **aiogram** | Telegram API |
| **FastAPI** | Webhooks |
| **Redis** | Session state |

### Funcionalidades

| Comando | Ação |
|---------|------|
| `/start` | Onboarding |
| `/scan` | Trigger scan |
| `/status` | Health check |
| `/alerts on` | Enable notifications |

### Jornada do Usuário Bot

```mermaid
flowchart LR
    START["/start"] --> LINK["Link Account"]
    LINK --> ALERTS["Enable Alerts"]
    ALERTS --> RECEIVE["Receive Notifications"]
    RECEIVE --> ACK["Acknowledge"]
```

---

## 🎨 Design System

### Cores

| Nome | Hex | Uso |
|------|-----|-----|
| **Primary** | `#1976D2` | Actions |
| **Success** | `#388E3C` | Secure |
| **Warning** | `#FFA000` | Medium risk |
| **Danger** | `#D32F2F` | Critical |
| **Dark** | `#212121` | Background |

### Componentes Comuns

```
┌─────────────────────────────────────────┐
│ 🟢 Status indicators                    │
│ 📊 Charts (findings by severity)        │
│ 📋 Tables (resources, findings)         │
│ 🔔 Alerts (notifications)               │
│ 🎯 Buttons (scan, remediate)           │
└─────────────────────────────────────────┘
```

---

## 🔄 API Communication

```mermaid
flowchart TB
    subgraph FRONTENDS["Frontends"]
        WEB["Web Dashboard"]
        CLI["CLI"]
        BOT["Telegram Bot"]
    end

    subgraph GATEWAY["API Gateway"]
        FAST["FastAPI"]
        AUTH["Auth Middleware"]
    end

    subgraph BACKEND["Backend Services"]
        SCAN["Scan Service"]
        REPORT["Report Service"]
        ALERT["Alert Service"]
    end

    WEB -->|"REST/HTTP"| FAST
    CLI -->|"gRPC + REST"| FAST
    BOT -->|"Webhooks"| FAST

    FAST --> AUTH
    AUTH --> SCAN
    AUTH --> REPORT
    AUTH --> ALERT

    style FRONTENDS fill:#e3f2fd,stroke:#1565c0
    style GATEWAY fill:#e8f5e9,stroke:#2e7d32
    style BACKEND fill:#fff3e0,stroke:#ef6c00
```

---

## 📱 Responsive Design

| Breakpoint | Width | Target |
|------------|-------|--------|
| **Mobile** | < 768px | Bot, CLI |
| **Tablet** | 768-1024px | Web compact |
| **Desktop** | > 1024px | Web full |

---

## 🔗 Referências

- [FRONTEND_JOURNEY.md](./FRONTEND_JOURNEY.md)
- [API_ENDPOINTS.md](./api/API_ENDPOINTS.md)

---

*Atualizado: 2026-01-02 | Release 06*
