---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_9d187f_FRONTEND_JOURNEY"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/FRONTEND_JOURNEY.md"
migration_date: "2026-01-31"
---

# Frontend Journey

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/FRONTEND_JOURNEY.md`*

---

# 🎭 Frontend Journey

> **Jornada do Usuário por Interface**

Este documento mapeia as jornadas completas de usuário em cada interface do Guardian Agent.

---

## 🗺️ Jornadas por Interface

```
┌─────────────────────────────────────────────────────────────┐
│                    FRONTEND JOURNEYS                         │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│     🌐 WEB: Discover → Scan → Analyze → Remediate → Report │
│                                                              │
│     💻 CLI: Install → Auth → Scan → Output → Automate      │
│                                                              │
│     🤖 BOT: Link → Alert → Acknowledge → Quick Actions      │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🌐 Web Dashboard Journey

### Persona: Security Manager

```
"Preciso de uma visão geral da postura de segurança
e gerar reports para stakeholders."
```

### Jornada Completa

```mermaid
flowchart TB
    subgraph DISCOVERY["1️⃣ Discovery"]
        LANDING["Landing Page"]
        SIGNUP["Sign Up"]
        ONBOARD["Onboarding Wizard"]
    end

    subgraph ACTIVATION["2️⃣ Activation"]
        CONNECT["Connect AWS"]
        FIRST_SCAN["First Scan"]
        DEMO["or Try Demo (ISIS)"]
    end

    subgraph USAGE["3️⃣ Daily Usage"]
        DASHBOARD["Dashboard"]
        FINDINGS["Review Findings"]
        DETAILS["Finding Details"]
    end

    subgraph ACTION["4️⃣ Action"]
        REMEDIATE["Remediate"]
        APPROVE["Approve Changes"]
        VERIFY["Verify Fix"]
    end

    subgraph REPORT["5️⃣ Reporting"]
        GENERATE["Generate Report"]
        EXPORT["Export PDF"]
        SHARE["Share with Team"]
    end

    LANDING --> SIGNUP --> ONBOARD
    ONBOARD --> CONNECT
    ONBOARD --> DEMO
    CONNECT --> FIRST_SCAN
    DEMO --> DASHBOARD
    FIRST_SCAN --> DASHBOARD
    DASHBOARD --> FINDINGS --> DETAILS
    DETAILS --> REMEDIATE --> APPROVE --> VERIFY
    VERIFY --> GENERATE --> EXPORT --> SHARE

    style DISCOVERY fill:#e3f2fd,stroke:#1565c0
    style ACTIVATION fill:#e8f5e9,stroke:#2e7d32
    style USAGE fill:#fff3e0,stroke:#ef6c00
    style ACTION fill:#fce4ec,stroke:#c2185b
    style REPORT fill:#f3e5f5,stroke:#7b1fa2
```

### Telas Principais

| Tela | Propósito | Elementos |
|------|-----------|-----------|
| **Dashboard** | Overview | Charts, KPIs, Trends |
| **Scan** | Iniciar/Status | Progress, Regions |
| **Findings** | Lista | Filters, Sort, Search |
| **Detail** | Detalhe | Resource, Impact, Fix |
| **Remediate** | Ação | Preview, Confirm |
| **Report** | Export | Templates, Schedule |

---

## 💻 CLI Journey

### Persona: DevSecOps Engineer

```
"Preciso automatizar scans no CI/CD e integrar
com minha pipeline existente."
```

### Jornada Completa

```mermaid
flowchart TB
    subgraph INSTALL["1️⃣ Install"]
        DOWNLOAD["Download Binary"]
        BREW["or brew install"]
        VERIFY["Verify Installation"]
    end

    subgraph AUTH["2️⃣ Authentication"]
        CONFIG["guardian config"]
        AWS_CREDS["AWS Credentials"]
        API_KEY["API Key"]
    end

    subgraph USAGE["3️⃣ Usage"]
        SCAN["guardian scan"]
        OUTPUT["JSON/Table Output"]
        FILTER["Pipe to jq/grep"]
    end

    subgraph AUTOMATE["4️⃣ Automation"]
        SCRIPT["Shell Script"]
        CI_CD["CI/CD Integration"]
        CRON["Scheduled Scans"]
    end

    subgraph REMEDIATE["5️⃣ Remediate"]
        FIX["guardian remediate"]
        DRY_RUN["--dry-run"]
        APPLY["--apply"]
    end

    DOWNLOAD --> VERIFY
    BREW --> VERIFY
    VERIFY --> CONFIG
    CONFIG --> AWS_CREDS
    CONFIG --> API_KEY
    AWS_CREDS --> SCAN
    API_KEY --> SCAN
    SCAN --> OUTPUT --> FILTER
    FILTER --> SCRIPT --> CI_CD --> CRON
    FILTER --> FIX --> DRY_RUN --> APPLY

    style INSTALL fill:#e3f2fd,stroke:#1565c0
    style AUTH fill:#e8f5e9,stroke:#2e7d32
    style USAGE fill:#fff3e0,stroke:#ef6c00
    style AUTOMATE fill:#fce4ec,stroke:#c2185b
    style REMEDIATE fill:#f3e5f5,stroke:#7b1fa2
```

