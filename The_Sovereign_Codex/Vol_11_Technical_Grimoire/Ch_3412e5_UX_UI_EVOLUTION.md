---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_3412e5_UX_UI_EVOLUTION"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/ux/UX_UI_EVOLUTION.md"
migration_date: "2026-01-31"
---

# Ux Ui Evolution

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/ux/UX_UI_EVOLUTION.md`*

---

# 🎨 UX/UI Evolution: AS-IS → TO-BE

> **Gap Analysis e Visão de Design para o Guardian Agent**

Este documento mapeia o estado atual (AS-IS) e a visão futura (TO-BE) das interfaces do Guardian Agent.

---

## 📊 Executive Summary

```
┌─────────────────────────────────────────────────────────────┐
│                    UX/UI EVOLUTION                           │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│     AS-IS (Hoje)              →        TO-BE (Futuro)       │
│     ──────────────                     ────────────         │
│                                                              │
│     CLI-First                 →        Multi-Platform       │
│     Text Output               →        Rich Visualization   │
│     Manual Actions            →        Guided Workflows     │
│     Basic Alerts              →        Smart Notifications  │
│     Static Reports            →        Interactive Dashboards│
│                                                              │
│     Maturity: 40%             →        Target: 90%          │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🌐 Web Dashboard

### AS-IS (Estado Atual)

```
┌─────────────────────────────────────────────────────────────┐
│                    WEB DASHBOARD AS-IS                       │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌─────────────────────────────────────────────────────┐    │
│  │  Guardian Agent         [Login]                     │    │
│  ├─────────────────────────────────────────────────────┤    │
│  │                                                     │    │
│  │   Basic React App                                   │    │
│  │   ┌─────────────────────────────────────────────┐  │    │
│  │   │  Simple Table View                          │  │    │
│  │   │  ─────────────────────────────────────────  │  │    │
│  │   │  | Resource | Severity | Status |          │  │    │
│  │   │  | S3       | Critical | Open   |          │  │    │
│  │   │  | EC2      | Medium   | Open   |          │  │    │
│  │   └─────────────────────────────────────────────┘  │    │
│  │                                                     │    │
│  │   ❌ No charts                                      │    │
│  │   ❌ No filters                                     │    │
│  │   ❌ No real-time updates                           │    │
│  │   ❌ Basic styling                                  │    │
│  │                                                     │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                              │
│  Maturity: 30%                                              │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

| Aspecto | Status | Gap |
|---------|--------|-----|
| **Layout** | Single page | Precisa multi-view |
| **Visualização** | Tables only | Precisa charts |
| **Interatividade** | Click básico | Precisa drill-down |
| **Responsivo** | Parcial | Precisa mobile-first |
| **Dark Mode** | Não | Precisa toggle |
| **Acessibilidade** | Básico | Precisa WCAG 2.1 |

---

### TO-BE (Visão Futura)

```
┌─────────────────────────────────────────────────────────────┐
│                    WEB DASHBOARD TO-BE                       │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌─────────────────────────────────────────────────────┐    │
│  │  🛡️ Guardian Agent    [🔔] [👤 Profile] [🌙 Dark]   │    │
│  ├─────────────────────────────────────────────────────┤    │
│  │  [Dashboard] [Scans] [Findings] [Compliance] [⚙️]  │    │
│  ├─────────────────────────────────────────────────────┤    │
│  │                                                     │    │
│  │  ┌─────────────────┐  ┌─────────────────┐          │    │
│  │  │ Security Score  │  │ Risk Trend      │          │    │
│  │  │     87/100      │  │  📉 ↓ 15%       │          │    │
│  │  │  ████████░░     │  │  [Chart]        │          │    │
│  │  └─────────────────┘  └─────────────────┘          │    │
│  │                                                     │    │
│  │  ┌──────────────────────────────────────────────┐  │    │
│  │  │  Findings by Severity                        │  │    │
│  │  │  ┌────┐ ┌────┐ ┌────┐ ┌────┐               │  │    │
│  │  │  │ 12 │ │ 45 │ │ 89 │ │124 │               │  │    │
│  │  │  │CRIT│ │HIGH│ │MED │ │LOW │               │  │    │
│  │  │  └────┘ └────┘ └────┘ └────┘               │  │    │
│  │  └──────────────────────────────────────────────┘  │    │
│  │                                                     │    │
│  │  ┌──────────────────────────────────────────────┐  │    │
│  │  │  [🔍 Search] [Filter ▼] [Export 📥]         │  │    │
│  │  │  ──────────────────────────────────────────  │  │    │
│  │  │  │✅│ Resource  │ Severity │ Age │ Action │ │  │    │
│  │  │  │☑️│ s3://prod │ 🔴 Crit  │ 2d  │ [Fix]  │ │  │    │
│  │  │  │☐ │ ec2-web   │ 🟡 Med   │ 5d  │ [View] │ │  │    │
│  │  └──────────────────────────────────────────────┘  │    │
│  │                                                     │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                              │
│  ✅ Charts & KPIs    ✅ Filters    ✅ Real-time             │
│  ✅ Dark mode        ✅ Mobile     ✅ Accessible            │
│                                                              │
│  Maturity Target: 90%                                       │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

