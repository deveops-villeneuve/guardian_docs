---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_b1ed43_ATDD"
original_path: "tests/unit/src/guardian_agent/ai_agent/workers/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/guardian_agent/ai_agent/workers/ATDD.md`*

---

# ATDD Specifications for AI Agent Workers

This document defines the Acceptance Test-Driven Development (ATDD) scenarios for the `workers` module unit tests.

## 1. ML Background Workers (`test_ml_background_workers.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| WORK-001 | ML Models Init | Mocked components | MLModels initialized | Should create model instances |
| WORK-002 | Worker Init DB | DB Manager provided | Worker initialized | Should store DB manager |
| WORK-003 | Worker Init Models | Models provided | Worker initialized | Should use provided models |
| WORK-004 | Fallback Insights | Resource data | _fallback_insights called | Should return safe fallback dict |
| WORK-005 | Fallback Anomalies | Resource data | _fallback_anomaly_insights called | Should return safe anomaly dict |
| WORK-006 | Baseline Anomaly | Resource data | _calculate_baseline_anomaly_score called | Should return valid score (0-1) |
| WORK-007 | Baseline Compliance | Resource data | _calculate_baseline_compliance_score called | Should return valid score (0-100) |
| WORK-008 | Process Resource | Valid resource | process_resource_with_ai called | Should return success boolean |
| WORK-009 | Generate All Insights | Account/Resource info | _generate_all_ai_insights called | Should aggregate all model outputs |
