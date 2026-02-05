---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_461f66_ATDD_GUARDIAN_AGENT"
original_path: "Project_Documentations/03_Testing/00_unit/ATDD_GUARDIAN_AGENT.md"
migration_date: "2026-01-31"
---

# Atdd Guardian Agent

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/ATDD_GUARDIAN_AGENT.md`*

---

# ATDD Specifications for Guardian Agent Core Module

## Overview
This document outlines the ATDD scenarios for the `src/guardian_agent` core module.
This is the heart of the system, responsible for orchestration, database management, and the base framework for Scanners, AI Agents, and Analyzers.

## Files Covered
- `src/guardian_agent/orchestrator.py`
- `src/guardian_agent/db_manager.py`
- `src/guardian_agent/schema_cache.py`
- `src/guardian_agent/settings.py`
- `src/guardian_agent/scanner/base_scanner.py` (Base definitions)

## Orchestration (`orchestrator.py`)

### `Orchestrator.run_scan`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| CORE-ORCH-01 | Full Scan | List of 5 valid services | `run_scan` called | All 5 scanners execute, results aggregated, saved to DB |
| CORE-ORCH-02 | Service Failure | 1 service fails (throws exception) | `run_scan` called | Error is logged, remaining 4 services continue (isolation), Report notes failure |
| CORE-ORCH-03 | No Services | Empty list | `run_scan` called | Returns empty report immediately |

## Database Management (`db_manager.py`)

### `MongoRepository` methods
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| CORE-DB-01 | Save Findings | List of findings dicts | `save_findings` called | Documents inserted into MongoDB `findings` collection |
| CORE-DB-02 | Deduplication | Finding with same ResourceID exists | `save_findings` called | Update existing document (upsert) instead of creating duplicate |
| CORE-DB-03 | Connection Lost | MongoDB unreachable | `save_findings` called | Retry 3 times, then raise `DatabaseError` |

## Schema Caching (`schema_cache.py`)

### `SchemaCache`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| CORE-CACHE-01 | Schema Resolution | Unknown resource type | `get_schema` called | Schema is fetched/generated, stored in cache, and returned |
| CORE-CACHE-02 | Persistence | Cache populated in Run A | System restart -> Run B | Cache is loaded from disk/DB to avoid re-generation |

## Scanner Framework (`scanner/base_scanner.py`)

### `CompositeScanner`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| CORE-FRM-01 | Registration | New sub-scanner class | `__init__` called | Sub-scanner is instantiated and added to execution list |
| CORE-FRM-02 | Aggregation | 3 sub-scanners returning findings | `scan` called | Results from all 3 are combined into single list |

## Benefits of Complete Coverage
1.  **System Resilience**: The Guardian Agent connects many volatile parts (Cloud APIs, DBs, AI). Coverage ensures the "glue" code (`orchestrator.py`, `db_manager.py`) handles failures gracefully (`CORE-ORCH-02`, `CORE-DB-03`), preventing system-wide crashes.
2.  **Data Integrity**: Testing the database layer (`CORE-DB-02`) prevents data corruption and duplication, which is critical for accurate compliance reporting.
3.  **Extensibility**: As new scanners are added (hundreds of AWS services), the underlying framework usage (`CompositeScanner`) remains stable and predictable (`CORE-FRM-01`).
