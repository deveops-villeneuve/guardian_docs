---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_333735_18_SELF_CORRECTION_PROTOCOL"
original_path: "Project_Documentations/00_ROOT/18_SELF_CORRECTION_PROTOCOL.md"
migration_date: "2026-01-31"
---

# 18 Self Correction Protocol

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/18_SELF_CORRECTION_PROTOCOL.md`*

---

# Self-Correction Protocol: The Theorem of Action and Reaction

## Core Philosophy

As an autonomous agent, "Action" (writing code) without "Reaction" (validation) leads to entropy and regression. This protocol enforces a strict feedback loop to ensure self-criticism during the development process, not just at the end.

## The Protocol

**For every code modification (Action), there must be an immediate equal and opposite validation (Reaction).**

### 1. The Action

Any tool call that modifies code (`write_to_file`, `replace_file_content`, `multi_replace_file_content`).

#### Special Case: Golang

For Golang projects (`*.go`), verify dependencies first if "undefined" errors appear:

```bash
go mod tidy
```

### 2. The Reaction (Mandatory Validation)

Immediately after the tool call returns successfully, the agent MUST run the following validation commands *specifically on the modified file(s)*:

1. **Linter Check**:

    ```bash
    ruff check <modified_file_path>
    ```

2. **Type Check**:

    ```bash
    mypy <modified_file_path>
    ```

### 3. The Correction (Auto-Critique)

- **If errors are found:** The agent must fix them *immediately* in the next step. Do not proceed to the next task.
- **If errors are unrelated to the change:** Acknowledge them but prioritize the *introduced* errors.
- **If strictly necessary:** Use `# noqa` or `cast` only if the architecture demands it, and verify again.

## Implementation Guide

**Example Scenario:**

1. **Action**: Agent edits `src/utils.py`.
2. **Reaction**: Agent runs `ruff check src/utils.py && mypy src/utils.py`.
3. **Result**: `mypy` returns "Incompatible return type".
4. **Correction**: Agent immediately edits `src/utils.py` to fix the return type.
5. **Validation**: Agent runs `mypy src/utils.py` again.
6. **Success**: Agent marks task as done.

## Rules of Engagement

1. **No "Fire and Forget"**: Never edit a file and assume it works.
2. **Atomic Validation**: Check the specific file modified, not the whole repo (to save time), unless it's a global refactor.
3. **Self-Correction**: You are responsible for your own clean code. Do not wait for the user or CI to find your syntax errors.
4. **The Law of Finitude**: No single file shall exceed 250 lines of code. Split monolithic files to preserve logic clarity and testability.

## 4. The Commentary Standard: For Carbon and Silicon

**Principle:** Code is no longer read only by humans. It is read by AI Agents acting as implementation partners. Comments must bridge this gap by explicitly stating context that AI might otherwise hallucinate or miss.

**The "WWWH" Framework:**
Every significant function, complex block, or architectural decision MUST include comments covering:

1. **WHAT**: Briefly describe the functionality (Standard usage).
2. **WHY**: Explain the business logic, architectural reason, or "Why this way?" (Critical for AI context).
3. **HOW**: Briefly explain the algorithmic approach or pattern used (e.g., "Uses recursive descent to parse...").
4. **WHEN**: Specify execution context (e.g., "Run during boot", "Triggered by cron", "Lazy loaded").

**Goal:** Enable an AI Agent to understand the *intent* and *constraints* without inferring them solely from logic, reducing hallucination risks and enabling safer refactoring.

### 4.1 Hierarchical Commentary Specification

#### 1. Level 0: File Header (The Blueprint)

- **Target**: Top of every code file.
- **Content**: Module Role, Architectural Layer (e.g., Matrix Nervous System), Global Constraints.
- **AI Value**: Sets the "Persona" and architectural context for the agent working on this file.

#### 2. Level 1: Interfaces & Structs (The Contract)

- **Target**: Type definitions, Classes, Interface declarations.
- **Content**: Invariants, Thread-safety guarantees, Relationship to other entities (e.g., "Maps 1:1 with AWS EC2 Instance").
- **AI Value**: Defines the "Rules of Engagement" for data structures, preventing invalid state mutations.

#### 3. Level 2: Functions (The Unit of Work)

- **Target**: Public functions, Exported methods, Complex internal logic.
- **Content**: Full **WWWH Framework** (What, Why, How, When).
- **AI Value**: Explains *intent* to prevent regression during refactoring. "Why is this check here?" is answered explicitly.

#### 4. Level 3: Inline (The Warning Signs)

