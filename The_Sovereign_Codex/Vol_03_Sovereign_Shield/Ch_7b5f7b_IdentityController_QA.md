---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_7b5f7b_IdentityController_QA"
original_path: "Project_Documentations/03_Testing/Components/IdentityController_QA.md"
migration_date: "2026-01-31"
---

# Identitycontroller Qa

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/03_Testing/Components/IdentityController_QA.md`*

---

# 🛡️ IdentityController QA

## 1. Component Overview

- **Name**: IdentityController
- **Source**: `src/guardian_cli_go/internal/identity/controller.go`
- **Responsibility**: Manages Identity Trust Scores (Root Depth), Wither Algorithm (Trust Decay), and Dynamic TTL calculation for authentication tokens.

## 2. ATTD Scenarios

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| IDT-01 | High Trust TTL | Identity with RootDepth 0.9 (User) | `CalculateDynamicTTL` called | Return ~216h (High Duration) |
| IDT-02 | Low Trust TTL | Identity with RootDepth 0.1 (New) | `CalculateDynamicTTL` called | Return ~7h (Minimum Duration) |
| IDT-03 | Wither Calculation | Last update was 24h ago | `GetIdentityProfile` called | Apply decay (-0.01 per day), update Score |
| IDT-04 | Critical Identity | Identity tagged "Critical" | `CalculateDynamicTTL` called | Enforce strict max TTL despite high trust |

## 3. Test Pyramid Implementation

### 🧱 Unit Tests

- **File**: `src/guardian_cli_go/internal/identity/controller_test.go`
- **Status**: ✅ Implemented
- **Coverage**: 100%

**Key Tests:**

- `TestCalculateDynamicTTL`: Verifies linear interpolation between Min/Max TTL based on Trust.
- `TestWitherDecay`: Mocks time passage to verify trust score reduction.

### 🔗 Integration Tests

- **Dependencies**: MongoDB (`ledger_entities` collection).
- **Strategy**:
  - The `IdentityController` uses a `LedgerClient` interface.
  - Integration is verified via `guardian-cli ledger water` command which uses this controller to reset decay.
  - **Test File**: `cmd/guardian-cli/ledger_cmd_test.go` (Mocked DB) or `test/integration/ledger_flow_test.go` (Real DB).

### 👁️ E2E / System Tests

- **Command**: `guardian-cli pulse` (Visualizes Identity Trust) and `guardian-cli ledger water`.
- **Manual Verification**:
    1. Check Pulse TUI for current Trust Score.
    2. Wait 24h (or simulate).
    3. Verify Trust Score dropped (Wither).
    4. Run `guardian-cli ledger water <id>`.
    5. Verify Trust Score restored.
