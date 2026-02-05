---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_6f67d5_NEURAL_CORE_TEST_PLAN"
original_path: "Project_Documentations/03_Testing/Planning/NEURAL_CORE_TEST_PLAN.md"
migration_date: "2026-01-31"
---

# Neural Core Test Plan

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Planning/NEURAL_CORE_TEST_PLAN.md`*

---

# 🛡️ Neural Core & Plugins: Testing Strategy (The Missing Link)

> **Context**: GDS v5.x (Go Implementation)
> **Goal**: Achieve parity with Python testing standards (Level 4 Maturity).

## 1. 🏗️ Phase 1: Foundation (Scaffolding)

*Objective: Prepare the battlefield.*

- [ ] **Directory Mirroring**: Create test directories matching `src/guardian_cli_go/internal/`.
  - `tests/unit/go/neural/`
  - `tests/unit/go/plugins/`
- [ ] **Dependency Check**: Ensure `stretchr/testify` is available in `go.mod` (for assertions) or decide on pure Stdlib.
  - *Decision*: Pure Stdlib is preferred by `GOLANG_CODING_STANDARDS.md`, but `testify/assert` speeds up "Given/When/Then".
  - *Proposed*: Use standard `testing` package with Table-Driven Tests (as per Standards).

## 2. 🧠 Phase 2: Neural Core Verification (Unit)

*Objective: Validate the Math and Logic.*

### A. Drift Oracle ($H_{drift}$)

- **Target**: `drift_oracle.go`
- **Scenarios**:
    1. **Zero Entropy**: Perfect system state ($H = 0$).
    2. **High Entropy**: Chaos input ($H > Threshold$).
    3. **Boundary Check**: Empty inputs, massive inputs.

### B. Vaccine Registry (Memory)

- **Target**: `vaccine_registry.go`
- **Scenarios**:
    1. **Registration**: Storing a valid vaccine.
    2. **Retrieval**: Getting by ID.
    3. **Duplicate**: Handling collision.
    4. **Immutability**: Ensuring retrieved pointers don't corrupt store.

### C. Chimera Orchestrator (The Loop)

- **Target**: `chimera_orchestrator.go`
- **Scenarios**:
    1. **Feedback Loop**: Red Team attack -> Blue Team defense trigger.
    2. **Termination**: Context cancellation handling (prevent zombie goroutines).

## 3. 🧩 Phase 3: Plugin System Verification (Unit)

*Objective: Validate Extensibility and Safety.*

### A. Registry Engine

- **Target**: `registry.go`
- **Scenarios**:
    1. **Singleton**: verifying only one registry exists.
    2. **Inheritance**: Root Decree -> Child Decree override logic.
    3. **Unknown Plugin**: Graceful error handling.

### B. Core Plugins

- **The Diplomat**: Test HMAC generation (without real network).
- **Chaos Virus**: **CRITICAL**: Verify `SafetyLock` works (never runs if Env != DOJO).

## 4. 🔄 Phase 4: Integration (The Wireup)

*Objective: Verify they talk to each other.*

- [ ] **CLI Wiring**: Test `deploy --neural` logic (mocked).
- [ ] **Decree Loading**: Validate `ActivateGDSv5Suite.json` parsing.

## 5. 📜 Phase 5: Documentation & CI

*Objective: Seal the Truth.*

- [ ] **Update Index**: Link new tests in `02_Testing/INDEX.md`.
- [ ] **CI Pipeline**: Update `checking_system.sh` or GitHub Actions to run `go test ./...`.

---

**Protocol**: Every test file must end with detailed comments explaining *what* is being tested, adhering to the "Guard Rails".
