---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_9ebb6f_03_IMPLEMENTATION_PLAN_MATURITY"
original_path: "Project_Documentations/05_Design/03_IMPLEMENTATION_PLAN_MATURITY.md"
migration_date: "2026-01-31"
---

# 03 Implementation Plan Maturity

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/03_IMPLEMENTATION_PLAN_MATURITY.md`*

---

# 03. Maturity Model & Implementation Roadmap

## 📈 Maturity Model: The 5 Phases

We will assess the project's state against this 5-Level Capability Maturity Model (CMM).

| Level | Name | Description | Indicators |
|:---|:---|:---|:---|
| **1** | **Ad-hoc (Current)** | Works but fragile. Mixed patterns. | Flat file scanners, inconsistent testing, manual deployments. |
| **2** | **Structured** | Standardized patterns enforced. | 100% Composite Pattern, Organized Tests, CI Basic Gates. |
| **3** | **Managed** | Quality and metrics driven. | High Test Coverage (>80%), Automated Security Scans, Dashboards. |
| **4** | **Optimized** | High performance and scalability. | Async/Parallel scans, Caching, K8s Scale-out. |
| **5** | **AI-Native** | Self-healing and autonomous. | Auto-remediation, Predictive Anomaly Detection enabled. |

---

## 🛤️ Implementation Roadmap

### Phase 1: Stabilization (Target: Level 2)
**Goal**: Pay down critical technical debt to prevent "broken windows".
- [x] **Restructure Test Suite**: Move `tests/unit/*.py` to `tests/unit/scanner/{category}/{service}/`.
- [x] **Enforce Linters**: Setup `pre-commit` with Black, Flake8, and MyPy.
- [x] **Convert "Flat" Scanners**: Take flat files in `compute/` (like `autoscaling_scanner.py`) and convert to Composite Pattern.

### Phase 2: Structural Refactoring (Target: Level 2+)
**Goal**: Tackle the "Uncategorized" elephant.
- [x] **Inventory "Uncategorized"**: Classify the 258 files into buckets (Storage, Network, DB, etc.).
- [/] **Migration Sprints**: Move 50 files per sprint into `src/guardian_agent/scanner/{category}/` (Sprint 1-7 Complete).
- [ ] **Standardize Interfaces**: Ensure all moved scanners inherit from `BaseSubScanner`.

### Phase 3: Quality & Automation (Target: Level 3)
**Goal**: Trust the code.
- [ ] **Coverage Campaign**: Increase Unit Test coverage to >80%.
- [ ] **Integration Tests**: Add Docker-based integration tests for DB and Redis.
- [ ] **CI Pipeline**: Implement Jenkins/GitHub Actions workflow.

### Phase 4: Intelligence & Optimization (Target: Levels 4-5)
**Goal**: Unleash the AI.
- [ ] **Enable Anomaly Detection**: Wire up `ai_agent` to the normalized data stream.
- [ ] **Feedback Loop**: Implement the "Remediation Strategy" execution path.
- [ ] **Performance Tuning**: Implement robust caching at the `SchemaGenerator` level.

---

## 🗓️ Immediate Next Steps (Sprint 1)

1.  **Repo Governance**: Add `.pre-commit-config.yaml`. (Done)
2.  **Test Restructure**: Create the directory skeleton for tests. (Done)
3.  **Pilot Refactor**: Convert `autoscaling_scanner.py` to Composite Pattern to prove the workflow. (Done)
