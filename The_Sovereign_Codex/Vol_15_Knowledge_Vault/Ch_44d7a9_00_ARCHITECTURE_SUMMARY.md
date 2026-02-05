---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_44d7a9_00_ARCHITECTURE_SUMMARY"
original_path: "Project_Documentations/15_Knowledge/NotebookLM/00_ARCHITECTURE_SUMMARY.md"
migration_date: "2026-01-31"
---

# 00 Architecture Summary

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/15_Knowledge/NotebookLM/00_ARCHITECTURE_SUMMARY.md`*

---

# Guardian Agent Architecture Summary

## High-Level Design

```
┌─────────────────────────────────────────────────────────────┐
│                    Guardian Agent Enterprise                 │
├─────────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐ │
│  │  Python CLI │  │   Go CLI    │  │   FastAPI Gateway   │ │
│  └──────┬──────┘  └──────┬──────┘  └──────────┬──────────┘ │
│         └────────────────┼────────────────────┘             │
│                          ▼                                   │
│  ┌───────────────────────────────────────────────────────┐  │
│  │                    Matrix Bus                          │  │
│  │            (Redis/gRPC Pub/Sub)                       │  │
│  └───────────────────────────────────────────────────────┘  │
│                          │                                   │
│    ┌─────────────────────┼─────────────────────┐            │
│    ▼                     ▼                     ▼            │
│  ┌────────┐  ┌─────────────────────┐  ┌─────────────────┐  │
│  │Sentinel│  │   The Chronicler    │  │   Drift Oracle  │  │
│  │(eBPF)  │  │     (MongoDB)       │  │   (Entropy)     │  │
│  └────────┘  └─────────────────────┘  └─────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

## Key Patterns

### Scanner Pattern (Python)
- BaseScanner → Composite → SubScanners
- Findings with severity, compliance tags
- Auto-remediation via Architect

### Sovereignty Pattern (Go)
- Hardware DNA → KMS Binding → Decree Enforcement
- Suture for migration, Purge for invalidation
- Heritage Plan for succession

### Governance Pattern
- Decrees (JSON) define rules
- Antigravity Webhook enforces
- TrustScore gates access

## Data Flow

1. **Scan**: Scanner → Findings → Ledger
2. **Analyze**: Drift Oracle → Entropy Calculation
3. **Remediate**: Architect → IaC Templates
4. **Persist**: Chronicler → MongoDB
5. **Alert**: Nerve → Telegram/Signal
