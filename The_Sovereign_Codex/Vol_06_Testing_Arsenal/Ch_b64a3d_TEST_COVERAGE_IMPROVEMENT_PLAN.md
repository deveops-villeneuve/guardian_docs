---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_b64a3d_TEST_COVERAGE_IMPROVEMENT_PLAN"
original_path: "Project_Documentations/05_Design/TEST_COVERAGE_IMPROVEMENT_PLAN.md"
migration_date: "2026-01-31"
---

# Test Coverage Improvement Plan

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/05_Design/TEST_COVERAGE_IMPROVEMENT_PLAN.md`*

---

# Test Coverage Improvement Plan

## Executive Summary

**Current Coverage**: 35% | **Target**: 85%+
**Tests Passing**: 427 | **Test Files**: 422
**Strategy**: ATDD (Acceptance Test-Driven Development)

---

## Architecture Layers

```mermaid
graph TD
    A[Guardian Agent] --> B[AI Agent Layer]
    A --> C[Analyzer Layer]
    A --> D[Scanner Layer]
    A --> E[Core Layer]

    B --> B1[Auto Remediation]
    B --> B2[ML Models]
    B --> B3[LLM Integration]

    C --> C1[Compliance Engine]
    C --> C2[Rules Factory]

    D --> D1[20 Categories]
    D --> D2[662 Scanner Files]

    E --> E1[Orchestrator]
    E --> E2[DB Manager]
    E --> E3[Schema Generator]
```

---

## Layer 1: AI Agent (0% → 80%)

### Subdomains

| Subdomain | Files | Current | Target | Priority |
|-----------|-------|---------|--------|----------|
| auto_remediation | 5 | 0% | 85% | HIGH |
| models | 6 | 0% | 85% | HIGH |
| llm_integration | 1 | 0% | 75% | MEDIUM |
| workers | 3 | 0% | 80% | MEDIUM |

### Phase 1A: Auto Remediation Tests

```python
# ATDD Pattern
def test_remediation_when_critical_finding_should_execute_action():
    """
    Given: A critical security finding
    When: Auto remediation is triggered
    Then: Should execute appropriate remediation action
    """
```

**Files to Test**:
- `action_executor.py` - 130 lines
- `approval_workflow.py` - 117 lines
- `auto_remediation_engine.py` - 126 lines
- `rollback_manager.py` - 144 lines

### Phase 1B: ML Models Tests

**Files to Test**:
- `anomaly_detector.py` - 249 lines
- `ai_enhanced_compliance_calculator.py` - 146 lines
- `predictive_compliance.py` - 230 lines
- `intelligent_correlator.py` - 236 lines

---

## Layer 2: Analyzer (21% → 85%)

### Subdomains

| Subdomain | Files | Current | Target | Priority |
|-----------|-------|---------|--------|----------|
| compliance/core.py | 1 | 21% | 85% | HIGH |
| compliance/rules_factory.py | 1 | 34% | 85% | HIGH |

### Phase 2A: Compliance Core

```python
def test_compliance_check_when_s3_public_should_return_critical():
    """
    Given: An S3 bucket with public access
    When: Compliance check is run
    Then: Should return CRITICAL finding
    """
```

---

## Layer 3: Scanner (86% → 95%)

### 20 Categories - File Distribution

| Category | Files | Coverage | Priority |
|----------|-------|----------|----------|
| management | 98 | 86% | LOW |
| uncategorized | 96 | 86% | MEDIUM |
| machine_learning | 73 | 86% | LOW |
| security | 47 | 86% | LOW |
| compute | 44 | 86% | LOW |
| security_identity_compliance | 35 | 86% | LOW |
| database | 33 | 86% | LOW |
| storage | 32 | 86% | LOW |
| developer_tools | 32 | 86% | LOW |
| analytics | 24 | 86% | LOW |
| network | 23 | 86% | LOW |
| business_applications | 22 | 86% | LOW |
| media | 21 | 86% | LOW |
| iot | 19 | 86% | LOW |
| migration | 18 | 86% | LOW |
| app_integration | 12 | 77% | MEDIUM |
| mobile | 8 | 86% | LOW |
| blockchain | 8 | 86% | LOW |
| containers | 7 | 86% | LOW |
| end_user_computing | 6 | 86% | LOW |

### Phase 3A: Composite Scanner Tests

Focus on integration between sub-scanners:

```python
def test_iam_composite_when_scan_should_aggregate_all_sub_scanners():
    """
    Given: IAM composite scanner with 8 sub-scanners
    When: Scan is executed
    Then: Should aggregate results from all sub-scanners
    """
