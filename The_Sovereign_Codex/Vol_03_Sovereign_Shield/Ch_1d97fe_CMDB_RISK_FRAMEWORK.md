---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_1d97fe_CMDB_RISK_FRAMEWORK"
original_path: "Project_Documentations/04_Architecture/CMDB_RISK_FRAMEWORK.md"
migration_date: "2026-01-31"
---

# Cmdb Risk Framework

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/04_Architecture/CMDB_RISK_FRAMEWORK.md`*

---

# CMDB Risk Framework - Guardian Agent Enterprise

> **Version:** 1.0.0  
> **Date:** 2026-01-27  
> **Status:** 🟡 Implementation Planned (83% → 100%)  
> **Milestone:** [#25 - CMDB Maturity Enhancement](https://github.com/deveops-villeneuve/guardian_agent_enterprise/milestone/25)

---

## 📊 Overview

The Configuration Management Database (CMDB) is a hybrid system that correlates **FinOps** (financial risk) with **Security Risk** for intelligent remediation arbitration.

### Architecture

```text
┌─────────────────────────────────────────────────────────────────┐
│                     📊 CMDB SYSTEM - LEDGER                     │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                 💼 BusinessApplication                   │   │
│  │  AppID | Owner | Environment | CostCenter | Tags        │   │
│  │                                                         │   │
│  │  ┌───────────────────────────────────────────────────┐  │   │
│  │  │              💰 FinancialContext                  │  │   │
│  │  │  RevenueAtRiskPerHour | DataSensitivity          │  │   │
│  │  │  BusinessCriticality | MaxDowntimeAllowed        │  │   │
│  │  └───────────────────────────────────────────────────┘  │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ▲                                  │
│                              │ GetContextForResource()          │
│  ┌───────────────────────────┴──────────────────────────────┐  │
│  │                    🔗 ContextEdge                        │  │
│  │  ResourceID → AppID | Confidence | Source                │  │
│  └───────────────────────────────────────────────────────────┘  │
│                              ▲                                  │
│  ┌───────────────────────────┴──────────────────────────────┐  │
│  │              ☁️ Cloud Resources (AWS/Azure/GCP)          │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                 │
│  ┌────────────────────────┐  ┌────────────────────────────┐    │
│  │   💹 ValuationEngine   │  │   ⚖️ DecisionEngine        │    │
│  │   CalculateRevenue()   │  │   ShouldRemediate()        │    │
│  └────────────────────────┘  └────────────────────────────┘    │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📦 Core Components

| Component | Path | LOC | Purpose |
|:----------|:-----|----:|:--------|
| BusinessApplication | `internal/mongodb/ledger_schemas.go:25` | ~30 | Core CMDB entity |
| FinancialContext | `internal/mongodb/ledger_schemas.go:16` | ~15 | FinOps risk data |
| ContextEdge | `internal/mongodb/ledger_schemas.go:40` | ~20 | Resource ↔ App link |
| ValuationEngine | `internal/ledger/valuation.go` | 84 | Risk calculator |
| DecisionEngine | `internal/isis/decision.go` | 111 | Security ↔ FinOps |
| Repository | `internal/ledger/repo.go` | 150 | CRUD + aggregation |
| Ledger CLI | `cmd/guardian-cli/ledger_cmd.go` | ~130 | User interface |

---

## 📊 Risk Tier Model

| Tier | Classification | Revenue at Risk | Example Apps |
|:----:|:---------------|----------------:|:-------------|
| **1** | Critical/Strategic | R$ 100,000/hr | Payment Gateway, Auth |
| **2** | Supporting | R$ 10,000/hr | Inventory, Reports |
| **3** | Peripheral | R$ 500/hr | Dev tools, Staging |
| **0** | Unknown/Dev | R$ 0/hr | Sandbox, Test |

---

## 📈 Maturity Matrix

| Criterion | Current | Target | Gap Issues |
|:----------|--------:|-------:|:-----------|
| Schema Design | 95% | 100% | - |
| FinOps Integration | 85% | 100% | [#301](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/301) |
| Security Integration | 80% | 100% | [#301](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/301) |
| CLI Interface | 80% | 100% | [#302](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/302) |
| Auto-Discovery | 65% | 100% | [#300](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/300) |
| Confidence Scoring | 85% | 100% | [#300](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/300) |
| MongoDB Persistence | 95% | 100% | - |
| Dashboard Visualization | 0% | 100% | [#303](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/303) |
| Real-Time Sync | 0% | 100% | [#304](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/304) |
| Compliance Mapping | 0% | 100% | [#305](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/305) |
| **OVERALL** | **83%** | **100%** | **Milestone #25** |

---

## 🗓️ Implementation Roadmap

### Sprint 30: CMDB Enhancement (Target: M1 2026)

| Issue | Title | Priority | SP |
|:------|:------|:---------|---:|
| #300 | Auto-Discovery for Cloud Resources | P0 | 8 |
| #301 | Security Risk Integration | P1 | 5 |
| #302 | Expand Ledger CLI Commands | P1 | 5 |
| #303 | Dashboard Visualization | P0 | 8 |
| #304 | Real-Time Synchronization | P2 | 5 |
| #305 | Compliance Mapping | P2 | 5 |
| | **Total** | | **36** |

---

## 🔗 Related Documentation

- [NSA Zero Trust Correlation](./NSA_ZERO_TRUST_CORRELATION.md)
- [Architecture Component Inventory](./ARCHITECTURE_COMPONENT_INVENTORY.md)
- [Gap Closure Dashboard](../../static/dashboards/gap_closure_progress.html)

---

**Document Owner:** Platform Team  
**Last Updated:** 2026-01-27
