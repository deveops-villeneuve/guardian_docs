---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_7c418d_FRONTEND_IMPLEMENTATION_PLAN"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/FRONTEND_IMPLEMENTATION_PLAN.md"
migration_date: "2026-01-31"
---

# Frontend Implementation Plan

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/FRONTEND_IMPLEMENTATION_PLAN.md`*

---

# 🚀 Frontend Implementation Plan

> **Plano de Implementação do Frontend Guardian Agent**

Baseado em: FRONTEND_EGO, UX_UI_EVOLUTION, FRONTEND_JOURNEY, PAYMENT_JOURNEY, AUTH_JOURNEY

---

## 📋 Executive Summary

| Métrica | Valor |
|---------|-------|
| **Duração Total** | 12 semanas (Q1-Q2 2026) |
| **Sprints** | 6 sprints de 2 semanas |
| **Interfaces** | Web Dashboard, CLI, Telegram Bot |
| **Frameworks** | React, Go (Bubble Tea), Python (aiogram) |

---

## 🎯 Objetivos

1. **Web Dashboard**: Evoluir de 30% → 90% maturity
2. **CLI**: Evoluir de 50% → 95% maturity
3. **Bot**: Evoluir de 40% → 85% maturity
4. **Auth**: Implementar Device Flow + OAuth (Google/LinkedIn)
5. **Payments**: Integrar Stripe + Crypto (USDT/USDC)

---

## 📊 Roadmap Visual

```mermaid
gantt
    title Frontend Implementation Roadmap
    dateFormat  YYYY-MM-DD
    section Sprint 1
    CLI Progress/Colors     :s1, 2026-01-06, 2w
    section Sprint 2
    Bot Rich Text/Keyboards :s2, after s1, 2w
    section Sprint 3
    Web Charts/KPIs         :s3, after s2, 2w
    section Sprint 4
    Auth OAuth/Device Flow  :s4, after s3, 2w
    section Sprint 5
    Payment Integration     :s5, after s4, 2w
    section Sprint 6
    Polish/Accessibility    :s6, after s5, 2w
```

---

## 🏃 Sprint 1: CLI Foundation (Semana 1-2)

**Objetivo:** CLI com visual rico e progress feedback

### Tasks

| # | Task | Componente | Estimativa | Prioridade |
|---|------|------------|------------|------------|
| 1.1 | Implementar `ProgressBar` com ETA | CLI/UI | 4h | 🔴 |
| 1.2 | Implementar `Spinner` animado | CLI/UI | 2h | 🔴 |
| 1.3 | Implementar `RichTable` com bordas Unicode | CLI/UI | 4h | 🔴 |
| 1.4 | Adicionar ANSI 256 colors ao output | CLI/UI | 3h | 🔴 |
| 1.5 | Implementar `StatusIndicator` (✓ ✗ ◐) | CLI/UI | 2h | 🟡 |
| 1.6 | Adicionar banner com versão | CLI/cmd | 1h | 🟢 |
| 1.7 | Testes unitários UI components | Tests | 4h | 🔴 |

**Entregáveis:**

- [ ] CLI com progress bar durante scans
- [ ] Output colorizado por severidade
- [ ] Tabelas com bordas estilizadas

**Arquivos a Modificar:**

```
src/guardian_cli_go/
├── internal/ui/
│   ├── progress.go      # NEW
│   ├── spinner.go       # NEW
│   ├── table.go         # MODIFY
│   └── colors.go        # NEW
└── internal/cmd/
    └── scan.go          # MODIFY
```

---

## 🏃 Sprint 2: Bot Enhancement (Semana 3-4)

**Objetivo:** Telegram Bot com mensagens ricas e keyboards

### Tasks

| # | Task | Componente | Estimativa | Prioridade |
|---|------|------------|------------|------------|
| 2.1 | Criar `AlertCard` template | Bot/Messages | 4h | 🔴 |
| 2.2 | Criar `SummaryCard` template | Bot/Messages | 3h | 🔴 |
| 2.3 | Implementar `InlineKeyboard` builder | Bot/Keyboards | 4h | 🔴 |
| 2.4 | Implementar `ConfirmKeyboard` | Bot/Keyboards | 2h | 🔴 |
| 2.5 | Criar `MarkdownFormatter` | Bot/Utils | 3h | 🟡 |
| 2.6 | Adicionar `EmojiManager` | Bot/Utils | 2h | 🟢 |
| 2.7 | Webhook handler para actions | Bot/Handlers | 4h | 🔴 |
| 2.8 | Testes de formatação | Tests | 3h | 🔴 |

**Entregáveis:**

- [ ] Alertas com cards formatados
- [ ] Botões inline para ações rápidas
- [ ] Daily summary com estatísticas

**Arquivos a Criar/Modificar:**

```
src/bot/
├── messages/
│   ├── cards.py         # NEW
│   ├── formatter.py     # MODIFY
│   └── templates/
│       ├── alert.j2     # NEW
│       └── summary.j2   # NEW
├── keyboards/
│   ├── inline.py        # NEW
│   └── confirm.py       # NEW
└── handlers/
    └── callback.py      # NEW
