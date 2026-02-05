---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_6ce834_00_QA_STRUCTURE_GUIDE"
original_path: "Project_Documentations/03_Testing/Components/00_QA_STRUCTURE_GUIDE.md"
migration_date: "2026-01-31"
---

# 00 Qa Structure Guide

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Components/00_QA_STRUCTURE_GUIDE.md`*

---

# 🏗️ QA Structure Guide: Component-Based Testing

> **Objective**: Ensure every developed code component has a clear audit trail from ATTD definition to Test Pyramid implementation.

## 📂 Structure

All component QA documentation resides in:
`Project_Documentations/02_Testing/Components/`

Naming convention: `[ComponentName]_QA.md` (e.g., `IdentityController_QA.md`)

## 📄 File Template

Each component QA file must follow this structure:

### 1. Component Overview

- **Name**: Component Name
- **Source**: `path/to/source.go`
- **Responsibility**: Brief description of what this component does.

### 2. ATTD Scenarios (The Contract)

Define the behavioral expectations **before** looking at the code.

| ID | Scenario | Given (Context) | When (Action) | Then (Outcome) |
|----|----------|-----------------|---------------|----------------|
| CMP-01 | Happy Path | Context X | Action Y | Result Z |
| CMP-02 | Edge Case | Context A | Action B | Error C |

### 3. Test Pyramid Implementation (The Proof)

#### 🧱 Unit Tests (Base)

- **File**: `path/to/component_test.go`
- **Coverage Target**: e.g., 90%
- **Key Functions Tested**:
  - `FunctionA`: Covered by `TestFunctionA`
  - `FunctionB`: Covered by `TestFunctionB`

#### 🔗 Integration Tests (Middle)

- **Dependencies**: MongoDB, External APIs, internal interactions.
- **Strategy**: How is this component verified with its dependencies? (e.g., TestContainers, Mock DB, Real Call)

#### 👁️ E2E / System Tests (Top)

- **CLI Command**: If this component drives a CLI command, list it.
- **Verification**: How to verify it works in a deployed environment (e.g., `guardian-cli scan`).

---

## 🔍 Validation Checklist

- [ ] ATTD table covers all critical business logic?
- [ ] Unit tests exist and pass?
- [ ] Integration strategy is defined?
- [ ] E2E connection is identified?
