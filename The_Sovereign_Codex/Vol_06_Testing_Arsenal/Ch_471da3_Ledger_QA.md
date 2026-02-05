---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_471da3_Ledger_QA"
original_path: "Project_Documentations/03_Testing/Components/Ledger_QA.md"
migration_date: "2026-01-31"
---

# Ledger Qa

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Components/Ledger_QA.md`*

---

# 📒 Ledger Component QA

## 1. Component Overview

- **Name**: Ledger (Neural Root)
- **Source**: `src/guardian_cli_go/internal/ledger/`, `cmd/guardian-cli/ledger_cmd.go`
- **Responsibility**: Persistent state management for the Biomimetic System. Tracks Entropic Decay (Wither), Financial Value (Seiva), and Trust Scores (Root Depth).

## 2. ATTD Scenarios

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| LDG-01 | Water Entity | Existing Entity with decayed Trust | `ledger water <id>` command | Restore Trust to 1.0, Update Timestamp |
| LDG-02 | Set Value | Application ID | `ledger set-value --revenue 5000` | Update RevenueAtRiskPerHour field |
| LDG-03 | List Apps | Multiple registered apps | `ledger list-apps` | Display Name, ID, Revenue, and Criticality |
| LDG-04 | Report | System State | `ledger report` | Calculate aggregated ecosystem value (R$ / Hour) |

## 3. Test Pyramid Implementation

### 🧱 Unit Tests

- **File**: `src/guardian_cli_go/internal/ledger/ledger_test.go` (if exists) / `scanners_test.go`
- **Status**: ⚠️ Pending specific unit tests (Relies on Integration).

### 🔗 Integration Tests

- **File**: `src/guardian_cli_go/cmd/guardian-cli/integration_v4_test.go`
- **Logic**:
    1. Connects to `ledger_entities` collection.
    2. Writes a test entity.
    3. Verifies `RootDepth` is written correctly.
    4. loads `IdentityController` to verify business logic interpretation of the DB data.

### 👁️ E2E / System Tests

- **Verification**:

    ```bash
    # Water Command
    ./guardian-cli ledger water start-up-entity
    
    # Financial Grafting
    ./guardian-cli ledger set-value production-app --revenue 10000.00
    
    # Reporting
    ./guardian-cli ledger report
    ```