| Aspecto | Target | Prioridade |
|---------|--------|------------|
| **Dashboard KPIs** | Security Score, Trends, Distribution | 🔴 Alta |
| **Charts** | Donut, Line, Heatmap | 🔴 Alta |
| **Filters** | Severity, Service, Region, Date | 🔴 Alta |
| **Bulk Actions** | Multi-select, batch remediate | 🟡 Média |
| **Real-time** | WebSocket updates | 🟡 Média |
| **Dark Mode** | System + Toggle | 🟢 Baixa |
| **i18n** | PT-BR, EN, ES | 🟢 Baixa |

---

## 💻 CLI

### AS-IS (Estado Atual)

```
┌─────────────────────────────────────────────────────────────┐
│                       CLI AS-IS                              │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  $ guardian scan --all                                      │
│                                                              │
│  Scanning... done.                                          │
│                                                              │
│  CRITICAL: 12                                               │
│  HIGH: 45                                                   │
│  MEDIUM: 89                                                 │
│                                                              │
│  See report.json for details.                               │
│                                                              │
│  ────────────────────────────────────────────────────────── │
│                                                              │
│  ❌ No progress bar                                         │
│  ❌ Plain text output                                       │
│  ❌ No colors                                               │
│  ❌ No interactive mode                                     │
│  ❌ No TUI                                                  │
│                                                              │
│  Maturity: 50%                                              │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

### TO-BE (Visão Futura)

```
┌─────────────────────────────────────────────────────────────┐
│                       CLI TO-BE                              │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  $ guardian scan --all                                      │
│                                                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │ 🛡️  GUARDIAN AGENT v4.0.6                              │ │
│  ├────────────────────────────────────────────────────────┤ │
│  │                                                        │ │
│  │  Scanning AWS Account: 123456789012                    │ │
│  │  Region: us-east-1                                     │ │
│  │                                                        │ │
│  │  ████████████████████░░░░░░░░░░  65%                  │ │
│  │  EC2 ✓  S3 ✓  IAM ◐  RDS ...                         │ │
│  │                                                        │ │
│  ├────────────────────────────────────────────────────────┤ │
│  │  📊 RESULTS                                            │ │
│  │  ┌──────────┬──────┬──────┬──────┐                    │ │
│  │  │ 🔴 CRIT  │ 🟠 HI │ 🟡 MD │ 🟢 LO│                    │ │
│  │  │    12    │  45  │  89  │ 124  │                    │ │
│  │  └──────────┴──────┴──────┴──────┘                    │ │
│  │                                                        │ │
│  │  ↑/↓ Navigate  │  Enter: Details  │  r: Remediate    │ │
│  └────────────────────────────────────────────────────────┘ │
│                                                              │
│  ✅ Progress bar     ✅ Colors      ✅ Interactive          │
│  ✅ TUI mode         ✅ Keyboard    ✅ Rich tables          │
│                                                              │
│  Maturity Target: 95%                                       │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