```

---

## 🏃 Sprint 3: Web Dashboard Charts (Semana 5-6)

**Objetivo:** Dashboard com visualizações e KPIs

### Tasks

| # | Task | Componente | Estimativa | Prioridade |
|---|------|------------|------------|------------|
| 3.1 | Implementar `SecurityGauge` | Web/Widgets | 6h | 🔴 |
| 3.2 | Implementar `SeverityDonut` | Web/Widgets | 4h | 🔴 |
| 3.3 | Implementar `TrendLine` | Web/Widgets | 6h | 🔴 |
| 3.4 | Criar `KPICard` component | Web/Widgets | 3h | 🔴 |
| 3.5 | Implementar `DataTable` com sort/filter | Web/Widgets | 8h | 🔴 |
| 3.6 | Criar `FilterPanel` | Web/Widgets | 6h | 🟡 |
| 3.7 | Implementar estado com Redux | Web/Store | 6h | 🔴 |
| 3.8 | Testes de componentes | Tests | 4h | 🔴 |

**Entregáveis:**

- [ ] Dashboard com Security Score gauge
- [ ] Gráficos de severidade e tendência
- [ ] Tabela de findings com filtros

**Arquivos a Criar:**

```
src/web/frontend/src/
├── components/
│   └── widgets/
│       ├── SecurityGauge.tsx    # NEW
│       ├── SeverityDonut.tsx    # NEW
│       ├── TrendLine.tsx        # NEW
│       ├── KPICard.tsx          # NEW
│       └── DataTable.tsx        # NEW
├── pages/
│   └── Dashboard.tsx            # MODIFY
└── store/
    ├── dashboardSlice.ts        # NEW
    └── findingsSlice.ts         # NEW
```

---

## 🏃 Sprint 4: Authentication (Semana 7-8)

**Objetivo:** Multi-method auth com Device Flow

### Tasks

| # | Task | Componente | Estimativa | Prioridade |
|---|------|------------|------------|------------|
| 4.1 | Implementar Google OAuth backend | API/Auth | 6h | 🔴 |
| 4.2 | Implementar LinkedIn OAuth backend | API/Auth | 6h | 🔴 |
| 4.3 | Implementar Device Flow endpoints | API/Auth | 8h | 🔴 |
| 4.4 | Criar página de ativação device | Web/Pages | 4h | 🔴 |
| 4.5 | Criar `OAuthButtons` component | Web/UI | 3h | 🟡 |
| 4.6 | Integrar device flow no CLI | CLI/Auth | 6h | 🔴 |
| 4.7 | Armazenar credentials seguras | CLI/Config | 4h | 🔴 |
| 4.8 | Testes de auth flows | Tests | 6h | 🔴 |

**Entregáveis:**

- [ ] Login com Google e LinkedIn
- [ ] Device Flow funcional no CLI
- [ ] Página de ativação no Web

**Arquivos a Criar/Modificar:**

```
src/api/routers/
├── auth.py              # MODIFY
├── oauth.py             # NEW
└── device_flow.py       # NEW

src/guardian_cli_go/internal/
├── auth/
│   ├── device_flow.go   # NEW
│   └── credentials.go   # MODIFY

src/web/frontend/src/
├── pages/
│   ├── Login.tsx        # MODIFY
│   └── DeviceActivate.tsx # NEW
└── components/
    └── auth/
        └── OAuthButtons.tsx # NEW