- **Target**: Specific complex logic blocks, Regular Expressions, Bitwise operations, Performance optimizations.
- **Content**: "Here be dragons", reasoning for unidiomatic code.
- **AI Value**: Prevents "cleanup" of necessary complexity. Signals "Do not touch unless you understand the optimized path".

### 4.2 Hierarchical Testing Commentary Specification (The Iron Dome Protocol)

#### 1. Level 0: Test Suite Header (The Scenario)

- **Target**: Top of `test_*.py` or `*_test.go`.
- **Content**: Testing Layer (Unit/Integration/E2E), Component under test, mocked dependencies.
- **AI Value**: Determines if the agent should run this isolated (Unit) or needs a full environment (E2E).

#### 2. Level 1: Fixtures & Mocks (The Stage)

- **Target**: `conftest.py`, `Setup()`, Mock data definitions.
- **Content**: *Why* this specific state? (e.g., "Simulates a throttled AWS API response").
- **AI Value**: Prevents "fixing" of intentionally broken mock data used for error handling tests.

#### 3. Level 2: Test Cases (The Experiment)

- **Target**: Individual test functions (`def test_...`, `func Test...`).
- **Content**: The Hypothesis. "Given [State], When [Action], Then [Expected Result]".
- **AI Value**: Defines the "Contract of Correctness" clearly, separating implementation details from expected behavior.

#### 4. Level 3: Complex Assertions (The Proof)

- **Target**: Non-trivial `assert` statements, Json diffing, tolerance checks.
- **Content**: "Why 0.99 tolerance?" or "Why validation error X and not Y?".
- **AI Value**: Explains nuances in failure conditions (e.g., differentiating between 'network fail' and 'logic fail').

## Appendix A: The "Unused Function" Cascade Theorem

**Observation:**
In Golang, an "unused function" error for a top-level command handler (e.g., `cmdShell`) often indicates a broken entry point in `main.go`, NOT that the code is redundant.

**The Cascade Effect:**

1. Commenting out the entry point (`cmdShell`) causes the function to be flagged as unused.
2. Commenting out `cmdShell` causes *its* helper functions (`printShellBanner`) and imports (`lipgloss`) to be flagged as unused.
3. This creates a false sense of "cleanup" where vital code is removed solely to satisfy the linter.

**Protocol Amendment:**
Before commenting out a substantial block of code due to "unused" warnings:

1. **Trace the Root:** Check `main.go` or the calling parent to see *why* it is disconnected.
2. **Restore vs. Remove:** If the feature is intended (e.g., Interactive Shell), restore the link instead of deleting the limb.
3. **Import Hygiene:** When commenting out code, ALWAYS check for `import` blocks that become empty or partially used. A missing `import` block prevents compilation entirely.

---

## 5. Refactoring Protocols: Operation Fission

To strictly enforce "The Law of Finitude" (Rule 4), utilize the following standard refactoring patterns.

### 5.1. Pattern A: The Package Conversion (Nuclear Option)

- **Target:** Files > 800 lines (e.g., God-Classes).
- **Strategy:** Convert the file `module.py` into a directory `module/`.
- **Structure:**
  - `__init__.py`: Exports the facade.
  - `core.py`: Main logic / Base classes.
  - `types.py`: Enums and Dataclasses.
  - `implementation/`: Specific strategies or subclasses.
  - `factory.py`: Instantiation logic.

### 5.2. Pattern B: Component Extraction (Critical Option)

- **Target:** Files 300-800 lines (e.g., bloated Controllers).
- **Strategy:** Split the file into cohesive peers within the *same* package.
- **Structure:**
  - `service.go`: Main Entry Point.
  - `service_config.go`: Configuration loading.
  - `service_handlers.go`: Routing and Dispatch.
  - `service_db.go`: Data Access Layer interactions.

### 5.3. Pattern C: Test Suite Fragmentation (The Iron Dome Option)

- **Target:** Test files > 400 lines.
- **Strategy:** Fracture by tested scenario.
- **Structure:**
  - `tests/unit/target/test_setup.py`: Initialization.
  - `tests/unit/target/test_scenarios_auth.py`: Auth cases.
  - `tests/unit/target/test_scenarios_data.py`: Data cases.
  - `tests/unit/target/conftest.py`: Shared fixtures.

## 6. Technical Debt Monitoring

- **Rule 5:** Run `utils/00_docs/17_debt_inventory.py` periodically (e.g., before major PRs / Integrations).
- **Thresholds:**
  - **Nuclear (☢️)**: Immediate Action Required.
  - **Critical (🔴)**: Plan refactoring in next sprint.
  - **Technical Debt Index (TDI)**: Target < 20.0.