| Aspecto | Target | Prioridade |
|---------|--------|------------|
| **Progress Bar** | Animated with ETA | 🔴 Alta |
| **Colors** | ANSI 256 colors | 🔴 Alta |
| **Rich Tables** | Unicode borders | 🔴 Alta |
| **TUI Mode** | Bubble Tea interactive | 🟡 Média |
| **Keyboard Nav** | Vim-like bindings | 🟡 Média |
| **Spinner** | Multi-character animation | 🟢 Baixa |

---

## 🤖 Telegram Bot

### AS-IS (Estado Atual)

```
┌─────────────────────────────────────────────────────────────┐
│                     BOT AS-IS                                │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  🤖 Guardian Bot                                            │
│  ─────────────────                                          │
│                                                              │
│  User: /start                                               │
│  Bot:  Welcome to Guardian Agent.                           │
│                                                              │
│  User: /scan                                                │
│  Bot:  Scan started. Check back later.                      │
│                                                              │
│  ❌ Plain text messages                                     │
│  ❌ No inline keyboards                                     │
│  ❌ No rich formatting                                      │
│  ❌ No images/charts                                        │
│                                                              │
│  Maturity: 40%                                              │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

### TO-BE (Visão Futura)

```
┌─────────────────────────────────────────────────────────────┐
│                     BOT TO-BE                                │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  🤖 Guardian Bot                                            │
│  ─────────────────                                          │
│                                                              │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  🚨 *CRITICAL FINDING*                               │  │
│  │                                                      │  │
│  │  📦 *Resource:* `s3://production-data`               │  │
│  │  ⚠️ *Issue:* Public access enabled                   │  │
│  │  🌍 *Region:* us-east-1                              │  │
│  │  ⏰ *Detected:* 2 minutes ago                        │  │
│  │                                                      │  │
│  │  💡 *Impact:* Data exposure risk                     │  │
│  │  🔧 *Fix:* Block public access                       │  │
│  │                                                      │  │
│  │  ┌────────────────────────────────────────────────┐ │  │
│  │  │[✅ Fix Now] [⏰ Snooze 1h] [👁️ View] [🔼 Esc]  │ │  │
│  │  └────────────────────────────────────────────────┘ │  │
│  │                                                      │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                              │
│  ✅ Rich formatting   ✅ Inline keyboards                   │
│  ✅ Quick actions     ✅ Contextual info                    │
│                                                              │
│  Maturity Target: 85%                                       │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

| Aspecto | Target | Prioridade |
|---------|--------|------------|
| **Rich Text** | Markdown formatting | 🔴 Alta |
| **Inline Keyboards** | Action buttons | 🔴 Alta |
| **Quick Actions** | One-tap fix/snooze | 🔴 Alta |
| **Status Cards** | Formatted summaries | 🟡 Média |
| **Charts as Images** | PNG generation | 🟢 Baixa |

---

## 📊 Gap Analysis Summary

```mermaid
flowchart LR
    subgraph ASIS["AS-IS"]
        W1["Web: 30%"]
        C1["CLI: 50%"]
        B1["Bot: 40%"]
    end

    subgraph GAP["Gap"]
        W2["Charts, Filters, Real-time"]
        C2["TUI, Colors, Progress"]
        B2["Rich text, Keyboards"]
    end

    subgraph TOBE["TO-BE"]
        W3["Web: 90%"]
        C3["CLI: 95%"]
        B3["Bot: 85%"]
    end

    W1 -->|"+60%"| W2 --> W3
    C1 -->|"+45%"| C2 --> C3
    B1 -->|"+45%"| B2 --> B3

    style ASIS fill:#ffcdd2,stroke:#c62828
    style GAP fill:#fff9c4,stroke:#fbc02d
    style TOBE fill:#c8e6c9,stroke:#388e3c
```

---

## 🏗️ TO-BE Component Architecture

### 🌐 Web Dashboard - Componentes TO-BE

