---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_d39d7c_README"
original_path: "Project_Documentations/05_Design/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/README.md`*

---

# 📐 Design Documentation

> Documentos de Design do Guardian Agent Enterprise

**Última Atualização**: 2025-12-27

---

## Estrutura

| Categoria | Documentos | Status |
|-----------|------------|--------|
| Arquitetura Base | 4 | ✅ Ativos |
| Matrix/Phase 4 | 6 | ✅ Ativos |
| FinOps/Phase 6 | 1 | ✅ NEW |
| Boto3/Coverage | 4 | 🗂️ Legado |
| Work Logs | 3 | 🗂️ Histórico |

---

## Documentos Ativos (Atualizados)

### Arquitetura Core

| # | Documento | Descrição |
|---|-----------|-----------|
| 01 | [REFERENCE_ARCHITECTURE.md](01_REFERENCE_ARCHITECTURE.md) | Arquitetura de referência |
| 04 | [COMPONENT_ARCHITECTURE.md](04_COMPONENT_ARCHITECTURE.md) | Componentes do sistema |
| 04 | [CI_QA_CD_STRATEGY.md](04_CI_QA_CD_STRATEGY.md) | Estratégia CI/CD |

### Matrix Architecture (Phase 4)

| # | Documento | Descrição |
|---|-----------|-----------|
| 05 | [MATRIX_ARCHITECTURE_PHASE4.md](05_MATRIX_ARCHITECTURE_PHASE4.md) | Demo Tier completo |
| 06 | [IDENTITY_CONTROLLER_ANALYSIS.md](06_IDENTITY_CONTROLLER_ANALYSIS.md) | Sistema de identidade |
| 07 | [STS_BREAKGLASS_PROTOCOL.md](07_STS_BREAKGLASS_PROTOCOL.md) | Protocolo de emergência |
| 08 | [PHASE4_IMPLEMENTATION_STATUS.md](08_PHASE4_IMPLEMENTATION_STATUS.md) | Status implementação |
| 09 | [PHASE4_WALKTHROUGH.md](09_PHASE4_WALKTHROUGH.md) | Guia passo-a-passo |
| 10 | [MATRIX_SCRIBE_MANUAL.md](10_MATRIX_SCRIBE_MANUAL.md) | Manual do scribe |

### Platform & CLI

| # | Documento | Descrição |
|---|-----------|-----------|
| 11 | [PLATFORM_IDENTITY.md](11_PLATFORM_IDENTITY.md) | Device Flow + JWT |
| 13 | [OPTIMIZATION_GRPC.md](13_OPTIMIZATION_GRPC.md) | gRPC Oracle optimization |
| 14 | [ADMIN_SOVEREIGNTY.md](14_ADMIN_SOVEREIGNTY.md) | Comandos admin |
| 15 | [CLI_SUPREME_COMMAND.md](15_CLI_SUPREME_COMMAND.md) | Comandos supremos |
| 16 | [VISUAL_SOVEREIGNTY.md](16_VISUAL_SOVEREIGNTY.md) | UI Vault-Tec |

### FinOps & K3s (Phase 6)

| # | Documento | Descrição |
|---|-----------|-----------|
| 17 | [FINOPS_DASHBOARD.md](17_FINOPS_DASHBOARD.md) | Telegram UI & Cost Dashboard |

---

## Mapeamento para Código

### Platform Identity (11)

```
Código Implementado:
├── src/api/routes/auth.py           # Device Flow endpoints
├── src/api/services/auth_service.py # JWT + Device codes
├── src/api/services/ca_service.py   # mTLS certificates
└── src/guardian_agent/core/identity/
    ├── models.py                    # UserTier, UserEntitlements
    └── cache.py                     # Session cache
```

### CLI Commands (14, 15)

```
Código Implementado:
└── src/guardian_cli_go/cmd/guardian-cli/commands/
    ├── admin.go          # Comandos admin básicos
    ├── admin_supreme.go  # Revoke-all, Decree
    ├── auth.go           # Device Flow login
    └── simulate.go       # Oracle prediction
```

### gRPC Oracle (13)

```
Código Implementado:
└── src/guardian_agent/ai_agent/
    ├── matrix_grpc_server.py
    ├── oracle/
    │   ├── cost_predictor.py
    │   └── pricing_engine.py
    └── proto/
        ├── matrix.proto
        ├── matrix_pb2.py
        └── matrix_pb2_grpc.py
```

### Visual UI (16)

```
Código Implementado:
└── src/guardian_cli_go/internal/ui/
    └── renderer.go       # Vault-Tec ASCII UI
```

---

## Documentos Legados

| Documento | Status |
|-----------|--------|
| BOTO3_COVERAGE_ANALYSIS.md | 🗂️ Superseded |
| BOTO3_COVERAGE_REPORT.md | 🗂️ Superseded |
| BOTO3_IMPLEMENTATION_TASKS.md | 🗂️ Superseded |
| TEST_COVERAGE_IMPROVEMENT_PLAN.md | 🗂️ Ver 02_Testing/ |
| SOLID_ADHERENCE_REPORT.md | 🗂️ Histórico |
| SOLID_REFACTORING_PLAN.md | 🗂️ Histórico |
| WORK_LOG_PHASE*.md | 🗂️ Histórico |

---

## Métricas Atuais do Código

| Componente | Arquivos | Path |
|------------|----------|------|
| API Routes | 8 | `src/api/routes/` |
| API Services | 7 | `src/api/services/` |
| Scanners AWS | 412+ | `src/guardian_agent/scanner/` |
| AI Agent | 15+ | `src/guardian_agent/ai_agent/` |
| CLI Commands | 4 | `src/guardian_cli_go/cmd/` |
| CLI Internal | 12+ | `src/guardian_cli_go/internal/` |
| FinOps Bot | 1 | `src/bot/` |
| Orchestrator | 1 | `src/api/services/scan_orchestrator.py` |

---

## Referências Cruzadas

| Design Doc | Arquitetura Doc |
|------------|-----------------|
| Platform Identity | `03_Architecture/core/FEATURE_FLAGS.md` |
| Matrix Architecture | `03_Architecture/demo-tier/MATRIX_ARCHITECTURE.md` |
| CLI Commands | `03_Architecture/cli/GUARDIAN_CLI_GO.md` |
| gRPC Oracle | `03_Architecture/api/BACKEND_SERVICES.md` |

---

*Gerado automaticamente com base no código fonte*
