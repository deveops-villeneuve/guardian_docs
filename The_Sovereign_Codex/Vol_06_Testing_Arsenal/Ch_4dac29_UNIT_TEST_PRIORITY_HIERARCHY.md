---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_4dac29_UNIT_TEST_PRIORITY_HIERARCHY"
original_path: "Project_Documentations/03_Testing/00_unit/UNIT_TEST_PRIORITY_HIERARCHY.md"
migration_date: "2026-01-31"
---

# Unit Test Priority Hierarchy

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/UNIT_TEST_PRIORITY_HIERARCHY.md`*

---

# Unit Test Priority Hierarchy - Inside Out Strategy

> **Strategy**: Test from Core (pure logic) → Outer layers (integrations)
> **Date**: 2026-01-01

---

## Overview

This document defines the priority order for unit testing the Guardian Agent codebase, following the "inside-out" testing strategy where core components with zero internal dependencies are tested first.

---

## `/src` Module Hierarchy

| Module | Language | Files | Priority |
|--------|----------|-------|----------|
| `guardian_agent/` | Python | 835 | 🔴 Core |
| `api/` | Python | 35 | 🟡 High |
| `mcp/` | Python | 30 | 🟡 High |
| `cli/` | Python | 18 | 🟢 Medium |
| `guardian_cli_go/` | Go | 100 | 🟢 Medium |
| `remediation/` | Python | 7 | 🟢 Medium |
| `web/` | JS/TS | 21 | 🔵 Low |
| `bot/` | Go | 4 | 🔵 Low |

---

## Priority 00 - Core Pure (Zero Internal Dependencies)

### Python (`guardian_agent/`)

| Package | Dependencies | Description |
|---------|--------------|-------------|
| `core/` | stdlib only | Base interfaces and types |
| `config/` | stdlib + yaml | Configuration |
| `utils/` | stdlib only | Pure utilities |
| `interfaces/` | stdlib only | ABCs/Contracts |
| `settings.py` | stdlib only | Global settings |
| `schema_cache.py` | stdlib only | Schema caching |

### Go (`guardian_cli_go/internal/`)

| Package | Dependencies | Description |
|---------|--------------|-------------|
| `governance/` | stdlib (`errors`, `time`) | Business rules |
| `schema/` | stdlib (`json`, `os`) | Data validation |
| `config/` | stdlib + yaml | Configuration |
| `ui/` | stdlib (`fmt`, `strings`) | Output formatting |

---

## Priority 01 - Core with External Dependencies

### Python

| Package | Dependencies | Description |
|---------|--------------|-------------|
| `schema_generator.py` | json, os | Schema generation |
| `analyzer/` | stdlib | Result analysis |
| `analytics/` | stdlib | Metrics |

### Go

| Package | Dependencies | Description |
|---------|--------------|-------------|
| `auth/` | net/http | Authentication |
| `license/` | jwt | Licensing |
| `resilience/` | sync, math | Retry/circuit breaker |
| `persistence/` | context, sync | Storage abstractions |
| `execution/` | os, strings | Command execution |

---

## Priority 02 - Infrastructure Layer

### Python

| Package | Dependencies | Description |
|---------|--------------|-------------|
| `retry_handler.py` | stdlib | Retry logic |
| `db_manager.py` | pymongo | MongoDB persistence |
| `middleware/` | stdlib | Interceptors |

### Go

| Package | Dependencies | Description |
|---------|--------------|-------------|
| `aws/` | aws-sdk-go-v2 | AWS sessions |
| `identity/` | aws (STS) | Identity federation |
| `chaos/` | net/http | Chaos engineering |

---

## Priority 03 - Scanners (Largest Codebase)

### Python (`guardian_agent/scanner/` - 755 files)

| Category | Services | Files |
|----------|----------|-------|
| `compute/` | EC2, Lambda, ECS | ~150 |
| `storage/` | S3, EBS, EFS | ~100 |
| `security/` | IAM, KMS, GuardDuty | ~120 |
| `database/` | RDS, DynamoDB, Aurora | ~80 |
| `network/` | VPC, Route53, CloudFront | ~100 |
| `management/` | CloudTrail, Config, Organizations | ~100 |
| Others | ~100 |

---

## Priority 04 - Orchestrators

### Python

| Package | Dependencies | Description |
|---------|--------------|-------------|
| `orchestrator.py` | all internal | Scan coordination |
| `ai_agent/` | LLM clients | AI agent (55 files) |
| `main.py` | all | Entry point |

### Go

| Package | Dependencies | Description |
|---------|--------------|-------------|
| `sandbox/` | schema | Container mocking |
| `middleware/` | config, aws, sandbox | Request pipeline |
| `engine/` | stdlib | Scan orchestration |
| `security/` | redis, stdlib | Anti-tamper, crypto |

---

## Priority 05 - External APIs

| Package | Language | Description |
|---------|----------|-------------|
| `api/` | Python | REST API |
| `mcp/` | Python | gRPC/MCP server |
| `guardian_master_backend/` | Go | Master backend |
| `internal/client/` | Go | gRPC client |

---

## Priority 06 - CLIs (Entry Points)

| Package | Language | Description |
|---------|----------|-------------|
| `cli/` | Python | Python CLI |
| `guardian_cli_go/cmd/` | Go | Go CLI commands |

---

## Priority 07 - UI/Frontend (Skip for Unit Tests)

| Package | Language | Reason |
|---------|----------|--------|
| `web/` | JS/TS | E2E/Integration tests preferred |
| `frontend/` | JS | UI testing tools preferred |
| `bot/` | Go | Integration tests preferred |
| `pkg/grpc/*.pb.go` | Go | Generated code |

---

## Dependency Diagram

```
┌──────────────────────────────────────────────────────────────────┐
│                     P06-07: Entry Points/UI                      │
│         cli/  ←  cmd/  ←  web/  ←  frontend/  ←  bot/            │
└──────────────────────────────────────────────────────────────────┘
                              ↑
┌──────────────────────────────────────────────────────────────────┐
│                     P05: External APIs                           │
│              api/  ←  mcp/  ←  guardian_master_backend/          │
└──────────────────────────────────────────────────────────────────┘
                              ↑
┌──────────────────────────────────────────────────────────────────┐
│                     P04: Orchestrators                           │
│        orchestrator.py  ←  ai_agent/  ←  middleware/             │
└──────────────────────────────────────────────────────────────────┘
                              ↑
┌──────────────────────────────────────────────────────────────────┐
│                     P03: Scanners                                │
│   compute/  ←  storage/  ←  security/  ←  database/  ←  ...     │
└──────────────────────────────────────────────────────────────────┘
                              ↑
┌──────────────────────────────────────────────────────────────────┐
│                     P02: Infrastructure                          │
│       retry_handler  ←  db_manager  ←  aws/  ←  identity/        │
└──────────────────────────────────────────────────────────────────┘
                              ↑
┌──────────────────────────────────────────────────────────────────┐
│                     P01: Core + External Deps                    │
│   schema_generator  ←  analyzer/  ←  auth/  ←  license/          │
└──────────────────────────────────────────────────────────────────┘
                              ↑
┌──────────────────────────────────────────────────────────────────┐
│                  P00: CORE PURE (Start Here!)                    │
│   core/  ←  config/  ←  utils/  ←  interfaces/  ←  settings.py   │
│   governance/  ←  schema/  ←  ui/                                │
└──────────────────────────────────────────────────────────────────┘
```

---

## Recommended Test Order

1. **Week 1**: P00 (Core Pure) - Foundation
2. **Week 2**: P01 (Core + External) - Business logic
3. **Week 3**: P02 (Infrastructure) - DB, retry, AWS
4. **Week 4-6**: P03 (Scanners) - Largest effort
5. **Week 7**: P04 (Orchestrators) - Integration logic
6. **Week 8**: P05 (APIs) - REST/gRPC endpoints

---

## Test Source Code Locations

### Python Tests

| Source Code | Test Location |
|-------------|---------------|
| `src/guardian_agent/` | `tests/unit/src/guardian_agent/` |
| `src/api/` | `tests/unit/src/api/` |
| `src/cli/` | `tests/unit/src/cli/` |
| `src/mcp/` | `tests/unit/src/mcp/` |
| `src/remediation/` | `tests/unit/src/remediation/` |

### Go Tests

| Source Code | Test Location |
|-------------|---------------|
| `src/guardian_cli_go/internal/` | Same directory (`*_test.go` files) |
| `src/guardian_cli_go/pkg/` | Same directory (`*_test.go` files) |
| `src/guardian_cli_go/cmd/` | Same directory (`*_test.go` files) |

> **Note**: Go tests must reside in the same directory as source code due to `internal` package visibility rules.

---

## How to Run Tests

### Python - By Priority Level

```bash
# Navigate to project root
cd /home/villeneuve/Github/guardian_agent_enterprise

# P00 - Core Pure
pytest tests/unit/src/guardian_agent/core/ -v --cov=src/guardian_agent/core
pytest tests/unit/src/guardian_agent/config/ -v --cov=src/guardian_agent/config
pytest tests/unit/src/guardian_agent/utils/ -v --cov=src/guardian_agent/utils

# P01 - Parsers/Validators
pytest tests/unit/src/guardian_agent/analyzer/ -v --cov=src/guardian_agent/analyzer

# P02 - Infrastructure
pytest tests/unit/src/guardian_agent/test_db_manager.py -v --cov=src/guardian_agent/db_manager
pytest tests/unit/src/guardian_agent/test_retry_handler.py -v --cov=src/guardian_agent/retry_handler

# P03 - Scanners (by category)
pytest tests/unit/src/guardian_agent/scanner/compute/ -v --cov=src/guardian_agent/scanner/compute
pytest tests/unit/src/guardian_agent/scanner/storage/ -v --cov=src/guardian_agent/scanner/storage
pytest tests/unit/src/guardian_agent/scanner/security/ -v --cov=src/guardian_agent/scanner/security

# P04 - Orchestrators
pytest tests/unit/src/guardian_agent/test_orchestrator.py -v
pytest tests/unit/src/guardian_agent/ai_agent/ -v

# P05 - APIs
pytest tests/unit/src/api/ -v --cov=src/api
pytest tests/unit/src/mcp/ -v --cov=src/mcp

# ALL Python Unit Tests
pytest tests/unit/ -v --cov=src --cov-report=html
```

### Go - By Priority Level

```bash
# Navigate to Go source
cd /home/villeneuve/Github/guardian_agent_enterprise/src/guardian_cli_go

# P00 - Core Pure
go test -v -cover ./internal/governance/...
go test -v -cover ./internal/schema/...
go test -v -cover ./internal/config/...

# P01 - Core + External
go test -v -cover ./internal/auth/...
go test -v -cover ./internal/license/...
go test -v -cover ./internal/resilience/...
go test -v -cover ./internal/persistence/...

# P02 - Infrastructure
go test -v -cover ./internal/aws/...

# P03 - Scanners
go test -v -cover ./pkg/scanners/...

# P04 - Orchestrators
go test -v -cover ./internal/sandbox/...
go test -v -cover ./internal/middleware/...
go test -v -cover ./internal/engine/...
go test -v -cover ./internal/security/...

# ALL Go Unit Tests
go test -v -coverprofile=coverage.out ./...
go tool cover -html=coverage.out -o coverage.html

# Via centralized runner
cd /home/villeneuve/Github/guardian_agent_enterprise/tests/unit/guardian_cli_go
./run_tests.sh -v -c
```

---

## Expected Test Outcomes

### P00 - Core Pure

| What to Test | Expected Behavior |
|--------------|-------------------|
| Config loading | Returns defaults when file missing |
| Schema validation | Rejects invalid data with clear errors |
| Business rules | Tier permissions enforced correctly |
| Utilities | Pure functions return deterministic results |

**Coverage Target**: ≥90%

### P01 - Core + External

| What to Test | Expected Behavior |
|--------------|-------------------|
| Token parsing | Extracts claims from valid JWT |
| Error handling | Invalid tokens return descriptive errors |
| License validation | Expired licenses rejected |
| Retry logic | Exponential backoff observed |

**Coverage Target**: ≥80%

### P02 - Infrastructure

| What to Test | Expected Behavior |
|--------------|-------------------|
| DB operations | CRUD operations succeed with mocks |
| AWS sessions | LocalStack mode detected correctly |
| Connection errors | Graceful degradation, no crashes |

**Coverage Target**: ≥70%

### P03 - Scanners

| What to Test | Expected Behavior |
|--------------|-------------------|
| Scan execution | Returns findings list (may be empty) |
| Resource handling | Handles missing resources gracefully |
| Error paths | API errors logged, not propagated |
| Schema conformance | Output matches expected schema |

**Coverage Target**: ≥60%

### P04 - Orchestrators

| What to Test | Expected Behavior |
|--------------|-------------------|
| Multi-scanner coordination | All scanners invoked |
| Concurrency | No race conditions |
| Result aggregation | All results collected |

**Coverage Target**: ≥50%

### P05 - APIs

| What to Test | Expected Behavior |
|--------------|-------------------|
| Endpoint responses | Correct HTTP status codes |
| Request validation | Invalid requests rejected (400/422) |
| Authentication | Unauthorized requests rejected (401) |

**Coverage Target**: ≥60%

---

## Quick Reference Commands

```bash
# Run ALL Python tests with coverage
pytest tests/unit/ -v --cov=src --cov-report=term-missing

# Run ALL Go tests with coverage
cd src/guardian_cli_go && go test -cover ./...

# Generate HTML coverage reports
pytest tests/unit/ --cov=src --cov-report=html  # → htmlcov/
go tool cover -html=coverage.out -o coverage.html
```

---

## ⚠️ Unit Test Boundaries (IMPORTANT)

### What IS Tested by Unit Tests

| Layer | Packages | Coverage |
|-------|----------|----------|
| **P00-P04** | `internal/*`, `pkg/*` (except grpc) | ✅ **Unit Tests** |

**Specific packages:**

- `internal/auth/` - Authentication logic
- `internal/aws/` - AWS session management
- `internal/config/` - Configuration loading
- `internal/engine/` - Scan orchestration
- `internal/execution/` - Command execution
- `internal/governance/` - Business rules/policies
- `internal/license/` - License validation
- `internal/middleware/` - Request pipeline
- `internal/persistence/` - Data storage
- `internal/resilience/` - Retry/circuit breaker
- `internal/sandbox/` - Container mocking
- `internal/schema/` - Data validation
- `internal/security/` - Crypto/anti-tamper
- `pkg/scanners/` - Scanner registry

### What is NOT Tested by Unit Tests (Integration Coverage)

| Layer | Packages | Tested By |
|-------|----------|-----------|
| **P05-P07** | `cmd/*`, `main.go` | 🔄 **Integration Tests** |
| **Generated** | `pkg/grpc/*.pb.go` | ❌ **Excluded** (trust protobuf) |
| **UI** | `internal/ui/`, `web/`, `frontend/` | 🔄 **E2E Tests** |

**Reason**: Entry points (`cmd/`) orchestrate internal packages and are better tested with real dependencies (API, DB) via integration and E2E tests.

```
Unit Tests END here ──────────────────┐
                                      │
    internal/*  ←  pkg/scanners       │  ✅ UNIT TESTS
                                      │
──────────────────────────────────────┘
                                      │
    cmd/*  ←  main.go  ←  web/        │  🔄 INTEGRATION/E2E
                                      │
Integration Tests START here ─────────┘
```

---

## Testing Pyramid Strategy

> **Important**: Not all code is tested with unit tests. Different layers require different testing strategies.

```
┌─────────────────────────────────────────────────────────────┐
│                    E2E Tests (5%)                           │
│              ↑ cmd/, UI, full user flows                    │
│                 Slow, expensive, few                        │
├─────────────────────────────────────────────────────────────┤
│               Integration Tests (15%)                       │
│            ↑ CLI + API + DB together                        │
│               Medium speed, some mocks                      │
├─────────────────────────────────────────────────────────────┤
│                 Unit Tests (80%)                            │
│         ↑ internal/, pkg/, pure logic                       │
│              Fast, isolated, many                           │
└─────────────────────────────────────────────────────────────┘
```

| Layer | What to Test | Coverage Target | Location |
|-------|--------------|-----------------|----------|
| **Unit** | `internal/`, `pkg/`, pure functions | 70-80% | `tests/unit/` |
| **Integration** | CLI + API + DB flows | 60%+ | `tests/integration/` |
| **E2E** | Critical user journeys | 5-10 scenarios | `tests/e2e/` |

---

## How `cmd/` and Generated Code Are Tested

### Entry Points (`cmd/`) → Integration/E2E Tests

| Test Type | What It Tests | Location |
|-----------|---------------|----------|
| Integration Tests | CLI + Backend working together | `tests/integration/cli_api/` |
| E2E Tests | Complete user workflows | `tests/e2e/` |
| Contract Tests | API contracts/schemas | `tests/integration/contracts/` |

```bash
# Run integration tests
pytest tests/integration/ -v

# Run E2E tests
pytest tests/e2e/ -v
```

### Generated Code (`*.pb.go`) → NOT Unit Tested

| File | Generated By | Why Not Test? |
|------|--------------|---------------|
| `matrix.pb.go` | `protoc` | Auto-generated, tested by protobuf team |
| `matrix_grpc.pb.go` | `protoc-gen-go-grpc` | Trust gRPC library maintainers |

**Best Practice**: Exclude from coverage metrics via config.

---

## Current Coverage Status (2026-01-01)

### Go (`guardian_cli_go/`)

| Package | Coverage | Industry Standard? |
|---------|----------|-------------------|
| `internal/config` | **100%** | ✅ Exceeds |
| `internal/execution` | 91.7% | ✅ Exceeds |
| `internal/governance` | 88.9% | ✅ Exceeds |
| `internal/license` | 85.7% | ✅ Exceeds |
| `internal/resilience` | 81.0% | ✅ Meets |
| `internal/schema` | 80.6% | ✅ Meets |
| `internal/aws` | 80.0% | ✅ Meets |
| `internal/auth` | 76.5% | ✅ Meets |
| `internal/security` | 61.3% | ⚠️ Below (target: 70%) |
| `internal/sandbox` | 58.6% | ⚠️ Below |
| `pkg/scanners` | 57.5% | ⚠️ Below |
| `internal/engine` | 54.5% | ⚠️ Below |
| `internal/persistence` | 53.1% | ⚠️ Below |
| `internal/middleware` | 17.5% | ❌ Critical |
| `cmd/*` | 0-3% | (Integration/E2E) |
| `pkg/grpc/*` | 0% | (Generated - Excluded) |

### Summary

| Metric | Value | Status |
|--------|-------|--------|
| **Total Project** | 27.5% | (Includes cmd/ and generated) |
| **Critical Code (P00-P01)** | ~85% | ✅ **MEETS INDUSTRY STANDARD** |
| **Infrastructure (P02)** | ~68% | ⚠️ Almost meets |
| **Scanners (P03)** | ~55% | ⚠️ Needs improvement |

> **Conclusion**: Core business logic meets the 70-80% industry standard. The overall percentage is lower due to `cmd/` (tested via integration) and generated code (excluded).