```mermaid
flowchart TB
    subgraph WEB_TOBE["🌐 Web TO-BE Components"]
        direction TB

        subgraph LAYOUT["Layout Components"]
            HEADER["Header<br/>• NotificationBell<br/>• UserMenu<br/>• ThemeToggle"]
            SIDEBAR["Sidebar<br/>• NavMenu<br/>• QuickActions"]
            MAIN["MainContent<br/>• Breadcrumb<br/>• PageContainer"]
        end

        subgraph PAGES["Page Components"]
            DASH["Dashboard<br/>• KPIGrid<br/>• TrendSection"]
            SCAN["ScanPage<br/>• RegionSelector<br/>• ScanProgress"]
            FIND["FindingsPage<br/>• FilterBar<br/>• DataTable"]
            COMP["CompliancePage<br/>• FrameworkGrid"]
        end

        subgraph CHARTS["Chart Components (NEW)"]
            GAUGE["SecurityGauge"]
            DONUT["SeverityDonut"]
            LINE["TrendLine"]
            HEAT["RiskHeatmap"]
            BAR["ServiceBar"]
        end

        subgraph DATA["Data Components (NEW)"]
            TABLE["DataTable<br/>• SortableHeaders<br/>• Pagination"]
            FILTER["FilterPanel<br/>• MultiSelect<br/>• DateRange"]
            SEARCH["SearchBar<br/>• Autocomplete"]
        end

        subgraph REALTIME["Real-time (NEW)"]
            WEBSOCKET["WebSocketProvider"]
            LIVE["LiveBadge"]
            NOTIF["NotificationToast"]
        end
    end

    LAYOUT --> PAGES
    PAGES --> CHARTS
    PAGES --> DATA
    REALTIME --> PAGES

    style LAYOUT fill:#e3f2fd,stroke:#1565c0
    style PAGES fill:#e8f5e9,stroke:#2e7d32
    style CHARTS fill:#fff3e0,stroke:#ef6c00
    style DATA fill:#fce4ec,stroke:#c2185b
    style REALTIME fill:#f3e5f5,stroke:#7b1fa2
```

**Novos Componentes Web TO-BE:**

| Componente | Descrição | Tecnologia | Prioridade |
|------------|-----------|------------|------------|
| `SecurityGauge` | Score circular animado | D3.js / Recharts | 🔴 Alta |
| `SeverityDonut` | Distribuição por severidade | Recharts | 🔴 Alta |
| `TrendLine` | Linha temporal interativa | Recharts | 🔴 Alta |
| `RiskHeatmap` | Mapa de calor por serviço | D3.js | 🟡 Média |
| `DataTable` | Tabela com sort/filter/paginação | TanStack Table | 🔴 Alta |
| `FilterPanel` | Painel de filtros compostos | Custom | 🔴 Alta |
| `WebSocketProvider` | Conexão real-time | Socket.io | 🟡 Média |
| `ThemeToggle` | Dark/Light mode | CSS Variables | 🟢 Baixa |

---

### 💻 CLI - Componentes TO-BE

```mermaid
flowchart TB
    subgraph CLI_TOBE["💻 CLI TO-BE Components"]
        direction TB

        subgraph TUI_LAYER["TUI Layer (NEW)"]
            TUI["TUI App<br/>• Bubble Tea"]
            VIEWS["Views<br/>• DashboardView<br/>• FindingsView<br/>• DetailView"]
        end

        subgraph WIDGETS["Widget Components (NEW)"]
            PROGRESS["ProgressBar<br/>• Multi-step<br/>• ETA display"]
            SPINNER["Spinner<br/>• Animated<br/>• Status text"]
            TABLE["RichTable<br/>• Unicode borders<br/>• Color cells"]
            TREE["TreeView<br/>• Collapsible"]
        end

        subgraph NAVIGATION["Navigation (NEW)"]
            MENU["MainMenu"]
            TABS["TabNav"]
            KEYS["KeyBindings<br/>• Vim-like"]
        end

        subgraph OUTPUT["Output Components (ENHANCED)"]
            JSON["JsonViewer<br/>• Syntax highlight"]
            REPORT["ReportWriter<br/>• Markdown<br/>• HTML<br/>• PDF"]
            DIFF["DiffViewer"]
        end
    end

    TUI_LAYER --> WIDGETS
    TUI_LAYER --> NAVIGATION
    WIDGETS --> OUTPUT

    style TUI_LAYER fill:#e3f2fd,stroke:#1565c0
    style WIDGETS fill:#e8f5e9,stroke:#2e7d32
    style NAVIGATION fill:#fff3e0,stroke:#ef6c00
    style OUTPUT fill:#fce4ec,stroke:#c2185b
```

