---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_9a371d_ATDD"
original_path: "tests/unit/src/api/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/api/ATDD.md`*

---

# ATDD Specifications for API Module

This document defines the Acceptance Test-Driven Development (ATDD) scenarios for the API module (`src/api`).

## 1. Authentication & Authorization (`test_auth.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| API-AUTH-001 | Valid Token | Valid API Token | Accessing protected endpoint | Should allow access (200 OK) |
| API-AUTH-002 | Invalid Token | Invalid/Expired Token | Accessing protected endpoint | Should deny access (401 Unauthorized) |
| API-AUTH-003 | Missing Token | No Auth Header | Accessing protected endpoint | Should deny access (401 Unauthorized) |
| API-AUTH-004 | Insufficient Scope | Token with read-only scope | Accessing write endpoint | Should deny access (403 Forbidden) |

## 2. Scan Operations (`test_scans.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| API-SCAN-001 | Start Full Scan | Valid Request (Account + Services) | POST /scans | Should return Job ID & Queued Status |
| API-SCAN-002 | Scan Unsupported Service | Request with invalid service | POST /scans | Should return 400 Bad Request |
| API-SCAN-003 | Insufficient Permissions | User without SCAN_START scope | POST /scans | Should return 403 Forbidden |
| API-SCAN-004 | List Scans | Scans exist in memory | GET /scans | Should return paginated list |
| API-SCAN-005 | Get Scan Status | Valid Job ID | GET /scans/{id} | Should return status details |
| API-SCAN-006 | Cancel Scan | Running Job ID | DELETE /scans/{id} | Should cancel job & return success |
| API-SCAN-007 | Get Scan Logs | Valid Job ID | GET /scans/{id}/logs | Should return streaming logs |

## 3. Findings & Compliance (`test_findings.py`, `test_compliance.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| API-FIND-001 | Filter Findings | Findings exist | GET /findings?severity=HIGH | Should return only HIGH severity items |
| API-COMP-001 | Compliance Report | Scan data exists | GET /compliance/report | Should generate compliance PDF/JSON |