```

---

## Layer 4: Core (15% → 85%)

### Subdomains

| File | Lines | Current | Target | Priority |
|------|-------|---------|--------|----------|
| orchestrator.py | 73 | 0% | 85% | HIGH |
| db_manager.py | 134 | 15% | 85% | HIGH |
| schema_generator.py | 205 | 0% | 75% | MEDIUM |
| retry_handler.py | 30 | 50% | 85% | LOW |
| main.py | 15 | 0% | 75% | LOW |

### Phase 4A: Orchestrator Tests

```python
def test_orchestrator_when_run_scan_should_discover_all_scanners():
    """
    Given: Orchestrator initialized
    When: _discover_scanners is called
    Then: Should find 412+ scanner modules
    """
```

---

## Implementation Phases

### 🔴 Phase 1: Critical Path (Week 1-2)

| Task | Layer | Target |
|------|-------|--------|
| Orchestrator tests | Core | 85% |
| DB Manager tests | Core | 85% |
| Auto Remediation tests | AI Agent | 80% |

**Estimated Tests**: +50

### 🟡 Phase 2: High Priority (Week 3-4)

| Task | Layer | Target |
|------|-------|--------|
| ML Models tests | AI Agent | 85% |
| Compliance Core tests | Analyzer | 85% |
| Rules Factory tests | Analyzer | 85% |

**Estimated Tests**: +80

### 🟢 Phase 3: Enhancement (Week 5-6)

| Task | Layer | Target |
|------|-------|--------|
| LLM Integration tests | AI Agent | 75% |
| Composite Scanner tests | Scanner | 95% |
| Schema Generator tests | Core | 75% |

**Estimated Tests**: +60

---

## Test Patterns (.cursorrules)

### Unit Test Structure

```python
import pytest
from unittest.mock import MagicMock, patch

class TestClassName:
    """Tests for ClassName following ATDD."""

    @pytest.fixture
    def mock_session(self):
        """Standard boto3 session mock."""
        return MagicMock()

    def test_{feature}_when_{condition}_should_{result}(self, mock_session):
        """
        Given: [precondition]
        When: [action]
        Then: [expected result]
        """
        # Arrange
        # Act
        # Assert
```

### Mocking Best Practices

```python
# ✅ Good: Mock at the right level
@patch('guardian_agent.orchestrator.ScannerRegistry')
def test_orchestrator(mock_registry):
    pass

# ❌ Bad: Mocking too deep
@patch('boto3.client')
def test_scanner(mock_client):
    pass
```

---

## Coverage Targets by Phase

| Phase | Current | Target | Tests Added |
|-------|---------|--------|-------------|
| Start | 35% | - | 427 |
| Phase 1 | 35% | 55% | +50 |
| Phase 2 | 55% | 75% | +80 |
| Phase 3 | 75% | 85%+ | +60 |
| **Total** | **35%** | **85%+** | **+190** |

---

## Verification Commands

```bash
# Run all tests with coverage
pytest tests/unit/ga/ --cov=src/guardian_agent --cov-report=html

# Run specific layer
pytest tests/unit/ga/scanner/ --cov=src/guardian_agent/scanner

# Run with verbose output
pytest tests/unit/ga/ -v --tb=short

# Generate coverage badge
coverage-badge -o coverage.svg
```

---

## Success Criteria

- [ ] 85%+ overall coverage
- [ ] All critical paths tested
- [ ] No failing tests in CI
- [ ] ATDD patterns followed
- [ ] Mocking best practices applied

---

⭐⭐⭐⭐⭐
