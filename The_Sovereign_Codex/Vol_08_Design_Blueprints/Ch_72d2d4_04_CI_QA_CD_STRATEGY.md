---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_72d2d4_04_CI_QA_CD_STRATEGY"
original_path: "Project_Documentations/05_Design/04_CI_QA_CD_STRATEGY.md"
migration_date: "2026-01-31"
---

# 04 Ci Qa Cd Strategy

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/04_CI_QA_CD_STRATEGY.md`*

---

# 04. CI / Q.A / CD Strategy

## 🛠️ Quality Assurance (QA) & Testing Architecture

We follow the **Testing Pyramid** approach, heavily reinforced by behavior-driven development (BDD) principles via ATDD (Acceptance Test-Driven Development).

### 1. Test Layers
- **Unit Tests (L1)**: Isolated tests per class/function.
    - **Tool**: `pytest`
    - **Coverage Target**: >88% (Mandatory for new code)
    - **Mocking**: Strict isolation (no real network/disk access).
- **Integration Tests (L2)**: Service-to-Service interaction.
    - **Focus**: Redis, Database, and internal API calls.
    - **Tool**: `testcontainers` or `podman-compose`.
- **E2E / ATDD (L3)**: Full user scenarios.
    - **Example**: "As a user, when I scan 'us-east-1', I should see a report."
    - **Tool**: Custom test harness running against a local stack.

### 2. Advanced QA Techniques
- **Mutation Testing**: We use `mutmut` to ensure our tests are actually testing logic, not just covering lines. We break the code intentionally and verify the tests fail.
- **Stress Testing**: We use `Locust` to simulate high-load scanning events (1000s of resources) to verify memory stability.

---

## 🚀 Continuous Integration (CI) Pipeline

The CI pipeline is the gatekeeper. No code reaches `main` without passing these gates.

### 🛑 Gate 1: Pre-Commit (Local)
Developers must run `pre-commit` locally.
- `black` (Formatting)
- `flake8` (Style)
- `mypy` (Type Checking)
- `detect-secrets` (Security)

### 🏗️ Gate 2: Build & Unit Test (CI Server)
Triggered on **Pull Request**.
1.  **Format Check**: Fails if `black` would make changes.
2.  **Lint Check**: Fails on any flake8 violation.
3.  **Unit Tests**: Runs `pytest`. Fails if any test fails or coverage < 88%.
4.  **Security Scan**: Runs `bandit` to check for python security issues.

### 🛡️ Gate 3: Integration & Mutation (Nightly/Merge)
Triggered on **Merge** or **Nightly**.
1.  **Container Build**: Builds the `guardian-agent` Docker image.
2.  **E2E Tests**: Spins up the container and runs smoke tests.
3.  **Mutation Run**: Runs `mutmut` on critical paths.

---

## 🚢 Continuous Delivery (CD) Strategy

### Release Flow
- **Versioning**: Semantic Versioning (SemVer).
- **Artifacts**: Docker Images tagged with `vX.Y.Z` and `sha-hash`.

### Environment Stages
1.  **Dev/Local**: Podman-based, developer-controlled.
2.  **Staging**: Automated deploy from `develop` branch. Used for UAT (User Acceptance Testing).
3.  **Production**: Manual promotion of a tested image from Staging.

### Rollback Strategy
- **Immutable Infrastructure**: We do not patch containers. We roll back to the previous Docker tag (`vX.Y.Z-1`).
- **Database Migrations**: Backward compatible schema changes only.

---

## 📜 Definition of Done (DoD)

A feature is "Done" ONLY when:
1.  [ ] Code is written and formatted.
2.  [ ] Unit tests pass with >88% coverage.
3.  [ ] No new linter or bandit errors.
4.  [ ] Documentation (Docstrings + Markdown) is updated.
5.  [ ] PR is approved by at least 1 peer.
