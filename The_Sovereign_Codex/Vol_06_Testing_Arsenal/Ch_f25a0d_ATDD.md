---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_f25a0d_ATDD"
original_path: "tests/unit/src/api/services/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/api/services/ATDD.md`*

---

# ATDD Specifications for API Services

## Scan Orchestrator Service

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| SC01 | Async Scan Start | Valid scan parameters | `start_scan_async` is called | Celery task is queued and task ID returned |
| SC02 | Sync Scan Execution | Valid scan parameters | `execute_scan` is called | Scan runs, results are stored in `running_jobs` as COMPLETED |
| SC03 | Critical Failure Handling | Scanner or Orchestrator failure | `execute_scan` encounters exception | Job status in `running_jobs` is set to FAILED with error msg |
| SC04 | Compliance Analysis | Raw scan results | `_apply_compliance_analysis` is called | Resources are updated with scores and issues |
| SC05 | Missing Scan Method | Scanner without `.scan()` | `_scan_service` is called | Returns error dictionary gracefully |

## Auth Service

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| SC06 | User Authentication | Valid credentials | `authenticate_user` is called | Returns user object and tokens |
| SC07 | Token Validation | Valid JWT | `validate_token` is called | Returns decoded payload |

## CA Service

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| SC08 | Cert Generation | CSR or parameters | `issue_certificate` is called | Returns signed certificate |
