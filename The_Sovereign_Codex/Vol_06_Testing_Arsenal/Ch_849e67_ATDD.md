---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_849e67_ATDD"
original_path: "tests/unit/src/api/routes/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/api/routes/ATDD.md`*

---

# ATDD Specifications for API Routes

## Admin Routes

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| RT01 | System Status | Authenticated Admin | `GET /admin/status` | Returns system health and metrics |

## Auth Routes

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| RT02 | Login | User credentials | `POST /auth/login` | Returns access token |

## Scan Routes

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| RT03 | Trigger Scan | Valid scan config | `POST /scans` | Returns job ID and 202 Accepted |
| RT04 | Get Scan Status | Valid job ID | `GET /scans/{job_id}` | Returns current job progress |
