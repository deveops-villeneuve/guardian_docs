---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_55670c_README"
original_path: "Project_Documentations/07_Components/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/README.md`*

---

# 🔬 Software Engineering Components - Forensic Analysis

> **Virtuous Circle**: This folder documents "The Pieces" (Column 07). Ensure any changes here are reflected in Code (`src`), Tests (`02`), and Schemas (`12`). See `AI_CONSCIOUSNESS.md`.

> Análise forense completa de todos os componentes de engenharia de software

**Data da Análise**: 2025-12-27
**Método**: Análise estática do código fonte

---

## 📁 Estrutura da Documentação

```
components/
├── README.md                          # Este índice
├── MEMORY_MODULE.md                   # Módulo de memória
├── COMPONENT_TEST_CORRELATION.md      # 🔗 Correlação com testes
├── api/
│   └── SEQUENCE_DIAGRAMS.md           # 4 diagramas
├── scanner/
│   └── SEQUENCE_DIAGRAMS.md           # 5 diagramas
├── ai_agent/
│   └── SEQUENCE_DIAGRAMS.md           # 5 diagramas
├── cli/
│   └── SEQUENCE_DIAGRAMS.md           # 5 diagramas
├── mcp/
│   └── SEQUENCE_DIAGRAMS.md           # 5 diagramas
└── identity/
    └── SEQUENCE_DIAGRAMS.md           # 5 diagramas
```

**Total: 29 diagramas de sequência Mermaid**

**📊 Cobertura de Testes:**
| Componente | Cobertura |
|------------|-----------|
| API | 137% ✅ |
| Scanner | 54% 🟡 |
| AI Agent | 91% ✅ |
| CLI Go | 14% 🔴 |
| MCP | 79% ✅ |

---

## 📊 Executive Summary

| Camada | Componentes | Arquivos | Linguagem |
|--------|-------------|----------|-----------|
| **API Layer** | 3 módulos | 20+ | Python |
| **Scanner Engine** | 15 categorias | 412+ | Python |
| **AI Agent** | 4 módulos | 20+ | Python |
| **CLI** | 4 comandos | 50+ | Go |
| **MCP Server** | 3 módulos | 10+ | Python |

**Total**: ~500+ arquivos de código fonte

---

## 🏛️ Arquitetura de Componentes

```
┌─────────────────────────────────────────────────────────────────────┐
│                          CLIENTS                                     │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐                 │
│  │   Go CLI    │  │   Web UI    │  │ AI Agents   │                 │
│  │  (Cobra)    │  │  (Future)   │  │ (MCP/gRPC)  │                 │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘                 │
└─────────┼────────────────┼────────────────┼─────────────────────────┘
          │                │                │
┌─────────▼────────────────▼────────────────▼─────────────────────────┐
│                        API GATEWAY (FastAPI)                         │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐  │
│  │  Auth   │  │  Scans  │  │Findings │  │Resources│  │  Admin  │  │
│  │ Routes  │  │ Routes  │  │ Routes  │  │ Routes  │  │ Routes  │  │
│  └────┬────┘  └────┬────┘  └────┬────┘  └────┬────┘  └────┬────┘  │
└───────┼────────────┼────────────┼────────────┼────────────┼─────────┘
        │            │            │            │            │
┌───────▼────────────▼────────────▼────────────▼────────────▼─────────┐
│                         SERVICES LAYER                               │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐  ┌────────────┐    │
│  │ AuthService│  │ScanOrchest.│  │FindingsSvc │  │ CAService  │    │
│  └─────┬──────┘  └─────┬──────┘  └─────┬──────┘  └─────┬──────┘    │
└────────┼───────────────┼───────────────┼───────────────┼────────────┘
         │               │               │               │
┌────────▼───────────────▼───────────────▼───────────────▼────────────┐
│                       CORE ENGINE                                    │
│  ┌────────────────┐  ┌────────────────┐  ┌────────────────┐        │
│  │ SCANNER ENGINE │  │   AI AGENT     │  │  MCP SERVER    │        │
│  │   412+ scans   │  │ Oracle/Matrix  │  │   5 tools      │        │
│  └───────┬────────┘  └───────┬────────┘  └───────┬────────┘        │
└──────────┼───────────────────┼───────────────────┼──────────────────┘
           │                   │                   │
┌──────────▼───────────────────▼───────────────────▼──────────────────┐
│                        DATA LAYER                                    │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐            │
│  │ MongoDB  │  │  Redis   │  │ Postgres │  │   AWS    │            │
│  │ (primary)│  │ (cache)  │  │ (audit)  │  │ (source) │            │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘            │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 1️⃣ API Layer (`src/api/`)

### Estrutura
```
src/api/
├── main.py                 # FastAPI app entry point
├── core/
│   ├── __init__.py
│   └── config.py           # Settings, Environment
├── routes/                 # 8 routers
│   ├── __init__.py
│   ├── auth.py             # Device Flow, Login
│   ├── admin.py            # Admin operations
│   ├── scans.py            # Scan management
│   ├── findings.py         # Security findings
│   ├── resources.py        # AWS resources
│   ├── reports.py          # Compliance reports
│   └── compliance.py       # Compliance checks
├── services/               # 7 services
│   ├── auth_service.py     # JWT, Device codes
│   ├── ca_service.py       # mTLS certificates
│   ├── jwt_handler.py      # Token signing
│   ├── scan_orchestrator.py
│   ├── findings_service.py
│   ├── resource_analyzer.py
│   └── resource_analyzer_factory.py
├── middleware/             # 5 middlewares
│   ├── auth.py             # JWT validation
│   ├── authorization.py    # RBAC
│   ├── rate_limit.py       # Rate limiting
│   ├── security.py         # CORS, headers
│   └── __init__.py
└── tasks/
    └── scan_tasks.py       # Background tasks
