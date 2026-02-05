---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_00cef5_15_Knowledge_19_CONCEPTUAL_ARCHITECTURE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_19_CONCEPTUAL_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 19 Conceptual Architecture

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_19_CONCEPTUAL_ARCHITECTURE.md`*

---

# 19 - Conceptual Architecture (The Connective Tissue)

> **Meta-Context**: This document is designed to help AI models connect the dots between the distinct modules. It defines the *relationships* and *data flows* that turn separate files into a cohesive organism.

## 1. The Biological Metaphor (Mapping)

To understand the Guardian, map these biological functions to their code equivalents:

| Biological Function | Technical Component | Code Path |
| :--- | :--- | :--- |
| **Consciousness (Perception)** | Ledger Ingestion Loop | `scan_run.go` -> `engine.IngestDiscovery()` |
| **Memory (Long-Term)** | MongoDB Graph | `internal/mongodb/ledger_schemas.go` |
| **Judgment (Valuation)** | Oracle Engine | `internal/ledger/valuation.go` |
| **Immune System (Defense)** | Identity/Session | `internal/identity/session.go` |
| **Nervous System (Reflexes)** | Matrix/Events | `internal/matrix/event.go` |

## 2. The Feedback Loop (The "Life" Cycle)

The system is not linear; it is circular.

1. **Stimulus**: A User deploys a new EC2 instance (`scan`).
2. **Perception**: The Scanner detects the tag `tier:critical`.
3. **Valuation**: The Oracle calculates `Revenue = $100k/hr`.
4. **Reaction**:
    * If `UserTrust < 0.5` (Decayed): **BLOCK** changes.
    * If `UserTrust > 0.8` (Healthy): **ALLOW** and **MONITOR**.

## 3. The Value hierarchy (The "Why")

Why does the code exist? The hierarchy of needs for the Guardian:

1. **Survival** (Base): Ensure the platform (K3s) is running. (`germinate`)
2. **Sovereignty** (Safety): Ensure no external dependencies control the keys. (`certificate.py`)
3. **Economy** (Growth): Ensure `RevenueAtRisk` is minimized. (`ledger`)

## 4. Cross-Module Synapses

* **Identity <-> Ledger**: Identity checks Ledger for "Ownership" before granting access.
* **Isis <-> Ledger**: Isis consults Ledger's "Valuation" before shutting down resources (Cost vs. Risk).
* **Scanner <-> Matrix**: Scanner feeds raw data; Matrix filters "Fast Path" events.

## 5. Temporal Dynamics (Time)

The system changes behavior over time:

* **Sessions**: Decay (Entropy).
* **Infrastructure**: Accumulates "Drift" (Mutation).
* **Knowledge**: Grows via "NotebookLM" (Learning).

---
**Model Instruction**: When generating mental maps, use these relationships to draw the connecting lines. The "Nodes" are the modules; these "sections" are the "Edges" (connections).
