---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_d261db_ATDD"
original_path: "tests/unit/src/guardian_agent/ai_agent/auto_remediation/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/guardian_agent/ai_agent/auto_remediation/ATDD.md`*

---

# ATDD Specifications for Auto Remediation

This document defines the Acceptance Test-Driven Development (ATDD) scenarios for the `auto_remediation` module unit tests.

## 1. Module Imports and Init (`test_auto_remediation.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| AUTO-001 | Engine Import | Module available | Importing Engine | Should import successfully |
| AUTO-002 | Engine Init | Dependencies mocked | Engine initialized | Should create instance |
| AUTO-003 | Executor Import | Module available | Importing Executor | Should import successfully |
| AUTO-004 | Executor Init | No args | Executor initialized | Should create instance |
| AUTO-005 | Workflow Import | Module available | Importing Workflow | Should import successfully |
| AUTO-006 | Workflow Init | No args | Workflow initialized | Should create instance |
| AUTO-007 | Rollback Import | Module available | Importing Rollback | Should import successfully |
| AUTO-008 | Rollback Init | No args | Rollback initialized | Should create instance |

## 2. Auto Remediation Engine (`test_auto_remediation_engine.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| ENG-001 | Init w/ DB | DB Manager provided | Engine initialized | Should store DB manager |
| ENG-002 | Init No DB | No DB Manager | Engine initialized | Should default gracefully |
| ENG-003 | Get Stats | Initialized engine | get_remediation_stats called | Should return stats dict |
| ENG-004 | Insights Defaults | AIInsights class | Initialized with defaults | Should have zero/empty values |
| ENG-005 | Result Timestamp | RemediationResult class | Initialized | Should set timestamp automatically |
| ENG-006 | Status Enum | RemediationStatus enum | Accessing values | Should match contract strings |
| ENG-007 | Exception | RemediationException | Raised | Should capture message |
| ENG-008 | Execute Remediation | Finding and insights | execute_remediation called | Should return result with status |
| ENG-009 | Rollback Last | Resource ID | rollback_last_remediation called | Should return result |