**Novos Componentes CLI TO-BE:**

| Componente | Descrição | Tecnologia | Prioridade |
|------------|-----------|------------|------------|
| `TUI App` | Aplicação interativa fullscreen | Bubble Tea | 🟡 Média |
| `ProgressBar` | Barra animada com ETA | Lipgloss | 🔴 Alta |
| `Spinner` | Animação de loading | Lipgloss | 🔴 Alta |
| `RichTable` | Tabela com bordas Unicode | Table | 🔴 Alta |
| `TreeView` | Hierarquia colapsável | Custom | 🟡 Média |
| `KeyBindings` | Navegação Vim-like | Bubble Tea | 🟡 Média |
| `JsonViewer` | JSON com syntax highlight | Chroma | 🟢 Baixa |
| `DiffViewer` | Diff antes/depois | Custom | 🟢 Baixa |

---

### 🤖 Bot - Componentes TO-BE

```mermaid
flowchart TB
    subgraph BOT_TOBE["🤖 Bot TO-BE Components"]
        direction TB

        subgraph CARDS["Card Components (NEW)"]
            ALERT["AlertCard<br/>• Severity icon<br/>• Resource info<br/>• Impact section"]
            SUMMARY["SummaryCard<br/>• Daily stats<br/>• Trend arrows"]
            SCORE["ScoreCard<br/>• Gauge visual<br/>• Comparison"]
        end

        subgraph KEYBOARDS["Keyboard Components (NEW)"]
            INLINE["InlineKeyboard<br/>• Action buttons"]
            MENU["MenuKeyboard<br/>• Navigation"]
            CONFIRM["ConfirmKeyboard<br/>• Yes/No/Cancel"]
        end

        subgraph FORMATTING["Formatting (ENHANCED)"]
            MD["MarkdownFormatter<br/>• Bold, Italic<br/>• Code blocks"]
            EMOJI["EmojiManager<br/>• Severity icons<br/>• Status icons"]
            TEMPLATE["TemplateEngine<br/>• Jinja2"]
        end

        subgraph MEDIA["Media Components (NEW)"]
            CHART_IMG["ChartGenerator<br/>• PNG export"]
            PDF_REP["PDFReport<br/>• Attachment"]
        end
    end

    CARDS --> KEYBOARDS
    CARDS --> FORMATTING
    FORMATTING --> MEDIA

    style CARDS fill:#e3f2fd,stroke:#1565c0
    style KEYBOARDS fill:#e8f5e9,stroke:#2e7d32
    style FORMATTING fill:#fff3e0,stroke:#ef6c00
    style MEDIA fill:#fce4ec,stroke:#c2185b
```

**Novos Componentes Bot TO-BE:**

| Componente | Descrição | Tecnologia | Prioridade |
|------------|-----------|------------|------------|
| `AlertCard` | Card rico para alertas | Jinja2 Template | 🔴 Alta |
| `SummaryCard` | Resumo diário formatado | Jinja2 Template | 🔴 Alta |
| `InlineKeyboard` | Botões de ação inline | aiogram | 🔴 Alta |
| `ConfirmKeyboard` | Confirmação de ações | aiogram | 🔴 Alta |
| `MarkdownFormatter` | Formatação Telegram MD | Custom | 🔴 Alta |
| `EmojiManager` | Ícones padronizados | Custom | 🟡 Média |
| `ChartGenerator` | Gráficos como PNG | Matplotlib | 🟢 Baixa |
| `PDFReport` | Relatório em PDF | ReportLab | 🟢 Baixa |

