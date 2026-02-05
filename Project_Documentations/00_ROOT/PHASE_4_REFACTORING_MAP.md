# Operation Iron Dome: Phase 4 (Test Repair) Battle Plan

**Objective:** Restore integrity to the Testing Pyramid following "Operation Fission" (Refactoring).
**Context:** The refactoring of `rules_factory.py` (Rule 4 Enforcement) broke unit tests that were coupled to its internal structure.

## 1. Impact Assessment

### 1.1. Primary Targets (Broken Tests)

These tests fail due to `ImportError` (missing functions in the new shim).

| Test File | Status | Root Cause |
|-----------|--------|------------|
| `tests/unit/src/guardian_agent/analyzer/compliance/test_rules_factory_core.py` | 🔴 BROKEN | Imports `get_cis_rules_for_service` directly from factory. |
| `tests/unit/src/guardian_agent/analyzer/compliance/test_rules_factory_helpers.py` | 🔴 BROKEN | Imports `_get_cache_key` (private) directly. |

### 1.2. Secondary Targets (Legacy Refs)

These files might still reference the old structure and should be checked.

| Source File | Status | Notes |
|-------------|--------|-------|
| `src/guardian_agent/analyzer/compliance/rules_factory.py` | 🟡 SHIM | Ensures backward compatibility for *Public API*. |
| `src/guardian_agent/analyzer/compliance/rules/frameworks.py` | ✅ NEW | New home for framework rules. |
| `src/guardian_agent/analyzer/compliance/rules/factory.py` | ✅ NEW | New home for calculator creation. |

## 2. Execution Strategy

### Step 1: Remap Imports

Update test files to import from the new modular structure.

**Example Change:**

```python
# OLD
from guardian_agent.analyzer.compliance.rules_factory import get_cis_rules_for_service

# NEW
from guardian_agent.analyzer.compliance.rules.frameworks import get_cis_rules_for_service
```

### Step 2: Verify Go Tests

Investigate `src/guardian_cli_go/cmd/guardian-cli/verify_data_test.go` failure.

* **Hypothesis:** `IsSandboxMode()` returns `true` in test environment, test expects `false`.
* **Action:** Audit test setup/mocks.

## 3. Verification

Run the full suite after repairs:

```bash
pytest tests/unit/src/guardian_agent/analyzer/compliance/
go test ./src/guardian_cli_go/cmd/guardian-cli/...
```
