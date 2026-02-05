---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_4c86b9_ATDD_API"
original_path: "Project_Documentations/03_Testing/00_unit/ATDD_API.md"
migration_date: "2026-01-31"
---

# Atdd Api

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/ATDD_API.md`*

---

# ATDD Specifications for API Module

## Overview
This document outlines the Acceptance Test-Driven Development (ATDD) scenarios for the `src/api` module.
The API module provides the RESTful interface for the Guardian Agent, handling scan requests, findings retrieval, and resource analysis.

## Files Covered
- `src/api/main.py`
- `src/api/core/config.py`
- `src/api/middleware/auth.py`
- `src/api/middleware/security.py`
- `src/api/middleware/rate_limit.py`
- `src/api/services/scan_orchestrator.py`
- `src/api/routes/scans.py`
- `src/api/routes/findings.py`

## Authentication & Authorization (`middleware/auth.py`)

### `verify_token`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| AUTH-01 | Valid Token | A valid Bearer token in headers | Request is received | User info is returned and request proceeds |
| AUTH-02 | Missing Token | No Authorization header | Request is received | Return 401 Unauthorized |
| AUTH-03 | Invalid Token | A malformed or expired token | Request is received | Return 401 Unauthorized |

### `verify_api_key`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| AUTH-04 | Valid API Key | A valid X-API-Key header | Request is received | Return True |
| AUTH-05 | Invalid API Key | An unknown API Key | Request is received | Return False |

## Scan Orchestration (`services/scan_orchestrator.py`)

### `APIScanOrchestrator.run_scan`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| ORCH-01 | Successful Scan | A valid list of services (e.g., "s3") | `run_scan` is called | Scan job is dispatched, Job ID is returned |
| ORCH-02 | Invalid Service | A list containing an unknown service | `run_scan` is called | Raise `ValidationError` listing invalid services |
| ORCH-03 | Database Initialization Failure | Database connection is down | `run_scan` is called | Raise `ServiceUnavailableError`, Log critical error |

## Scan Routes (`routes/scans.py`)

### `POST /scans`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| API-SCAN-01 | Start Scan | Valid payload with service list | POST `/scans` is called | Return 202 Accepted, JSON with `job_id` |
| API-SCAN-02 | Empty Payload | Empty JSON body | POST `/scans` is called | Return 422 Unprocessable Entity |
| API-SCAN-03 | Max Concurrent Scans | System is at max capacity | POST `/scans` is called | Return 429 Too Many Requests |

### `GET /scans/{job_id}`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| API-SCAN-04 | Get Status Running | Existing `job_id` in progress | GET `/scans/{job_id}` | Return 200 OK, Status "RUNNING" |
| API-SCAN-05 | Get Status Completed | Existing `job_id` completed | GET `/scans/{job_id}` | Return 200 OK, Status "COMPLETED", Summary included |
| API-SCAN-06 | Non-existent Job | Unknown `job_id` | GET `/scans/{job_id}` | Return 404 Not Found |

## Benefits of Complete Coverage
1.  **Security Assurance**: Ensuring every authentication path (`AUTH-01` to `AUTH-05`) is tested guarantees unauthorized access is blocked, critical for a security tool.
2.  **API Stability**: Testing edge cases like Rate Limits (`API-SCAN-03`) and Invalid Payloads (`API-SCAN-02`) prevents server crashes under load or fuzzing.
3.  **Refactoring Confidence**: As the API evolves (e.g., moving to GraphQL or GRPC), having these behavioral contracts ensures no regression in business logic.
4.  **Documentation**: This ATDD table serves as a clear, non-technical agreement on how the API behaves, bridging the gap between developers and stakeholders.