### Comandos por Fase

| Fase | Comando | Output |
|------|---------|--------|
| **Install** | `brew install guardian-cli` | Binary installed |
| **Config** | `guardian config init` | Config file created |
| **Auth** | `guardian auth login` | Token saved |
| **Scan** | `guardian scan --all` | JSON findings |
| **Filter** | `guardian findings --severity=critical` | Filtered list |
| **Fix** | `guardian remediate --dry-run` | Preview changes |
| **Apply** | `guardian remediate --apply` | Changes applied |

---

## 🤖 Telegram Bot Journey

### Persona: On-Call Engineer

```
"Preciso receber alertas críticos imediatamente
e poder dar acknowledge do celular."
```

### Jornada Completa

```mermaid
flowchart TB
    subgraph SETUP["1️⃣ Setup"]
        FIND["Find @GuardianBot"]
        START["/start"]
        LINK["Link to Account"]
    end

    subgraph CONFIG["2️⃣ Configuration"]
        ALERTS["/alerts on"]
        FILTER["/filter critical"]
        SCHEDULE["/quiet 22:00-08:00"]
    end

    subgraph RECEIVE["3️⃣ Receive"]
        NOTIF["🚨 New Critical Finding"]
        VIEW["View Details"]
        INLINE["Inline Buttons"]
    end

    subgraph RESPOND["4️⃣ Respond"]
        ACK["✅ Acknowledge"]
        SNOOZE["⏰ Snooze 1h"]
        ESCALATE["🔼 Escalate"]
    end

    FIND --> START --> LINK
    LINK --> ALERTS --> FILTER --> SCHEDULE
    SCHEDULE --> NOTIF --> VIEW --> INLINE
    INLINE --> ACK
    INLINE --> SNOOZE
    INLINE --> ESCALATE

    style SETUP fill:#e3f2fd,stroke:#1565c0
    style CONFIG fill:#e8f5e9,stroke:#2e7d32
    style RECEIVE fill:#fff3e0,stroke:#ef6c00
    style RESPOND fill:#fce4ec,stroke:#c2185b
```

### Mensagem de Alerta

```
🚨 CRITICAL FINDING

Resource: s3://my-bucket
Issue: Public access enabled
Region: us-east-1
Time: 2026-01-02 16:45 UTC

[✅ Ack] [⏰ Snooze] [🔼 Escalate]
```

---

## 📊 Comparativo de Jornadas

| Aspecto | Web | CLI | Bot |
|---------|-----|-----|-----|
| **Objetivo** | Explore, Analyze | Automate, Integrate | Alert, Respond |
| **Frequência** | Daily | On-demand/CI | Real-time |
| **Complexidade** | Alta | Média | Baixa |
| **Interatividade** | Full | Medium | Minimal |
| **Latência OK** | 1-3s | < 1s | Instant |

---

## 🎯 Métricas de UX por Interface

| Métrica | Web | CLI | Bot |
|---------|-----|-----|-----|
| **Time to Value** | 5 min | 2 min | 30s |
| **Actions/Session** | 15 | 5 | 2 |
| **Session Length** | 10 min | 2 min | 30s |
| **Retention** | 60% | 80% | 70% |

---

## 🔗 Referências

- [FRONTEND_ARCHITECTURE.md](./FRONTEND_ARCHITECTURE.md)
- [API_ENDPOINTS.md](./api/API_ENDPOINTS.md)
- `DIAGRAMS.md`

---

*Atualizado: 2026-01-02 | Release 06*