```

---

## 🏃 Sprint 5: Payments (Semana 9-10)

**Objetivo:** Integração completa de pagamentos

### Tasks

| # | Task | Componente | Estimativa | Prioridade |
|---|------|------------|------------|------------|
| 5.1 | Integrar Stripe Checkout | API/Payments | 8h | 🔴 |
| 5.2 | Implementar PIX via Stripe | API/Payments | 4h | 🔴 |
| 5.3 | Integrar Coinbase Commerce (Crypto) | API/Payments | 6h | 🔴 |
| 5.4 | Criar webhooks de pagamento | API/Webhooks | 6h | 🔴 |
| 5.5 | Criar página de Pricing | Web/Pages | 6h | 🟡 |
| 5.6 | Criar página de Checkout | Web/Pages | 6h | 🔴 |
| 5.7 | Implementar upgrade/downgrade | API/Subscription | 6h | 🟡 |
| 5.8 | Testes de payment flows | Tests | 6h | 🔴 |

**Entregáveis:**

- [ ] Checkout com Card, PIX, Crypto
- [ ] Webhooks processando pagamentos
- [ ] Upgrade/downgrade de tiers

**Arquivos a Criar:**

```
src/api/
├── routers/
│   ├── payments.py       # NEW
│   └── subscriptions.py  # MODIFY
├── services/
│   ├── stripe_service.py # NEW
│   └── coinbase_service.py # NEW
└── webhooks/
    ├── stripe_webhook.py # MODIFY
    └── coinbase_webhook.py # NEW

src/web/frontend/src/pages/
├── Pricing.tsx           # NEW
└── Checkout.tsx          # NEW
```

---

## 🏃 Sprint 6: Polish & Accessibility (Semana 11-12)

**Objetivo:** Refinamento final e acessibilidade

### Tasks

| # | Task | Componente | Estimativa | Prioridade |
|---|------|------------|------------|------------|
| 6.1 | Implementar Dark Mode | Web/Theme | 6h | 🟡 |
| 6.2 | Implementar WebSocket real-time | Web/Services | 8h | 🟡 |
| 6.3 | Adicionar WCAG 2.1 AA compliance | Web/A11y | 8h | 🟡 |
| 6.4 | Implementar CLI TUI mode | CLI/TUI | 12h | 🟢 |
| 6.5 | Adicionar i18n (PT-BR, EN) | Web/i18n | 6h | 🟢 |
| 6.6 | Performance optimization | All | 8h | 🟡 |
| 6.7 | E2E testing | Tests | 8h | 🔴 |
| 6.8 | Documentation update | Docs | 4h | 🟢 |

**Entregáveis:**

- [ ] Dark mode toggle
- [ ] Real-time updates
- [ ] CLI com TUI interativa
- [ ] Acessibilidade WCAG 2.1 AA

---

## 📊 Métricas de Sucesso

| Interface | AS-IS | Target | Métrica |
|-----------|-------|--------|---------|
| **Web** | 30% | 90% | Lighthouse score > 90 |
| **CLI** | 50% | 95% | User satisfaction > 4.5/5 |
| **Bot** | 40% | 85% | Response time < 500ms |

---

## 🎯 Dependências

```mermaid
flowchart TD
    S1["Sprint 1: CLI"] --> S2["Sprint 2: Bot"]
    S2 --> S3["Sprint 3: Web Charts"]
    S3 --> S4["Sprint 4: Auth"]
    S3 --> S5["Sprint 5: Payments"]
    S4 --> S6["Sprint 6: Polish"]
    S5 --> S6
```

---

## ⚠️ Riscos

| Risco | Probabilidade | Impacto | Mitigação |
|-------|---------------|---------|-----------|
| Stripe API changes | Baixa | Alto | Version lock |
| OAuth provider downtime | Média | Médio | Fallback email |
| Crypto volatility | Alta | Baixo | USDT/USDC stablecoins |
| Performance issues | Média | Alto | Load testing |

---

## 🔗 Documentos de Referência

- [FRONTEND_EGO.md](./FRONTEND_EGO.md)
- [FRONTEND_ARCHITECTURE.md](./FRONTEND_ARCHITECTURE.md)
- `UX_UI_EVOLUTION.md`
- `UX_WIREFRAMES.md`
- [PAYMENT_JOURNEY.md](./PAYMENT_JOURNEY.md)
- [AUTH_JOURNEY.md](./AUTH_JOURNEY.md)

---

*Criado: 2026-01-02 | Release 06*