---

## 🔄 Fluxo de Componentes TO-BE

```mermaid
flowchart TB
    subgraph USER["👤 User Interaction"]
        WEB_USER["Web: Click/Scroll"]
        CLI_USER["CLI: Command/Key"]
        BOT_USER["Bot: Message/Button"]
    end

    subgraph PRESENTATION["🎨 Presentation Layer"]
        WEB_COMP["Web Components<br/>React + Charts"]
        CLI_COMP["CLI Components<br/>Bubble Tea + Lipgloss"]
        BOT_COMP["Bot Components<br/>Cards + Keyboards"]
    end

    subgraph STATE["📦 State Management"]
        WEB_STATE["Redux Store"]
        CLI_STATE["Config/Cache"]
        BOT_STATE["Redis Session"]
    end

    subgraph API["🔌 API Communication"]
        REST["REST Client"]
        WS["WebSocket"]
        GRPC["gRPC Client"]
    end

    subgraph BACKEND["🔧 Backend Services"]
        GATEWAY["API Gateway"]
    end

    WEB_USER --> WEB_COMP --> WEB_STATE --> REST --> GATEWAY
    WEB_COMP --> WS --> GATEWAY
    CLI_USER --> CLI_COMP --> CLI_STATE --> GRPC --> GATEWAY
    BOT_USER --> BOT_COMP --> BOT_STATE --> REST --> GATEWAY

    style USER fill:#e1bee7,stroke:#7b1fa2
    style PRESENTATION fill:#e3f2fd,stroke:#1565c0
    style STATE fill:#fff9c4,stroke:#fbc02d
    style API fill:#c8e6c9,stroke:#388e3c
    style BACKEND fill:#ffccbc,stroke:#e64a19
```

---

## 📋 Matriz de Componentes AS-IS vs TO-BE

| Camada | Web AS-IS | Web TO-BE | CLI AS-IS | CLI TO-BE | Bot AS-IS | Bot TO-BE |
|--------|-----------|-----------|-----------|-----------|-----------|-----------|
| **Charts** | ❌ | SecurityGauge, Donut, Line | ❌ | N/A | ❌ | ChartGenerator |
| **Tables** | Basic | DataTable + Filter | Plain | RichTable + TreeView | ❌ | N/A |
| **Navigation** | Links | Sidebar + Tabs | Flags | TUI + KeyBindings | Commands | InlineKeyboard |
| **Feedback** | Alert | Toast + LiveBadge | Print | Spinner + Progress | Text | AlertCard |
| **Real-time** | ❌ | WebSocket | ❌ | N/A | ❌ | Webhooks |
| **Theme** | Light | Light/Dark | N/A | ANSI Colors | N/A | Markdown

## 🗓️ Roadmap de UX/UI

| Phase | Timeline | Deliverables |
|-------|----------|--------------|
| **Phase 1** | Q1 2026 | CLI colors, progress bars |
| **Phase 2** | Q1 2026 | Bot rich text, keyboards |
| **Phase 3** | Q2 2026 | Web charts, filters |
| **Phase 4** | Q2 2026 | Web real-time, dark mode |
| **Phase 5** | Q3 2026 | CLI TUI mode |
| **Phase 6** | Q3 2026 | Full accessibility |

---

## 🎯 Design Principles

| Princípio | Aplicação |
|-----------|-----------|
| **Clarity** | Informação essencial primeiro |
| **Efficiency** | Mínimo de cliques/comandos |
| **Feedback** | Sempre mostrar estado atual |
| **Consistency** | Mesma linguagem visual |
| **Accessibility** | WCAG 2.1 AA compliance |

---

## 🔗 Referências

- `FRONTEND_ARCHITECTURE.md`
- `FRONTEND_JOURNEY.md`
- [UX_WIREFRAMES.md](./UX_WIREFRAMES.md)

---

*Atualizado: 2026-01-02 | Release 06*
