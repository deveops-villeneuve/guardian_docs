---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_5efea3_15_Knowledge_11_TEST_LAYERS"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_11_TEST_LAYERS.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 11 Test Layers

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_11_TEST_LAYERS.md`*

---

# 11 - Test Layers Verification

> LLM Notebook Context | Phase 4 | December 2025

## Purpose

This document captures the verification status of the Matrix Architecture
layers. Use this to validate system integrity before making changes.

---

## 🏗️ Layer-by-Layer Verification

### Layer 1: Matrix Cells (89 tests)

**Core logic for Identity, Network, Data, and Execution cells.**

- `test_identity_controller.py`: IAM/STS logic
- `test_network_cell_controller.py`: VPC/SG rules
- `test_data_cell_controller.py`: S3/KMS encryption
- `test_shadow_executor.py`: Sandbox simulation

### Layer 2: Memory Module (26 tests)

**Episodic learning and consolidation.**

- `test_episodic_memory.py`: Remediation episodes
- `test_memory_consolidator.py`: Validation logic

### Layer 3: Arbitration (9 tests)

**Conflict resolution.**

- `test_conflict_arbiter.py`: Policy B (AI > 0.9 wins)

### Layer 4: Fast-Path Detector (11 tests)

**Sub-100ms threat detection.**

- `test_fast_path_detector.py`: MITRE signatures

### Layer 5: Remediation (11 tests)

**Action execution.**

- `test_preventive_rollback.py`: Safety mechanisms

### Layer 6: Auto-Remediation (17 tests)

**Engine orchestration.**

- `test_auto_remediation_engine.py`: Decision loop

### Layer 7: AI Models (130 tests)

**Intelligence core.**

- `models/`: Anomaly detection, Correlation, Predictive

### Layer 8: Matrix Service (11 tests)

**Integration.**

- `test_matrix_service.py`: Event loop orchestration

### Layer 9: Workers (9 tests)

**Background processing.**

- `workers/`: Async ML tasks

### Layer 10: Data Pipeline (3 tests)

**Data ingestion.**

- `data_pipeline/`: ETL processes

### Layer 11: Hybrid Simulation (4 tests)

**Guardian Arena (LocalStack).**

- `tests/manual/test_localstack_integration.py`: End-to-End Scenario verification

### Layer 12: Thoth Simulation (2 tests)

**GCP Mirror World (Stateful Integration).**

- `tests/integration/gcp/test_thoth_integration.py`: Scanner x MockProvider verification

---

## 📊 Summary Statistics

| Layer | Tests | Status |
|-------|-------|--------|
| Cells | 89 | ✅ PASSED |
| Memory | 26 | ✅ PASSED |
| Arbitration | 9 | ✅ PASSED |
| Fast-Path | 11 | ✅ PASSED |
| Remediation | 11 | ✅ PASSED |
| Auto-Remediation | 17 | ✅ PASSED |
| Models | 130 | ✅ PASSED |
| Matrix Service | 11 | ✅ PASSED |
| Workers | 9 | ✅ PASSED |
| Data Pipeline | 3 | ✅ PASSED |
| Hybrid Sim | 4 | ✅ PASSED |
| Thoth Sim | 2 | ✅ PASSED |
| **Total AI Agent** | **318** | **✅ PASSED** |

---

## 🧪 Full Project Context

| Scope | Count | Command |
|-------|-------|---------|
| AI Agent | 316 | `pytest tests/unit/src/guardian_agent/ai_agent/` |
| Scanners | ~800 | `pytest tests/unit/src/guardian_agent/scanner/` |
| API | ~150 | `pytest tests/unit/src/guardian_agent/api/` |
| **Grand Total** | **1,325** | `pytest tests/unit/` |

---

> Only proceed with modifications if ALL layers pass.
