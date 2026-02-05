---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_946400_COMPONENT_TEST_CORRELATION"
original_path: "Project_Documentations/07_Components/COMPONENT_TEST_CORRELATION.md"
migration_date: "2026-01-31"
---

# Component Test Correlation

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/07_Components/COMPONENT_TEST_CORRELATION.md`*

---

# 🔗 Component-Testing Correlation Matrix

> Análise de correlação entre componentes e cobertura de testes

**Data**: 2025-12-27
**Método**: Análise cruzada de `07_Components/` e `02_Testing/`

---

## 📊 Executive Summary

| Componente | Src Files | Test Files | Cobertura | Status |
|------------|-----------|------------|-----------|--------|
| **API Layer** | 27 | 37 | 137% ✅ | Excelente |
| **Scanner Engine** | 724 | 392 | 54% 🟡 | Precisa melhorar |
| **AI Agent** | 53 | 48 | 91% ✅ | Bom |
| **CLI Go** | 50+ | 7 | 14% 🔴 | Gap crítico |
| **MCP Server** | 29 | 23 | 79% ✅ | Bom |
| **Identity** | ~5 | ~10 | 200% ✅ | Excelente |

**Total Geral**: ~888 src files → ~507 test files (~57% cobertura)

---

## 🔍 Correlation Matrix: Componentes ↔ Testes

### 1️⃣ API Layer

| Componente (`src/api/`) | Teste Correspondente | Gap |
|-------------------------|---------------------|-----|
| `routes/auth.py` | `tests/unit/src/api/test_auth.py` | ✅ |
| `routes/scans.py` | `tests/unit/src/api/test_scans.py` | ✅ |
| `routes/findings.py` | `tests/unit/src/api/test_findings.py` | ✅ |
| `routes/admin.py` | `tests/unit/src/api/test_admin.py` | ✅ |
| `routes/resources.py` | `tests/unit/src/api/test_resources.py` | ✅ |
| `routes/reports.py` | `tests/unit/src/api/test_reports.py` | ✅ |
| `routes/compliance.py` | `tests/unit/src/api/test_compliance.py` | ✅ |
| `services/auth_service.py` | `tests/unit/src/api/test_auth_service.py` | ✅ |
| `services/ca_service.py` | `tests/unit/src/api/test_ca_service.py` | ✅ |
| `services/scan_orchestrator.py` | `tests/unit/src/api/test_scan_orchestrator.py` | ✅ |
| `middleware/auth.py` | `tests/unit/src/api/test_middleware.py` | ✅ |
| `middleware/rate_limit.py` | - | ⚠️ Parcial |

**Status**: 🟢 Excelente - Coverage >100%

---

### 2️⃣ Scanner Engine

| Categoria | Src Files | Test Files | Cobertura | Gap |
|-----------|-----------|------------|-----------|-----|
| `compute/` | 50+ | 30+ | 60% | 🟡 |
| `storage/` | 20+ | 15+ | 75% | ✅ |
| `security/` | 40+ | 35+ | 87% | ✅ |
| `identity/` | 15+ | 10+ | 67% | 🟡 |
| `database/` | 25+ | 20+ | 80% | ✅ |
| `network/` | 35+ | 25+ | 71% | 🟡 |
| `analytics/` | 30+ | 15+ | 50% | 🔴 |
| `gen_ai/` | 20+ | 10+ | 50% | 🔴 |
| `machine_learning/` | 15+ | 8+ | 53% | 🔴 |
| `management/` | 60+ | 40+ | 67% | 🟡 |
| `developer_tools/` | 20+ | 10+ | 50% | 🔴 |
| `marketplace/` | 10+ | 5+ | 50% | 🔴 |
| `financial/` | 15+ | 8+ | 53% | 🔴 |
| `game_tech/` | 10+ | 5+ | 50% | 🔴 |
| `satellite/` | 5+ | 2+ | 40% | 🔴 |

**Status**: 🟡 Precisa melhorar - Coverage 54%

**Gaps Críticos**:
- `analytics/` - Athena, Glue, EMR
- `gen_ai/` - Bedrock, SageMaker
- `satellite/` - Ground Station

---

### 3️⃣ AI Agent

| Componente | Teste | Gap |
|------------|-------|-----|
| `oracle/cost_predictor.py` | ✅ Existe | ✅ |
| `oracle/pricing_engine.py` | ✅ Existe | ✅ |
| `models/anomaly_detector.py` | ✅ Existe | ✅ |
| `models/baseline_models.py` | ✅ Existe | ✅ |
| `models/predictive_compliance.py` | ✅ Existe | ✅ |
| `models/intelligent_correlator.py` | ✅ Existe | ✅ |
| `matrix_grpc_server.py` | ⚠️ Parcial | 🟡 |
| `proto/` | N/A (generated) | - |

**Status**: 🟢 Bom - Coverage 91%

---

### 4️⃣ CLI Go

| Componente | Teste Go | Gap |
|------------|----------|-----|
| `cmd/guardian-cli/main.go` | ❌ | 🔴 |
| `commands/auth.go` | ❌ | 🔴 |
| `commands/admin.go` | ❌ | 🔴 |
| `commands/admin_supreme.go` | ❌ | 🔴 |
| `commands/simulate.go` | ❌ | 🔴 |
| `internal/auth/device_flow.go` | ⚠️ 1 test | 🟡 |
| `internal/auth/admin_gate.go` | ❌ | 🔴 |
| `internal/aws/session_manager.go` | ⚠️ 1 test | 🟡 |
| `internal/resilience/auto_healing.go` | ❌ | 🔴 |
| `internal/ui/renderer.go` | ❌ | 🔴 |
| `internal/engine/concurrent_scanner.go` | ⚠️ 1 test | 🟡 |
| `config/config.go` | ⚠️ 1 test | 🟡 |

**Total**: 7 testes Go para 50+ arquivos

**Status**: 🔴 Crítico - Coverage 14%

---

### 5️⃣ MCP Server

| Componente | Teste | Gap |
|------------|-------|-----|
| `server.py` | ✅ Existe | ✅ |
| `core_server.py` | ✅ Existe | ✅ |
| `http_app.py` | ✅ Existe | ✅ |
| `config.py` | ✅ Existe | ✅ |
| `demo.py` | ⚠️ Parcial | 🟡 |
| `logic/scan_logic.py` | ✅ Existe | ✅ |
| `tools/scan_tools.py` | ✅ Existe | ✅ |
| `tools/compliance_tools.py` | ✅ Existe | ✅ |
| `tools/report_tools.py` | ✅ Existe | ✅ |
| `utils/aws_helpers.py` | ⚠️ Parcial | 🟡 |

**Status**: 🟢 Bom - Coverage 79%

---

### 6️⃣ Core Identity

| Componente | Teste | Gap |
|------------|-------|-----|
| `identity/models.py` | ✅ Existe | ✅ |
| `identity/cache.py` | ✅ Existe | ✅ |
| `identity/__init__.py` | N/A | - |

**Status**: 🟢 Excelente - Coverage 100%+

---

## 🎯 Gap Analysis Summary

### Gaps Críticos (🔴)

| Gap | Componente | Ação Requerida |
|-----|------------|----------------|
| **CLI Go Tests** | `guardian_cli_go/` | Criar 40+ testes Go |
| **Analytics Scanners** | `scanner/analytics/` | Testes Athena, Glue, EMR |
| **Gen AI Scanners** | `scanner/gen_ai/` | Testes Bedrock, SageMaker |
| **Satellite Scanners** | `scanner/satellite/` | Testes Ground Station |

### Gaps Médios (🟡)

| Gap | Componente | Ação |
|-----|------------|------|
| Rate Limit Middleware | `api/middleware/` | Completar testes |
| gRPC Server | `ai_agent/matrix_grpc_server.py` | Testes de integração |
| Network Scanners | `scanner/network/` | +10 testes |
| Management Scanners | `scanner/management/` | +15 testes |

---

## 📈 Plano de Ação para Fechar Gaps

### Sprint 1: CLI Go (Prioridade Alta)

```go
// Testes necessários:
tests/unit/guardian_cli_go/
├── commands/
│   ├── auth_test.go         // Device Flow
│   ├── admin_test.go        // Admin commands
│   ├── admin_supreme_test.go // Revoke-all, Decree
│   └── simulate_test.go     // Oracle integration
├── internal/
│   ├── auth/
│   │   ├── device_flow_test.go
│   │   └── admin_gate_test.go
│   ├── aws/
│   │   └── session_manager_test.go
│   ├── resilience/
│   │   └── auto_healing_test.go
│   └── ui/
│       └── renderer_test.go
└── config/
    ├── config_test.go
    └── storage_test.go
