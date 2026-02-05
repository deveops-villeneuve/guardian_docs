---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_40ae67_VALUE_STREAM_MAP"
original_path: "Project_Documentations/04_Architecture/00_business/VALUE_STREAM_MAP.md"
migration_date: "2026-01-31"
---

# Value Stream Map

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/00_business/VALUE_STREAM_MAP.md`*

---

# 📊 Value Stream Map

> **Fluxo de Valor: Da Ideia à Produção**

Este documento mapeia o fluxo completo de valor do Guardian Agent Enterprise, desde o requisito de negócio até a entrega em produção.

---

## 🎯 Conceito: Value Stream

```
┌─────────────────────────────────────────────────────────────┐
│                     VALUE STREAM                             │
│                                                              │
│  IDEIA → REQUISITO → CÓDIGO → TESTE → DEPLOY → VALOR       │
│                                                              │
│  Lead Time: Tempo total do início ao fim                    │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔄 Fluxo de Valor Guardian Agent

```mermaid
flowchart LR
    subgraph DISCOVERY["📋 Discovery"]
        IDEA[Ideia/Problema]
        ISSUE[GitHub Issue]
        SPEC[Especificação]
    end

    subgraph DEV["💻 Development"]
        BRANCH[Feature Branch]
        CODE[Código]
        UNIT[Unit Tests]
    end

    subgraph TEST["🧪 Test"]
        PR[Pull Request]
        CI[CI Pipeline]
        REVIEW[Code Review]
    end

    subgraph DELIVER["🚀 Deliver"]
        MERGE[Merge Main]
        STAGING[Staging]
        PROD[Production]
    end

    IDEA --> ISSUE --> SPEC
    SPEC --> BRANCH --> CODE --> UNIT
    UNIT --> PR --> CI --> REVIEW
    REVIEW --> MERGE --> STAGING --> PROD
```

---

## 📏 Métricas por Estágio

| Estágio | Tempo Alvo | Tempo Real | Status |
|---------|-----------|------------|--------|
| **Issue → Feature Branch** | 4h | 2h | ✅ |
| **Código → Unit Test** | 2h | 1h | ✅ |
| **PR → CI Completo** | 30min | 45min | 🟡 |
| **Review → Merge** | 4h | 8h | 🟡 |
| **Merge → Staging** | 15min | 15min | ✅ |
| **Staging → Production** | 1h | 2h | 🟡 |
| **Lead Time Total** | 12h | 14h | 🟡 |

---

## 🎯 Etapas Detalhadas

### 1. Discovery (Negócio → Requisito)

```
Stakeholder Request
        │
        ▼
GitHub Issue (#123)
  - Título: "Add FinOps burn rate alert"
  - Labels: enhancement, finops
  - Acceptance Criteria (Given-When-Then)
        │
        ▼
ATDD Spec (tests/ATDD_FINOPS.md)
  - Cenários em Gherkin
  - IDs: FINOPS-001, FINOPS-002
```

### 2. Development (Código)

```
git checkout -b feature/finops-burn-rate
        │
        ▼
Código (src/guardian_agent/finops/)
        │
        ▼
Unit Tests (tests/unit/finops/)
  @pytest.mark.atdd("FINOPS-001")
        │
        ▼
Commit: feat(finops): add burn rate calculator
```

### 3. Test (Qualidade)

```
Pull Request #124
        │
        ▼
Jenkins Pipeline
  ├── Lint (ruff, mypy)
  ├── Unit Tests (pytest)
  ├── Integration Tests
  ├── Security Scan (SAST)
  └── Coverage Report
        │
        ▼
Code Review (Approval)
```

### 4. Deliver (Produção)

```
Merge to main
        │
        ▼
CD Pipeline
  ├── Terraform Apply (infra)
  ├── DB Migrations (data)
  └── Docker Deploy (app)
        │
        ▼
Staging Environment
  - Smoke Tests
  - E2E Validation
        │
        ▼
Production
  - Monitoring: Telegram alerts
  - FinOps: Burn Rate tracking
```

---

## 📊 Rastreabilidade End-to-End

```
┌─────────────────────────────────────────────────────────────┐
│                    TRACEABILITY CHAIN                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│ Issue #123 ─→ Branch ─→ Commits ─→ PR #124 ─→ v4.0.6       │
│                                                              │
│ Requirement ─→ Code ─→ Test ─→ Review ─→ Deploy            │
│                                                              │
│ ATDD ID ─→ @pytest.mark.atdd ─→ JIRA/GitHub Link           │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔄 Análise de Waste (Desperdício)

| Tipo de Waste | Descrição | Mitigação |
|---------------|-----------|-----------|
| **Espera** | Aguardando review | Pair programming |
| **Handoffs** | Transição entre equipes | DevOps cross-functional |
| **Retrabalho** | Bugs em produção | Shift-left testing |
| **Superprodução** | Features não usadas | MVP incremental |

---

## 📈 DORA Metrics

| Métrica | Descrição | Target | Atual |
|---------|-----------|--------|-------|
| **Lead Time for Changes** | Commit → Production | < 1 dia | 14h |
| **Deployment Frequency** | Deploys/semana | > 5 | 3 |
| **Mean Time to Recovery** | Tempo de recuperação | < 1h | 30min |
| **Change Failure Rate** | % deploys com falha | < 15% | 8% |

---

## 🔗 Referências

- `ALM_DEVSECOPS_STRATEGY.md`
- `WORKFLOW_CI_CD.md`
- `DATAOPS_MIGRATIONS.md`

---

*Atualizado: 2026-01-02 | Release 06*
