---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_972f1c_ATDD"
original_path: "Project_Documentations/03_Testing/02_e2e/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/02_e2e/ATDD.md`*

---

# ATDD Specifications for E2E Tests

This document defines the Acceptance Test-Driven Development (ATDD) scenarios for the End-to-End (E2E) tests located in `tests/e2e/`.

## 1. Compute Services (`test_full_pipeline.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| E2E-001 | EC2 Full Scan | AWS Credentials | Scanning EC2 | Should return instances/volumes |
| E2E-002 | EC2 Compliance | EC2 findings | Calculating compliance | Should return valid score/issues |
| E2E-007 | Lambda Full Scan | AWS Credentials | Scanning Lambda | Should return functions/layers |
| E2E-008 | Lambda Compliance | Lambda findings | Calculating compliance | Should return valid score/stats |

## 2. Storage & Security (`test_full_pipeline.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| E2E-003 | S3 Full Scan | AWS Credentials | Scanning S3 | Should return buckets |
| E2E-004 | S3 Compliance | S3 buckets | Calculating compliance | Should return valid score/issues |
| E2E-005 | IAM Full Scan | AWS Credentials | Scanning IAM | Should return users/roles |
| E2E-006 | IAM Report | IAM scanner | Scanning report | Should return credential status |

## 3. Pipeline Integration (`test_full_pipeline.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| E2E-009 | Orchestrator Pipeline | Full configuration | Running multi-service scan | Should handle all services |
| E2E-010 | Calculator Integration | Service Calculators | Calculating mock data | Should return valid results for all |