```

**Estimativa**: 15-20 arquivos de teste, ~500 linhas

### Sprint 2: Scanner Gaps

```python
# Testes necessários:
tests/unit/src/guardian_agent/scanner/
├── analytics/
│   ├── test_athena_scanner.py
│   ├── test_glue_scanner.py
│   └── test_emr_scanner.py
├── gen_ai/
│   ├── test_bedrock_scanner.py
│   └── test_sagemaker_scanner.py
├── satellite/
│   └── test_ground_station_scanner.py
└── network/
    ├── test_direct_connect_scanner.py
    └── test_transit_gateway_scanner.py
```

**Estimativa**: 10-15 arquivos, ~1000 linhas

### Sprint 3: Integration Tests

```
tests/integration/
├── cli_grpc/              # CLI ↔ gRPC Oracle
├── mcp_scanner/           # MCP ↔ Scanner Engine
└── api_identity/          # API ↔ Identity Module
```

---

## 🔗 Cross-Reference: Sequence Diagrams → Tests

| Diagrama (`07_Components/`) | Teste Correspondente |
|-----------------------------|---------------------|
| `api/Device Flow Auth` | `test_auth.py::test_device_flow` ✅ |
| `api/JWT Validation` | `test_middleware.py::test_jwt_validation` ✅ |
| `api/Rate Limiting` | ⚠️ Parcial |
| `api/mTLS Certificate` | `test_ca_service.py` ✅ |
| `scanner/Full Discovery` | `test_scan_orchestrator.py` ✅ |
| `scanner/Composite Pattern` | `test_composite_scanner.py` ✅ |
| `scanner/LocalStack` | `test_localstack_integration.py` ✅ |
| `ai_agent/Oracle Cost` | `test_cost_predictor.py` ✅ |
| `ai_agent/Anomaly Detection` | `test_anomaly_detector.py` ✅ |
| `cli/Auth Login` | ❌ Go test missing |
| `cli/Admin Revoke` | ❌ Go test missing |
| `mcp/Tool Discovery` | `test_core_server.py` ✅ |
| `mcp/Scan Execution` | `test_scan_tools.py` ✅ |
| `identity/Tier Access` | `test_identity_models.py` ✅ |

---

## 📋 Checklist de Correlação

- [x] API Layer → Testes correlacionados
- [x] Scanner Engine → Parcialmente correlacionado (54%)
- [x] AI Agent → Testes correlacionados
- [ ] CLI Go → **GAP CRÍTICO** (14%)
- [x] MCP Server → Testes correlacionados
- [x] Core Identity → Testes correlacionados

---

*Análise de correlação gerada em 2025-12-27*
