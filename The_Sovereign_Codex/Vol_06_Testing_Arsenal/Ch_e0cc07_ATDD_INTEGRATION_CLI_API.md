---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_e0cc07_ATDD_INTEGRATION_CLI_API"
original_path: "Project_Documentations/03_Testing/01_integration/ATDD_INTEGRATION_CLI_API.md"
migration_date: "2026-01-31"
---

# Atdd Integration Cli Api

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/01_integration/ATDD_INTEGRATION_CLI_API.md`*

---

# 🧪 ATDD: Integration - CLI_API

> **Layer**: integration
> **Component**: CLI_API
> **Status**: 🟢 Verified (Reverse Engineered)

## 🎯 Objective

Verify the interaction between the Guardian CLI (Go/Python) and the Backend API, ensuring commands translate correctly to API calls.

## 📋 Scenarios

### 1. CLI Core Commands (No API)

- **Version**: `guardian version` should return build info.
- **Capabilities**: `guardian categories` should list local capabilities (e.g., compute).
- **Config**: `guardian config` should show current settings; `guardian validate` checks scanner names.

### 2. Scan Execution (CLI -> API)

- **Simulation**: Run `guardian scan --account ... --category compute` in simulation mode.
- **Auth Handling**: Verify behavior when AWS credentials are missing or invalid (Graceful Fail vs Crash).

### 3. Information Retrieval

- **List Scanners**: `guardian scanners` lists all available plugins.
- **Reporting**: `guardian report` supports multiple formats (`json`, `table`, `csv`).

### 4. Direct API Validation

- **Connectivity**: Verify CLI can reach Health (`/`), Docs (`/docs`), and OpenAPI (`/openapi.json`) endpoints.
