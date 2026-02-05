---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_31527b_Sovereign_Infrastructure_QA"
original_path: "Project_Documentations/03_Testing/Components/Sovereign_Infrastructure_QA.md"
migration_date: "2026-01-31"
---

# Sovereign Infrastructure Qa

> *From 📙 O Território Físico | Source: `Project_Documentations/03_Testing/Components/Sovereign_Infrastructure_QA.md`*

---

# 🏗️ Sovereign Infrastructure QA

## 1. Component Overview

- **Name**: Sovereign Infrastructure (Node v4)
- **Target**: `192.168.1.83` (Linux/Podman)
- **Responsibility**: Hosting the Guardian Agent v4.0 securely, ensuring data persistence (Neural Root), and accepting remote commands via SSH/Tunnels.

## 2. ATTD Scenarios

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| INFRA-01 | Pulse Check | Container `guardian-sovereign-v4` is running | `guardian-cli pulse` or `version` called | Return Version 2.0.0+ and Status OK |
| INFRA-02 | Ledger Write | Database connected | `guardian-cli ledger water <entity>` called | Persist `RootDepth` and `LastWatering` to MongoDB |
| INFRA-03 | Engine Init | Isis Mode enabled | `guardian-cli scan db` called | Initialize plugins without AWS credentials |
| INFRA-04 | Resilience | Container restarted | History/Ledger data | Data persists (Volume mounted) |

## 3. Test Pyramid Implementation

### 🧱 Unit Tests (Configuration)

- **Scope**: Dockerfile, Podman Scripts.
- **Verification**: `scripts/remote_build_v4.sh` dry-run (implicit).
- **Status**: ✅ Validated via Deployment Success.

### 🔗 Integration Tests (Code Level)

- **File**: `src/guardian_cli_go/cmd/guardian-cli/integration_v4_test.go`
- **Scope**: Validates `LedgerClient` and `IdentityController` against the real MongoDB instance.
- **Command**:

  ```bash
  # Remote Execution
  ssh villeneuve@192.168.1.83 "cd /opt/guardian-agent/src/guardian_cli_go && go test -tags=integration -v ./cmd/guardian-cli/..."
  ```

### 👁️ E2E / System Tests (Scripts)

- **Scripts**:
  - `scripts/verify_v4_e2e.sh`: Smoke test (Pulse, Auth, Simple Water).
  - `scripts/verify_v4_advanced.sh`: Deep dive (Scanner Engine, Input Validation, Metrics).

- **Execution**:

  ```bash
  bash scripts/verify_v4_advanced.sh
  ```

- **Validation Checklist**:
  - [x] Pulse Active
  - [x] Ledger Writes Confirmed
  - [x] Scanner Engine (Isis) Runs
  - [x] Resources: <1% CPU, <50MB RAM
