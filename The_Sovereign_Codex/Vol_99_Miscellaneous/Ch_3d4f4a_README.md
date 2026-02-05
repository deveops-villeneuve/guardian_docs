---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_3d4f4a_README"
original_path: "Project_Documentations/04_As_Is/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `Project_Documentations/04_As_Is/README.md`*

---

# Guardian Agent Enterprise - AS-IS (Estado Atual)

**Data de Atualização**: 2025-12-27
**Status**: Documentação TOGAF Complete + Genesis Scripts ✅

---

## 📊 Visão Geral do Projeto

### Status Global
- **Fase Atual**: Phase 3 - Architecture Documentation & Automation
- **Progresso Geral**: ~80% completo
- **Última Release**: Architecture + TOGAF + Genesis (PR #57, #58)
- **TOGAF Compliance**: 90%

### Métricas
| Métrica | Valor |
|---------|-------|
| Arquivos Python | 722+ |
| Arquivos Go | 50+ |
| Arquivos de Teste | 150+ |
| Scanners AWS | 412+ |
| Documentos Arquitetura | 23 |
| Scripts Genesis | 7 |

---

## 🏗️ Arquitetura Atual

### Estrutura de Pastas Principais
```
guardian_agent_enterprise/
├── src/
│   ├── api/                    # FastAPI Gateway
│   │   ├── routes/             # 5 routers (auth, scans, findings, resources, admin)
│   │   ├── services/           # 7 services
│   │   └── middleware/         # 4 middlewares
│   ├── guardian_agent/
│   │   ├── scanner/            # 412+ scanners AWS
│   │   ├── ai_agent/           # ML models, Oracle, Matrix gRPC
│   │   ├── core/               # Identity, Settings
│   │   └── middleware/         # Chaos Monkey
│   ├── guardian_cli_go/        # CLI em Go
│   │   ├── cmd/                # Comandos
│   │   └── internal/           # AWS, Auth, Resilience, UI
│   └── mcp/                    # Model Context Protocol
├── tests/
│   ├── unit/                   # ~150 arquivos
│   ├── integration/            # Pipeline tests
│   └── e2e/                    # End-to-end
├── infrastructure/
│   ├── AWS/                    # Terraform/CloudFormation
│   ├── docker/                 # Compose files
│   ├── kubernetes/             # Manifests K8s
│   ├── podman/                 # Containerfiles
│   └── monitoring/             # Prometheus/Grafana
└── Project_Documentations/
    ├── 01_Folders_Files_Maps_FFM/
    ├── 02_Testing/
    ├── 03_Architecture/        # 23 documentos TOGAF
    └── Genesis_Bash_Scripts/   # 7 scripts automação
```

---

## 📚 Documentação de Arquitetura (TOGAF 90%)

### Estrutura 03_Architecture/
```
03_Architecture/
├── README.md                   # Índice
├── TOGAF_VALIDATION.md         # Validação TOGAF
├── api/
│   ├── API_ENDPOINTS.md        # 16+ endpoints
│   ├── BACKEND_SERVICES.md     # Services layer
│   └── openapi.yaml            # OpenAPI 3.0 spec
├── cli/
│   └── GUARDIAN_CLI_GO.md      # CLI Go (12 comandos)
├── core/
│   ├── FEATURE_FLAGS.md        # Entitlements por Tier
│   ├── BUSINESS_CAPABILITIES.md
│   ├── USE_CASES.md            # 7 use cases
│   └── [scanners, AI, MCP].md
├── data/
│   ├── DATA_MODELS.md          # MongoDB, Redis, Postgres
│   └── MONGODB_SCHEMAS.md      # JSON Schemas validação
├── infrastructure/             # Containers, CI/CD
├── demo-tier/
│   └── MATRIX_ARCHITECTURE.md  # Simulação Demo
└── legacy/                     # Docs arquivados
```

---

## 🔧 Genesis Scripts (Automação)

### Estrutura Genesis_Bash_Scripts/
```
Genesis_Bash_Scripts/
├── genesis.sh                  # 🎯 Master orchestrator
├── Genesis_Pastas_Arquivos/    # 1️⃣ Estrutura
├── Genesis_Infrastructure/     # 2️⃣ Docker/K8s/LocalStack
├── Genesis_Data_Bases/         # 3️⃣ MongoDB/Redis
├── Genesis_src/                # 4️⃣ Dependencies
├── Genesis_Cursorrules/        # 5️⃣ IDE config
└── Genesis_Piramide_Tests/     # 6️⃣ Test setup
```

**Uso:**
```bash
./genesis.sh --full  # Setup completo
```

---

## 🎯 Tiers e Feature Flags

| Feature | Demo | Pro | Enterprise |
|---------|:----:|:---:|:----------:|
| Sandbox Access | ✅ | ✅ | ✅ |
| Cloud Access | ❌ | ✅ | ✅ |
| Oracle View | ❌ | ✅ | ✅ |
| Auto-Remediation | ❌ | ❌ | ✅ |
| Multi-Account | ❌ | ❌ | ✅ |
| mTLS Auth | ❌ | ❌ | ✅ |

---

## � Infraestrutura

### Servidores
| Serviço | Host | Porta |
|---------|------|-------|
| FastAPI | 192.168.1.48 | 8000 |
| MongoDB | 192.168.1.48 | 27017 |
| Redis | 192.168.1.48 | 6379 |
| Jenkins | 192.168.1.48 | 8090 |
| MCP Server | localhost | 5000 |

### Containers (Podman)
- API Gateway
- Celery Worker
- Flower (monitoring)
- MCP Server
- Redis
- MongoDB

---

## � Conquistas Recentes

### Architecture Docs (PR #57) ✅
- 23 documentos de arquitetura
- Reorganização TOGAF (90% compliance)
- OpenAPI 3.0 spec
- Genesis scripts

### Oracle/Multi-cloud (PR #58) ✅
- API Routes & Middleware
- Certificados mTLS
- Podman Infrastructure
- Dependencies update

---

## 🧪 Testes

### Estrutura
```
tests/
├── unit/           # 150+ arquivos
├── integration/    # Pipeline tests
├── e2e/           # End-to-end
├── performance/   # Load tests
├── security/      # Sec scans
└── stress/        # Stress tests
```

### Cobertura
- **Total de Testes**: ~1000+
- **Cobertura Global**: ~55%
- **Pass Rate**: 100%

---

## ⚙️ CI/CD

### GitHub Actions
- Flake8 (enforced)
- Black formatting
- isort import sorting
- Python 3.9, 3.10, 3.11

### Jenkins
- 6 jobs granulares
- 5-stage structure
- JUnit + HTML reports

---

**Última Atualização**: 2025-12-27 06:50 UTC
**Responsável**: VM.'. (Antigravity AI) + Ir.'. (Villeneuve)
**Status**: ✅ TOGAF Compliant (90%)