```

### Endpoints
| Route | Methods | Descrição |
|-------|---------|-----------|
| `/auth/*` | POST, GET | Device Flow, Login |
| `/scans/*` | POST, GET, DELETE | Scan lifecycle |
| `/findings/*` | GET | Security findings |
| `/resources/*` | GET | AWS inventory |
| `/admin/*` | POST | Admin operations |

---

## 2️⃣ Scanner Engine (`src/guardian_agent/scanner/`)

### Categorias (15+)
```
scanner/
├── compute/              # EC2, Lambda, ECS, EKS
│   ├── containers/       # 6 scanners
│   └── ec2_scanner.py    # + 10 scanners
├── storage/              # S3, EBS, EFS
├── security/             # IAM, KMS, GuardDuty
├── identity/             # Organizations, SSO
├── database/             # RDS, DynamoDB, ElastiCache
├── network/              # VPC, CloudFront, Route53
├── analytics/            # Athena, Glue, EMR
├── gen_ai/               # Bedrock, SageMaker
├── machine_learning/     # ML services
├── management/           # CloudWatch, Config
│   ├── cost_optimization/
│   ├── governance/
│   └── operations/
├── developer_tools/      # CodeBuild, CodePipeline
├── marketplace/          # AWS Marketplace
├── financial/            # Cost Explorer
├── game_tech/            # GameLift
└── satellite/            # Ground Station
```

### Padrão Composite
```python
class CompositeScanner:
    """Orquestra múltiplos scanners de uma categoria"""

    def __init__(self, category: str):
        self.scanners = self._load_scanners(category)

    async def scan(self, config: ScanConfig) -> list[Finding]:
        results = []
        for scanner in self.scanners:
            findings = await scanner.scan(config)
            results.extend(findings)
        return results
```

---

## 3️⃣ AI Agent (`src/guardian_agent/ai_agent/`)

### Estrutura
```
ai_agent/
├── __init__.py
├── matrix_grpc_server.py   # gRPC server
├── oracle/
│   ├── cost_predictor.py   # Cost predictions
│   └── pricing_engine.py   # Pricing models
├── proto/
│   ├── matrix.proto        # Protocol definition
│   ├── matrix_pb2.py       # Generated
│   └── matrix_pb2_grpc.py  # Generated
└── models/
    ├── anomaly_detector.py
    ├── baseline_models.py
    ├── predictive_compliance.py
    ├── intelligent_correlator.py
    └── ai_enhanced_compliance_calculator.py
```

### gRPC Services
```protobuf
service MatrixOracle {
    rpc PredictCost(CostRequest) returns (CostPrediction);
    rpc SimulateImpact(ImpactRequest) returns (ImpactResult);
    rpc GetRecommendations(ResourceContext) returns (Recommendations);
}
```

---

## 4️⃣ CLI Go (`src/guardian_cli_go/`)

### Estrutura
```
guardian_cli_go/
├── cmd/
│   ├── guardian-cli/
│   │   ├── main.go              # Entry point
│   │   ├── commands/
│   │   │   ├── admin.go         # Admin básico
│   │   │   ├── admin_supreme.go # Revoke-all, Decree
│   │   │   ├── auth.go          # Device Flow
│   │   │   └── simulate.go      # Oracle predict
│   │   ├── misc_cmds.go
│   │   └── report_cmd.go
│   └── flight-test/             # Integration tests
├── internal/
│   ├── auth/
│   │   ├── device_flow.go       # RFC 8628
│   │   └── admin_gate.go        # Admin verification
│   ├── aws/
│   │   └── session_manager.go   # Tier-based routing
│   ├── resilience/
│   │   └── auto_healing.go      # Retry + Circuit Breaker
│   ├── governance/
│   │   └── policy_engine.go     # Tier policies
│   ├── ui/
│   │   └── renderer.go          # Vault-Tec ASCII
│   ├── engine/
│   │   ├── concurrent_scanner.go
│   │   └── multicloud_scanner.go
│   └── middleware/
│       └── entitlements.go      # Feature flags
├── config/
│   ├── config.go
│   └── storage.go
├── scanners.go                  # 412+ scanner defs
└── build_all.sh                 # Cross-compile
```

### Comandos
| Comando | Flag | Descrição |
|---------|------|-----------|
| `auth login` | - | Device Flow |
| `auth status` | - | Session status |
| `admin create-user` | `--email`, `--tier` | Create user |
| `admin decree` | `--policy` | Apply policy |
| `admin revoke-all` | - | Emergency revoke |
| `simulate` | `--currency` | Oracle prediction |
| `scan` | `--account`, `--all` | Run scan |
| `dashboard` | - | TUI interface |

---

## 5️⃣ MCP Server (`src/mcp/`)

### Estrutura
```
mcp/
├── __init__.py
├── server.py               # Entry point
├── core_server.py          # MCP protocol
├── http_app.py             # HTTP transport
├── config.py               # Settings
├── demo.py                 # Demo mode
├── logic/
│   ├── __init__.py
│   └── scan_logic.py       # Scan business logic
├── tools/
│   ├── __init__.py
│   ├── scan_tools.py       # Scan tool
│   ├── compliance_tools.py # Compliance tool
│   └── report_tools.py     # Report tool
├── utils/
│   ├── batch/
│   │   └── models.py       # Batch processing
│   └── aws_helpers.py
└── data/
│   └── mock_data.json      # Demo data
```

### Tools Disponíveis
| Tool | Descrição |
|------|-----------|
| `scan_aws` | Execute AWS scan |
| `check_compliance` | Compliance check |
| `generate_report` | Generate report |
| `list_findings` | List findings |
| `get_recommendations` | AI recommendations |

---

## 6️⃣ Core Identity (`src/guardian_agent/core/`)

### Estrutura
```
core/
├── __init__.py
└── identity/
    ├── __init__.py
    ├── models.py           # UserTier, UserEntitlements
    └── cache.py            # Session cache
```

### Models
```python
class UserTier(str, Enum):
    DEMO = "demo"
    PRO = "pro"
    ENTERPRISE = "enterprise"

class UserEntitlements(BaseModel):
    tier: UserTier
    entitlements: list[str]
    organization_id: str | None = None

    def has_entitlement(self, feature: str) -> bool:
        return feature in self.entitlements
```

---

## 🔗 Dependências Entre Componentes

```mermaid
graph TD
    CLI[Go CLI] --> API[FastAPI Gateway]
    MCP[MCP Server] --> API

    API --> Services[Services Layer]
    Services --> Scanner[Scanner Engine]
    Services --> AI[AI Agent]

    Scanner --> AWS[AWS SDK]
    AI --> gRPC[gRPC Oracle]

    Services --> MongoDB
    Services --> Redis
    Services --> Postgres
```

---

## 📈 Métricas Forenses

| Métrica | Valor |
|---------|-------|
| **Linhas de Código Python** | ~50,000+ |
| **Linhas de Código Go** | ~5,000+ |
| **Arquivos Python** | 722+ |
| **Arquivos Go** | 50+ |
| **Scanners AWS** | 412+ |
| **API Endpoints** | 16+ |
| **gRPC Methods** | 3+ |
| **MCP Tools** | 5 |
| **CLI Commands** | 8 |

---

*Análise forense gerada em 2025-12-27*
