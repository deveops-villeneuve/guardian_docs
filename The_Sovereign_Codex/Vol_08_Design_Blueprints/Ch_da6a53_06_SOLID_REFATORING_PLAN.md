---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_da6a53_06_SOLID_REFATORING_PLAN"
original_path: "Project_Documentations/05_Design/06_SOLID_REFATORING_PLAN.md"
migration_date: "2026-01-31"
---

# 06 Solid Refatoring Plan

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/06_SOLID_REFATORING_PLAN.md`*

---

# 06. SOLID Refactoring Plan

**Target**: `src/guardian_agent/`
**Goal**: Elevate architectural maturity by enforcing Single Responsibility (SRP) and Dependency Inversion (DIP).

---

## ✅ Phase 1: SRP - Decomposing the Monolith (COMPLETE)

**Problem**: `src/guardian_agent/db_manager.py` is a "God Class" (900+ lines) handling raw MongoDB I/O, static configuration mapping, and heavy compliance business logic.

### Step 1.1: Extract Configuration ✅
Create a dedicated configuration mapper to unclutter the logic.
- **Action**: Move `CATEGORY_MAPPING` (lines 11-227) to a new file.
- **Dest**: `src/guardian_agent/config/aws_categories.py`.
- **Class**: `AWSCategoryMapper`.
- **Benefit**: Removes ~220 lines of static data from the logic class.

### Step 1.2: Extract Business Logic (Compliance) ✅
The methods that *calculate* scores or *summarize* data belong in an Analytics domain, not Storage.
- **Action**: Extract:
    - `get_low_compliance_resources`
    - `get_compliance_summary`
    - `get_security_risks_by_type`
- **Dest**: `src/guardian_agent/analytics/compliance_engine.py`.
- **Pattern**: Repository Pattern (The Engine asks the Repository for data, then processes it).

### Step 1.3: Stabilization (The Persistence Layer) ✅
What remains in `db_manager` should strictly be CRUD.
- **Action**: Rename `OptimizedDBManager` to `MongoRepository`.
- **Responsibility**: pure `insert`, `update`, `find` operations. No knowledge of "Compliance Scores".

---

## ✅ Phase 2: DIP - Dependency Injection (COMPLETE)

**Problem**: `Orchestrator` tightly couples to concrete `OptimizedDBManager`.
```python
# Current (Violation)
class Orchestrator:
    def __init__(self):
        self.db_manager = OptimizedDBManager(...) # Hardcoded!
```

### Step 2.1: Define Interface ✅
Create a protocol that defines what the Orchestrator needs.
- **Dest**: `src/guardian_agent/interfaces/persistence.py`.
- **Content**:
```python
class IPersistenceLayer(Protocol):
    def save_scan_result(self, service: str, region: str, data: dict) -> None: ...
    def get_last_scan(self, service: str) -> dict | None: ...
```

### Step 2.2: Inject Dependency ✅
Update the consumer to accept the interface.
- **Mod**: `src/guardian_agent/orchestrator.py`
```python
# Refactored (DIP Compliant)
class Orchestrator:
    def __init__(self, db_provider: IPersistenceLayer, ...):
        self.db = db_provider
```

### Step 2.3: Wire in Composition Root ✅
Update the entry point to assemble the application.
- **Mod**: `src/guardian_agent/main.py`
```python
def main():
    # 1. Create dependencies
    mongo_repo = MongoRepository(uri=...)

    # 2. Inject
    app = Orchestrator(db_provider=mongo_repo)

    # 3. Run
    app.run()
```

---

## ✅ Phase 3: ResourceAnalyzer Refactoring (COMPLETE)

**Problem**: `api/gateway/services/resource_analyzer.py` had 1104 lines with 17 try/except dynamic imports and a giant switch-case.

### Step 3.1: Create Factory Pattern ✅
- **Dest**: `api/gateway/services/resource_analyzer_factory.py`
- **Pattern**: Factory using `ScannerRegistry` for dynamic lookup

### Step 3.2: Remove Dynamic Imports ✅
- **Before**: 17 try/except blocks (lines 95-210)
- **After**: Single factory call

### Step 3.3: Add Unit Tests ✅
- **Files**:
  - `tests/unit/test_resource_analyzer_factory.py` (9 tests)
  - `tests/unit/test_compliance_engine.py` (7 tests)

**Result**: File reduced from 1104 to 950 lines (~155 lines removed).

---

## 🗓️ Execution Summary

| Step | Complexity | Status | Notes |
|:---|:---:|:---:|:---|
| 1. Extract Config | Low | ✅ | `config/aws_categories.py` created |
| 2. Interface Definition | Low | ✅ | `interfaces/persistence.py` created |
| 3. Dependency Injection | Medium | ✅ | Orchestrator updated |
| 4. Logic Extraction | High | ✅ | `analytics/compliance_engine.py` created |
| 5. ResourceAnalyzer Refactor | Medium | ✅ | Factory pattern implemented |
| 6. Test Coverage | Medium | ✅ | 16 new unit tests added |

**Total Effort**: ~1 day (completed).
