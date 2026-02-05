---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_3627cc_PHASE_5_ARCHITECTURE"
original_path: "Project_Documentations/16_Mockups_ISIS/PHASE_5_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Phase 5 Architecture

> *From 📙 O Território Físico | Source: `Project_Documentations/16_Mockups_ISIS/PHASE_5_ARCHITECTURE.md`*

---

# ISIS Mirror World Architecture (Phase 5)

## Overview

The **ISIS Mirror World** is a simulated environment ("Sandbox") that allows the Guardian Agent to test hypotheses, inject faults, and validate remediations without affecting production infrastructure ("Osiris" or "Maat" layers).

## Component Interaction

```mermaid
sequenceDiagram
    participant User as Human/LLM
    participant MCP as MCP Server
    participant API as Guardian API
    participant ISIS as ISIS Engine (Mirror)

    User->>MCP: Start Simulation (Ransomware)
    MCP->>API: POST /v1/isis/session
    API->>ISIS: Initialize Context (UUID)
    ISIS-->>API: Session ID: 550e8400-e29b
    API-->>MCP: { session_id, status: ACTIVE }
    MCP-->>User: Simulation Started (Safe Mode)

    User->>MCP: What if I isolate instance i-123?
    MCP->>API: POST /v1/isis/limit/what-if
    API->>ISIS: Simulate Action (Dry Run)
    ISIS-->>API: Predicted Impact: Low Risk
    API-->>MCP: { prediction: Success }
    MCP-->>User: Safe to proceed.
```

## MCP Tools Integration

### 1. `isis.start_simulation`

Creates the boundary between Reality and Mirror.

```mermaid
graph TD
    A[Start Tool] --> B{Scenario Type?}
    B -->|Ransomware| C[Load Attack Pattern]
    B -->|Network Leak| D[Load Misconfiguration]
    C --> E[Create Session]
    D --> E
    E --> F[Return Session Token]
```

### 2. `isis.inject_scenario`

Injects dynamic state changes into the running simulation.

* **Usage:** Testing how the system reacts to sudden changes (e.g., "S3 Bucket becomes Public").
* **Mechanism:** Updates the ephemeral state in the `ISIS` memory, unrelated to MongoDB production data.

### 3. `isis.run_what_if`

Predictive analysis engine.

* **Input:** Proposed Remediation (e.g., "Revoke IAM Keys").
* **Output:** Blast Radius & Side Effects.
