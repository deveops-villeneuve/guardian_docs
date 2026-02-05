---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_baa845_04_PROJECT_STRUCTURE"
original_path: "Project_Documentations/00_ROOT/04_PROJECT_STRUCTURE.md"
migration_date: "2026-01-31"
---

# 04 Project Structure

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/04_PROJECT_STRUCTURE.md`*

---

# Guardian Agent Enterprise - Project Structure

> Updated: January 2026 | Version: 4.0.6 (Release 06 - Justo e Perfeito)

## 📁 Unified Source Structure

All application code is centralized in `src/`:

```
src/
├── guardian_agent/         # Core scanner and ML engine (Python)
│   ├── ai_agent/          # AI/ML components
│   │   ├── models/        # ML models (anomaly, correlation, predictive)
│   │   ├── workers/       # Background ML workers
│   │   ├── auto_remediation/  # Auto-fix engine
│   │   ├── proto/             # gRPC Protobuf Definitions (matrix.proto)
│   │   └── matrix_grpc_server.py
│   ├── analyzer/          # Compliance analysis
│   │   └── compliance/    # Rules, calculators (7 frameworks)
│   ├── analytics/         # Analytics engine
│   ├── scanner/           # AWS service scanners (719 files)
│   │   ├── compute/       # EC2, Lambda, ECS, EKS
│   │   ├── storage/       # S3, EBS, EFS, Glacier
│   │   ├── database/      # RDS, DynamoDB, Aurora
│   │   ├── security/      # IAM, KMS, Secrets Manager
│   │   ├── network/       # VPC, Route53, CloudFront
│   │   └── machine_learning/  # Bedrock, SageMaker
│   ├── monetization/      # Tier system, payment gateway
│   ├── config/            # Configuration
│   └── utils/             # Utilities
│
├── api/                    # FastAPI Gateway
│   ├── main.py            # App entrypoint
│   ├── routes/            # API endpoints
│   │   └── auth.py        # Identity & Auth
│   ├── services/          # Business logic
│   │   ├── auth_service.py
│   │   ├── jwt_handler.py
│   │   └── notification_handler.go  # FinOps Notifications
│   ├── middleware/        # Auth, rate limiting
│   └── tasks/             # Celery async tasks
│
├── mcp/                    # Model Context Protocol Server
│   ├── server.py          # MCP main server
│   ├── tools/             # LLM tools (scan, compliance, findings)
│   └── utils/             # Cache, client, summarizer
│
├── bot/                    # Telegram Bot (Go)
│   └── feature_flags.go   # FinOps Controls
│
├── finance/               # FinOps Module (Go)
│   └── burn_rate.go       # Burn Rate Calculator
│
└── guardian_cli_go/        # Go CLI V2
    ├── cmd/guardian-cli/
    │   ├── main.go         # Entry + Gatekeeper
    │   ├── ascend_cmd.go   # Tier upgrade
    │   └── commands/       # auth, scan, deploy
    └── internal/
        ├── auth/           # Feature gating
        ├── client/         # gRPC Client
        ├── engine/         # Concurrent Scanner
        └── sandbox/        # ISIS MockSandbox
```

## 🏗️ Infrastructure & Deployment

```
infrastructure/
├── kubernetes/            # K3s Manifests (Production)
│   └── manifests/
│       └── deployments/   # API, Worker, Mongo, Redis
├── helm/                  # Helm Charts
│   └── guardian-agent/
├── podman/                # Podman Scripts + Microservices
│   ├── Containerfile.*
│   └── docker-compose.yml
├── AWS/                   # CloudFormation Templates
│   └── Cloudformation/
│       └── Master_HA_Resilience.yaml  # FinOps Alarms
└── terraform/             # IaC Modules
```

## 🧪 Test Structure

Tests mirror the source structure:

```
tests/
├── unit/src/                    # Unit tests (2,100+)
│   ├── guardian_agent/
│   │   ├── ai_agent/
│   │   ├── analyzer/
│   │   ├── scanner/
│   │   └── monetization/
│   └── api/
├── integration/                 # Integration tests
│   ├── api/
│   ├── scanner/
│   └── ai_agent/
├── e2e/                         # End-to-end tests
├── performance/                 # Performance tests
├── security/                    # Security tests
└── stress/                      # Stress tests
```

## 📚 Documentation (17 Pillars)

```
Project_Documentations/
├── 00_ROOT/               # Constitution, Indexes
├── 01_FFM/                # Releases, Roadmap
├── 02_Testing/            # Test shadows
├── 03_Architecture/       # TOGAF, Infrastructure
├── 04_As_Is/              # Current state
├── 05_Design/             # UI Patterns
├── 06_Cycles/             # SDLC, History
├── 07_Components/         # API, Scanner, MCP
├── 08_Technical/          # Standards, CI/CD
├── 09_Guides/             # How-to
├── 10_Planning/           # Backlog
├── 11_Reports/            # Analysis
├── 12_Schema_Horus_Protocol/  # AWS Schemas (21K+)
├── 13_Historical/         # Archive
├── 14_Genesis/            # Origin
├── 15_Knowledge/          # AI Docs
└── 16_Mockups_ISIS/       # Mirror World (21K+)
```

## 🔧 Configuration Files

```
├── pyproject.toml         # Poetry config
├── go.mod                 # Go modules
├── pytest.ini             # Pytest config
├── .pre-commit-config.yaml
├── .cursorrules           # AI assistant rules (15 rules)
├── sonar-project.properties
└── Jenkinsfile
```

## 📊 Metrics

| Category | Count |
|----------|------:|
| Source Files (Python) | 927 |
| Source Files (Go) | 92 |
| Test Files | 2,162 |
| Unit Tests | 1,170+ |
| Scanner Files | 719 |
| AWS Services Covered | 107 |
| Horus Schemas | 21,744 |
| ISIS Mocks | 21,744 |
| Documentation Pillars | 17 |

---

> Last updated: 2026-01-02 (Release 06 - Justo e Perfeito)
