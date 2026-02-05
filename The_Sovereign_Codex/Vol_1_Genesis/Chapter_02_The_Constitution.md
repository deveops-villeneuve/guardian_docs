---
codex: Guardian Agent Enterprise
volume: "Vol_1_Genesis"
volume_title: "Gênese & Estratégia"
chapter: 2
chapter_title: "The Constitution"
original_source: "01_TRUTH_DIRECTIVE.md"
migration_date: "2026-01-31"
semantic_tags:
  - guardian
  - sovereign
  - cloud-security
  - 1-genesis
---

# Chapter 2: The Constitution

> *From 📕 Gênese & Estratégia*

---

# 📜 The Truth Directive (Diretriz da Verdade)

> **"A documentation that lies is worse than no documentation at all."**

This directive establishes the **Law of Synchronization** for the 17 Pillars of the Guardian Agent Enterprise. To prevent "Dangerous Gaps", every folder must adhere to its specific update protocol.

## 🏛️ The 17 Pillars of Truth

| Pillar | Name | Source of Truth | Sync Protocol | Critical Gap Risk |
|--------|------|-----------------|---------------|-------------------|
| **00** | `ROOT` | Project Meta-Data | **Manual** (Constitution) | 🔴 CRITICAL |
| **01** | `FFM` | Strategic Roadmap | **Manual** (Vision) | 🟠 HIGH |
| **02** | `Testing` | Source Code (`tests/`) | **AUTOMATED** (`run_cycle.py`) | 🔴 CRITICAL |
| **03** | `Architecture` | Terraform/Docker | **Manual** (Design Check) | 🔴 CRITICAL |
| **04** | `As_Is` | Current State Audit | **Manual** (Snapshot) | 🟡 MODERATE |
| **05** | `Design` | System Specs | **Manual** (Pre-Code) | 🟠 HIGH |
| **06** | `Cycles` | Sprint Logs + Cycle History | **AUTOMATED** (`run_cycle.py`) | 🟢 LOW |
| **07** | `Components` | Components Library | **Manual** (Catalog) | 🟡 MODERATE |
| **08** | `Technical` | Deep Dives | **Manual** (Knowledge) | 🟢 LOW |
| **09** | `Guides` | Usage Manuals | **Manual** (User Facing) | 🟠 HIGH |
| **10** | `Planning` | Backlog/Tasks | **Reflects** `task.md` | 🟡 MODERATE |
| **11** | `Reports` | Output Artifacts | **Generated** (Reports) | 🟢 LOW |
| **12** | `Schema_Horus_Protocol` | AWS botocore | **AUTOMATED** (botocore sync) | 🔴 CRITICAL |
| **13** | `Historical` | Archive | **Static** (ReadOnly) | ⚪ NONE |
| **14** | `Genesis` | Origin Story | **Static** (ReadOnly) | ⚪ NONE |
| **15** | `Knowledge` | R&D/Learnings | **Manual** (Wiki) | 🟢 LOW |
| **16** | `Mockups_ISIS` | Mirror of Horus | **AUTOMATED** (ISIS generator) | 🔴 CRITICAL |

---

## 🔄 The Cycle Workflow

The Documentation Cycle ensures all pillars stay synchronized:

```
┌─────────────────────────────────────────────────────────────┐
│                    DOCUMENTATION CYCLE                       │
│                                                              │
│   python utils/00_docs/run_cycle.py                         │
│                                                              │
│   00_ROOT → 01_FFM → 02_Testing → ... → 16_ISIS → CYCLE     │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🛡️ Protocol "Zero Gap"

To ensure this integrity:

1. **Code Change = Doc Change**:
   - If you touch `tests/`, run `python utils/00_docs/run_cycle.py`
   - If you add a schema, it auto-syncs via Horus Protocol
   - If you change architecture, MUST update `03_Architecture`

2. **The "Index" Law**:
   - Every folder MUST contain an `INDEX.md` that explains its contents
   - No "Orphan Folders" (Empty folders are forbidden)

3. **Verification**:
   - Run `python utils/00_docs/12_validate_final.py` before any Release
   - Check health score: Target is **100%**

---

## 📊 Current Metrics

| Metric | Value |
|--------|-------|
| Pillars | 17 |
| Source Files (Python) | 927 |
| Source Files (Go) | 92 |
| Test Files | 2,162 |
| Horus Schemas | 21,744 |
| ISIS Mocks | 21,744 |
| Documentation Health | 100% |

---

*Updated: 2026-01-02 | Release 06 - Justo e Perfeito*
