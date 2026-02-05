# ISIS World Mirror - Complete Code Audit

> **Date**: 2026-01-31  
> **Sprint**: 46 - Sovereign Codex  
> **Status**: ✅ Production Ready

---

## 📐 Architecture Overview

```mermaid
graph TB
    subgraph "Interfaces"
        CLI_GO[CLI Go]
        CLI_PY[CLI Python]
        API[FastAPI Routes]
        TEL[Telegram Bot]
        MCP[MCP Agent Tools]
        PAN[Panopticon UI]
    end
    
    subgraph "ISIS Core"
        CLIENT[IsisClient<br>Mock Boto3]
        HANDLERS[Service Handlers<br>S3/KMS/EC2/IAM/RDS]
        SESSION[Session Manager]
    end
    
    subgraph "Infrastructure"
        LS[LocalStack 4.0]
        MONGO[MongoDB isis_world]
        SSE[Matrix SSE Stream]
    end
    
    CLI_GO --> API
    CLI_PY --> API
    TEL --> API
    MCP --> API
    PAN --> API
    
    API --> CLIENT
    CLIENT --> HANDLERS
    HANDLERS --> MONGO
    
    API --> SSE
    SESSION --> MONGO
    
    LS -.-> HANDLERS
```

---

## 📁 Source Code Structure

### Python Backend (12 files)

| File | Path | LOC | Purpose |
|------|------|-----|---------|
| **client.py** | `demo/isis/client.py` | 100 | Mock Boto3 client |
| **handlers.py** | `demo/isis/handlers.py` | 232 | S3/KMS/EC2/IAM/RDS handlers |
| **session.py** | `demo/isis/session.py` | 100 | Session management |
| **constants.py** | `demo/isis/constants.py` | 35 | Demo account IDs |
| **resources.py** | `demo/isis/resources.py` | 50 | Resource templates |
| **isis.py** | `api/routes/isis.py` | 458 | 14 API endpoints |
| **isis.py** | `decree_manager/remediation/isis.py` | - | Remediation logic |
| **isis.py** | `mcp/tools/isis.py` | 68 | MCP agent tools |
| **isis_soc_service.py** | `telegram_bot/` | 255 | SOC data service |
| **soc_seeder.py** | `demo/seth_seeder/` | 232 | Alert/case seeder |
| **isis_threat_intel_seeds.py** | `matrix/` | - | Threat intel data |
| **demo_aggregator.py** | `threat_intel/` | - | Data aggregation |

### Go CLI (10 files)

| File | Purpose |
|------|---------|
| **isis_cmd.go** | Main router (12 subcommands) |
| **isis_cmd_stats.go** | Statistics display |
| **isis_cmd_findings.go** | Security findings list |
| **isis_cmd_resources.go** | AWS resource inventory |
| **isis_cmd_remediate.go** | Heal/fix commands |
| **isis_cmd_matrix.go** | Matrix event viewer |
| **isis_api_cmd.go** | API-based operations |
| **isis_db_cmd.go** | Direct MongoDB access |
| **localstack_manager.go** | LocalStack operations |
| **isis.go** (mongodb) | Database queries |

---

## 🔌 API Endpoints (14 total)

| Method | Endpoint | Function |
|--------|----------|----------|
| GET | `/isis/health` | Health check |
| GET | `/isis/dashboard` | Mock dashboard data |
| GET | `/isis/scenarios` | List scenarios |
| POST | `/isis/simulation/{id}` | Run simulation |
| POST | `/isis/session` | Create session |
| POST | `/isis/session/{id}/inject` | Inject event |
| POST | `/isis/session/{id}/what-if` | What-if analysis |
| GET | `/isis/matrix/stream` | SSE event stream |
| GET | `/isis/stats` | System statistics |
| GET | `/isis/services` | 85+ service grid |

---

## 🔧 Service Handlers

### IsisClient (Mock Boto3)

```python
class IsisClient:
    """Intercepts AWS SDK calls → MongoDB"""
    
    _handlers = {
        "s3": S3Handler,
        "kms": KMSHandler,
        "ec2": EC2Handler,
        "iam": IAMHandler,
        "rds": RDSHandler,
    }
```

### Handler Methods

| Service | Methods |
|---------|---------|
| **S3** | list_buckets, get_bucket_encryption, get_public_access_block |
| **KMS** | list_keys, get_key_rotation_status, get_key_policy, enable_key_rotation |
| **EC2** | describe_security_groups, revoke_security_group_ingress |
| **IAM** | list_access_keys, update_access_key |
| **RDS** | describe_db_instances, modify_db_instance |

---

## 💾 MongoDB Collections

**Database**: `isis_world`

| Collection | Purpose | Fields |
|------------|---------|--------|
| `account_DEMO_state_categorized` | Resource state | service, resource_type, ComplianceScore |
| `soc_alerts` | Security alerts | alert_id, severity, mitre_technique |
| `soc_cases` | Investigation cases | case_id, status, priority |

---

## 🎮 CLI Commands (Go)

```bash
guardian-cli isis stats       # System metrics
guardian-cli isis findings    # Security findings
guardian-cli isis resources   # AWS resources
guardian-cli isis health      # Service health
guardian-cli isis api         # API operations
guardian-cli isis db          # MongoDB access
guardian-cli isis dashboard   # Interactive TUI
guardian-cli isis scenario    # Run scenarios
guardian-cli isis mirror dojo # 4D simulation
guardian-cli isis remediate   # Fix issues
guardian-cli isis matrix      # Event stream
```

---

## 🤖 Integration Points

### MCP Agent Tools

```python
# 3 functions for AI agent access
start_simulation(scenario_type, duration_minutes)
inject_scenario(session_id, condition)
run_what_if(session_id, action)
```

### Telegram Bot

```python
class ISISSOCService:
    """SOC data from isis_world database"""
    
    async def get_report(hours=24) -> SOCReport
    async def get_status() -> SOCStatus
```

### Panopticon UI

- Matrix SSE stream at `/isis/matrix/stream`
- Canvas HUD via `/isis/stats`
- ServiceStatusGrid via `/isis/services` (85+ services)

---

## 🔄 Data Flow

```
┌─────────────────────────────────────────────────────────────┐
│                    USER INTERFACES                          │
├─────────────┬──────────┬──────────┬────────────┬───────────┤
│ CLI Go      │ CLI Py   │ Telegram │ Panopticon │ MCP Agent │
└──────┬──────┴────┬─────┴────┬─────┴─────┬──────┴────┬──────┘
       │           │          │           │           │
       └───────────┴──────────┴───────────┴───────────┘
                              │
                    ┌─────────▼─────────┐
                    │   FastAPI Routes  │
                    │   (isis.py)       │
                    └─────────┬─────────┘
                              │
            ┌─────────────────┼─────────────────┐
            ▼                 ▼                 ▼
    ┌───────────────┐ ┌───────────────┐ ┌───────────────┐
    │ IsisClient    │ │ SessionMgr   │ │ Matrix SSE    │
    │ (Mock Boto3)  │ │              │ │               │
    └───────┬───────┘ └───────┬───────┘ └───────────────┘
            │                 │
            ▼                 ▼
    ┌───────────────────────────────────────────────────┐
    │              MongoDB (isis_world)                 │
    │  ┌─────────────┐ ┌──────────┐ ┌─────────────────┐ │
    │  │ resources   │ │ alerts   │ │ cases           │ │
    │  └─────────────┘ └──────────┘ └─────────────────┘ │
    └───────────────────────────────────────────────────┘
```

---

## ✅ Completeness Checklist

| Layer | Status | Files |
|-------|--------|-------|
| API Routes | ✅ | 1 file, 14 endpoints |
| Mock Client | ✅ | client.py + handlers.py |
| Service Handlers | ✅ | 5 services (S3/KMS/EC2/IAM/RDS) |
| CLI Go | ✅ | 10 files, 12 subcommands |
| CLI Python | ✅ | 5 files in commands/isis/ |
| MCP Integration | ✅ | 3 tools |
| Telegram | ✅ | ISISSOCService |
| MongoDB | ✅ | isis_world database |
| LocalStack | ✅ | localstack_manager.go |
| SSE Stream | ✅ | matrix_stream endpoint |

---

## 🏗️ Guardian CLI Go - Architecture Layers

### Layer Structure (54 Internal Modules)

```mermaid
graph TB
    subgraph "Layer 1: Entry Point"
        MAIN[main.go]
        CMD[cmd/guardian-cli/]
    end
    
    subgraph "Layer 2: Commands"
        SCAN[scan_cmd.go]
        ISIS[isis_cmd.go]
        PULSE[pulse_cmd.go]
        AUTH[auth_cmd.go]
        LEDGER[ledger_cmd.go]
        TUI[tui_cmd.go]
    end
    
    subgraph "Layer 3: Internal Modules"
        API[internal/api]
        AWS[internal/aws]
        MONGO[internal/mongodb]
        MATRIX[internal/matrix]
        IDENTITY[internal/identity]
    end
    
    subgraph "Layer 4: Business Logic"
        AGENT[internal/agent]
        FORENSICS[internal/forensics]
        GOVERNANCE[internal/governance]
        REMEDIATION[internal/remediation]
    end
    
    subgraph "Layer 5: Infrastructure"
        CONFIG[internal/config]
        PERSISTENCE[internal/persistence]
        NETWORK[internal/network]
    end
    
    MAIN --> CMD
    CMD --> SCAN & ISIS & PULSE & AUTH & LEDGER & TUI
    ISIS --> API & AWS & MONGO & MATRIX
    SCAN --> AWS & FORENSICS
    AUTH --> IDENTITY
    LEDGER --> MONGO & GOVERNANCE
```

### Internal Modules (54 packages)

| Category | Modules | Description |
|----------|---------|-------------|
| **Cloud** | aws, azure, gcp | Cloud provider integrations |
| **Security** | auth, identity, security, kms | IAM & cryptography |
| **Data** | mongodb, persistence, schema | Database layer |
| **Simulation** | isis, demo_world, sandbox | Mirror world |
| **Intelligence** | agent, aiml, neural | AI/ML capabilities |
| **Operations** | forensics, remediation, execution | Security ops |
| **Governance** | governance, audit, arbitration | Compliance |
| **Interface** | tui, ui, matrix | User experience |
| **Infrastructure** | config, network, k8s | Platform |

---

## 🔀 Complete Data Flow - ISIS Journey

### Entry to Response

```
┌────────────────────────────────────────────────────────────────────┐
│                    GUARDIAN CLI USER                               │
│                    $ guardian-cli isis stats                       │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 1: Command Parser                                            │
│ ┌────────────┐                                                     │
│ │ main.go    │ → parseCommand() → handleIsisCommand(args)         │
│ └────────────┘                                                     │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 2: ISIS Command Router                                       │
│ ┌────────────────┐  ┌────────────────┐  ┌────────────────┐        │
│ │ isis_cmd.go    │→ │ switch(args[0])│→ │ cmdIsisStats() │        │
│ └────────────────┘  └────────────────┘  └────────────────┘        │
│                                                                    │
│ Subcommands: stats | findings | resources | health | api | db     │
│              dashboard | scenario | mirror | remediate | matrix   │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 3: API Client                                                │
│ ┌────────────────────────────────────────────────────────────┐    │
│ │ internal/api/isis.go                                       │    │
│ │                                                            │    │
│ │ func GetStats() (ISISStats, error) {                       │    │
│ │     resp := http.Get(baseURL + "/isis/stats")              │    │
│ │     return parseResponse(resp)                             │    │
│ │ }                                                          │    │
│ └────────────────────────────────────────────────────────────┘    │
└────────────────────────────┬───────────────────────────────────────┘
                             │ HTTP GET /isis/stats
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 4: FastAPI Backend (Python)                                  │
│ ┌────────────────────────────────────────────────────────────┐    │
│ │ src/api/routes/isis.py                                     │    │
│ │                                                            │    │
│ │ @router.get("/isis/stats")                                 │    │
│ │ async def get_isis_stats():                                │    │
│ │     return ISISStatsService.get_metrics()                  │    │
│ └────────────────────────────────────────────────────────────┘    │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 5: ISIS Core Services                                        │
│ ┌──────────────┐  ┌──────────────┐  ┌──────────────┐              │
│ │ IsisClient   │  │ Handlers     │  │ Session Mgr  │              │
│ │ (Mock Boto3) │  │ S3/KMS/EC2   │  │              │              │
│ └──────┬───────┘  └──────┬───────┘  └──────────────┘              │
│        │                 │                                         │
│        └─────────────────┘                                         │
│                 │                                                  │
└─────────────────┼──────────────────────────────────────────────────┘
                  │
                  ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 6: MongoDB isis_world                                        │
│ ┌───────────────────────────────────────────────────────────┐     │
│ │ Collections:                                               │     │
│ │   • account_DEMO_state_categorized (resources)            │     │
│ │   • soc_alerts (security alerts)                          │     │
│ │   • soc_cases (investigations)                            │     │
│ │   • findings (scan results)                               │     │
│ └───────────────────────────────────────────────────────────┘     │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ RESPONSE JOURNEY (Reverse Flow)                                    │
│                                                                    │
│ MongoDB → ISIS Service → FastAPI → HTTP Response → CLI Parser →   │
│ → TUI Renderer → Terminal Output                                   │
└────────────────────────────────────────────────────────────────────┘
```

---

## 📂 CLI File Map

### cmd/guardian-cli/ (89 files)

| File | Purpose | Calls |
|------|---------|-------|
| `main.go` | Entry point | All commands |
| `isis_cmd.go` | Router | 12 subcommands |
| `isis_cmd_stats.go` | Stats display | api.GetStats |
| `isis_cmd_findings.go` | Findings list | api.GetFindings |
| `isis_cmd_resources.go` | AWS resources | mongodb.IsisDB |
| `isis_cmd_remediate.go` | Fix issues | api.Remediate |
| `isis_cmd_matrix.go` | Event stream | SSE connection |
| `isis_api_cmd.go` | API ops | http client |
| `isis_db_cmd.go` | DB access | mongodb direct |
| `scan_cmd.go` | Security scan | aws scanners |
| `pulse_cmd.go` | Health check | all services |
| `auth_cmd.go` | Authentication | identity |

### internal/isis/ (61 files)

| Subdirectory | Files | Purpose |
|--------------|-------|---------|
| `aevm/` | 8 | LocalStack manager |
| `dashboard/` | 5 | TUI components |
| `scanner/` | 12 | AWS scanners |
| `data/` | 4 | Data models |
| `mock/` | 6 | Mock data |

---

## 🔄 Request/Response Cycle

```
┌─────────┐     ┌──────────┐     ┌─────────┐     ┌─────────┐
│   CLI   │────▶│   API    │────▶│  ISIS   │────▶│  Mongo  │
│  (Go)   │◀────│ (Python) │◀────│  Core   │◀────│   DB    │
└─────────┘     └──────────┘     └─────────┘     └─────────┘
    │                                                  │
    │             ┌─────────────────────────────┐      │
    └────────────▶│      Config Layer           │◀─────┘
                  │  internal/config/config.go  │
                  │  - API BaseURL              │
                  │  - MongoDB URI              │
                  │  - Auth tokens              │
                  └─────────────────────────────┘
```

---

## 📱 Telegram Bot - Command & Control Interface

### Architecture

```mermaid
graph TB
    subgraph "Telegram Interface"
        USER[👤 User]
        TG[Telegram App]
    end
    
    subgraph "Guardian Bot"
        BOT[bot.py<br>aiogram Dispatcher]
        HANDLERS[Command Handlers]
        SOC[SOC Handlers]
        ROUTER[Containment Router]
    end
    
    subgraph "SOC Services (Trinity of Deities)"
        ISIS_SVC[ISISSOCService<br>LocalStack Simulation]
        OSIRIS_SVC[OSIRISSOCService<br>Real AWS Production]
        MOCK_SVC[MockSOCService<br>Development Data]
    end
    
    subgraph "Backend"
        API[FastAPI Gateway]
        MONGO[MongoDB]
        PDF[PDF Generator]
    end
    
    USER --> TG
    TG --> BOT
    BOT --> HANDLERS & SOC & ROUTER
    
    SOC --> ISIS_SVC & OSIRIS_SVC & MOCK_SVC
    ISIS_SVC --> MONGO
    OSIRIS_SVC --> API
    MOCK_SVC --> MONGO
    
    HANDLERS --> API
    SOC --> PDF
```

### Source Files (22 total)

| File | LOC | Purpose |
|------|-----|---------|
| **bot.py** | 1850 | Main bot dispatcher, 46 handlers |
| **soc_handlers.py** | 616 | SOC commands with source routing |
| **isis_soc_service.py** | 255 | ISIS World SOC data |
| **osiris_soc_service.py** | 180 | Real AWS SOC data |
| **mock_soc_service.py** | 150 | Development mock data |
| **containment_router.py** | 170 | SOC response actions |
| **containment_actions.py** | 310 | Isolation/quarantine logic |
| **alerts.py** | 250 | Alert notifications |
| **dashboard.py** | 230 | Stats dashboard |
| **remediation.py** | 260 | Auto-fix capabilities |
| **scheduler.py** | 225 | Scheduled tasks |
| **file_handler.py** | 300 | Report file handling |
| **formatter.py** | 110 | Message formatting |
| **templates.py** | 80 | Message templates |
| **emoji_manager.py** | 100 | Status emojis |
| **rate_limiter.py** | 275 | API rate limiting |
| **bot_components.py** | 175 | Shared components |

### Available Commands

| Command | Description | Source |
|---------|-------------|--------|
| `/start` | Initialize bot | - |
| `/scan isis` | Scan ISIS (LocalStack) | ISIS |
| `/scan osiris-ra` | Scan real AWS | OSIRIS |
| `/scan osiris-ra full` | Full AWS scan | OSIRIS |
| `/status <job_id>` | Check scan status | API |
| `/report <job_id> pdf` | Generate PDF report | API |
| `/summary` | Findings summary | API |
| `/analyze <finding_id>` | AI analysis | Vertex AI |
| `/soc_report` | SOC report (ISIS) | ISIS |
| `/soc_report osiris` | SOC report (AWS) | OSIRIS |
| `/soc_report mock` | SOC report (dev) | MOCK |
| `/soc_status` | Quick SOC status | ISIS |
| `/soc_status osiris` | SOC status (AWS) | OSIRIS |

### SOC Service Routing (Trinity of Deities)

```python
class SOCHandlers:
    """Source-based SOC service routing."""
    
    def _get_service(self, source: str):
        match source:
            case "isis":
                return ISISSOCService()    # LocalStack simulation
            case "osiris":
                return OSIRISSOCService()  # Real AWS production
            case "mock":
                return MockSOCService()     # Development data
            case _:
                return ISISSOCService()    # Default
```

### Data Flow - /soc_report Command

```
┌────────────────────────────────────────────────────────────────────┐
│                    TELEGRAM USER                                   │
│                    /soc_report isis pdf                            │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 1: Aiogram Dispatcher                                        │
│ ┌────────────┐                                                     │
│ │ bot.py     │ → dp.message() → soc_handlers.handle_soc_report()  │
│ └────────────┘                                                     │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 2: SOC Handlers                                              │
│ ┌──────────────────┐  ┌─────────────────┐  ┌───────────────────┐  │
│ │ soc_handlers.py  │→ │ parse args      │→ │ _get_service()    │  │
│ │                  │  │ (isis, pdf)     │  │ → ISISSOCService  │  │
│ └──────────────────┘  └─────────────────┘  └───────────────────┘  │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 3: ISIS SOC Service                                          │
│ ┌────────────────────────────────────────────────────────────┐    │
│ │ isis_soc_service.py                                        │    │
│ │                                                            │    │
│ │ async def get_report(hours=24) -> SOCReport:               │    │
│ │     alerts = await self._get_alerts(cutoff)                │    │
│ │     cases = await self._get_cases()                        │    │
│ │     return SOCReport(metrics, alerts, cases)               │    │
│ └────────────────────────────────────────────────────────────┘    │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 4: MongoDB isis_world                                        │
│ ┌───────────────────────────────────────────────────────────┐     │
│ │ self._db.soc_alerts.find({"timestamp": {"$gte": since}})  │     │
│ │ self._db.soc_cases.find().sort("created_at", -1)          │     │
│ └───────────────────────────────────────────────────────────┘     │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 5: PDF Generation                                            │
│ ┌───────────────────────────────────────────────────────────┐     │
│ │ SovereignSOCPDF (fpdf2)                                   │     │
│ │   • HORUS watermark (80% opacity)                         │     │
│ │   • Dark navy header bar                                  │     │
│ │   • Sovereign Memorandum styling                          │     │
│ └───────────────────────────────────────────────────────────┘     │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ RESPONSE: Send PDF to Telegram Chat                                │
│                                                                    │
│ await message.answer_document(BufferedInputFile(pdf_bytes, ...))  │
└────────────────────────────────────────────────────────────────────┘
```

### Callback Handlers

| Callback | Action |
|----------|--------|
| `approve_*` | Approve remediation |
| `reject_*` | Reject remediation |
| `fix_*` | Execute fix action |
| `snooze_*` | Snooze alert |
| `contain_*` | Containment action |
| `isolate_*` | Isolate resource |
| `quarantine_*` | Quarantine finding |

### PDF Generation Features

- **Sovereign Memorandum** styling
- **HORUS watermark** at 80% opacity
- **Dark navy header** with Guardian branding
- **Cybersecurity color scheme**
- **MITRE ATT&CK** technique mapping
- **Severity-colored** alert sections

---

## 📊 Reports & Compliance Layer

### Architecture

```mermaid
graph TB
    subgraph "Report Interfaces"
        API_R[API Routes /reports]
        CLI_R[CLI /compliance]
        TG_R[Telegram /report]
        MCP_R[MCP generate_report]
    end
    
    subgraph "Report Services"
        RS[ReportingService]
        RG[ReportGenerator]
        CS[ComplianceService]
    end
    
    subgraph "Compliance Engine"
        CRG[ComplianceReportGenerator]
        CC[ComplianceCalculator]
        FW[Framework Controls]
    end
    
    subgraph "Output Formats"
        PDF[PDF Generator<br>fpdf2]
        EXCEL[Excel Generator<br>openpyxl]
        CSV[CSV Export]
        MD[Markdown]
        HTML[HTML Report]
    end
    
    API_R --> RS
    CLI_R --> CS
    TG_R --> RG
    MCP_R --> RS
    
    RS --> CRG & PDF & EXCEL
    CS --> CC
    CRG --> FW
    
    CC --> FW
```

### Report Types

| Report | Endpoint | Formats |
|--------|----------|---------|
| Compliance Summary | `/reports/compliance-summary` | JSON, PDF, Excel |
| Scan Report | `/reports/scan/{job_id}` | JSON, PDF, Excel |
| Download Report | `/reports/download/{type}` | PDF, Excel, CSV |
| SOC Report | `/soc_report` (Telegram) | PDF, MD, HTML |
| Findings Report | `/report <job_id>` (Telegram) | PDF, MD |

### Source Files (14 Report + 36 Compliance)

#### Report Files

| File | LOC | Purpose |
|------|-----|---------|
| **reports.py** | 206 | API routes |
| **reports_aggregation.py** | 150 | MongoDB aggregations |
| **report_generator.py** | 180 | Neural report gen |
| **reporting_service.py** | 220 | PDF/Excel service |
| **report_scheduler.py** | 180 | Scheduled reports |
| **report_templates.py** | 100 | Template definitions |
| **generate_report.py** | 80 | MCP tool |

#### Compliance Files

| File | LOC | Purpose |
|------|-----|---------|
| **compliance_report.py** | 507 | Multi-framework generator |
| **compliance_service.py** | 225 | API service layer |
| **compliance_calculator.py** | 200 | Score calculations |
| **compliance_engine.py** | 180 | Analytics engine |
| **compliance_formats.py** | 120 | Export formats |
| **compliance.py** (routes) | 180 | API endpoints |

### Supported Compliance Frameworks (12)

| Framework | ID | Description |
|-----------|-----|-------------|
| **CIS AWS** | `cis-aws` | CIS AWS Foundations Benchmark v2.0 |
| **CIS Azure** | `cis-azure` | CIS Azure Foundations |
| **CIS GCP** | `cis-gcp` | CIS GCP Foundations |
| **CIS K8s** | `cis-k8s` | CIS Kubernetes Benchmark |
| **SOC 2** | `soc2` | SOC 2 Type II (2017) |
| **PCI DSS** | `pci-dss` | Payment Card Industry v4.0 |
| **HIPAA** | `hipaa` | Healthcare data protection |
| **ISO 27001** | `iso-27001` | Information security management |
| **NIST CSF** | `nist-csf` | Cybersecurity Framework |
| **NIST 800-53** | `nist-800-53` | Security controls |
| **GDPR** | `gdpr` | EU data protection |
| **LGPD** | `lgpd` | Brazil data protection |

### Compliance Control Flow

```
┌────────────────────────────────────────────────────────────────────┐
│                    USER REQUEST                                    │
│                    GET /reports/compliance-summary                 │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 1: API Route                                                 │
│ ┌────────────────────────────────────────────────────────────┐    │
│ │ reports.py → get_compliance_summary_report()               │    │
│ │   • Verify token                                           │    │
│ │   • Check Scope.REPORTS_GENERATE                           │    │
│ └────────────────────────────────────────────────────────────┘    │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 2: Compliance Service                                        │
│ ┌────────────────────────────────────────────────────────────┐    │
│ │ ComplianceService.get_summary(account_id, framework)       │    │
│ │   • Build aggregation pipeline                             │    │
│ │   • Query findings collection                              │    │
│ │   • Calculate service scores                               │    │
│ └────────────────────────────────────────────────────────────┘    │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 3: Compliance Calculator                                     │
│ ┌────────────────────────────────────────────────────────────┐    │
│ │ ComplianceCalculator.calculate(resource_data)              │    │
│ │   • Evaluate controls                                      │    │
│ │   • Score by severity (CRITICAL: 0, HIGH: 1, MED: 2)      │    │
│ │   • Generate overall_score                                 │    │
│ └────────────────────────────────────────────────────────────┘    │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 4: Report Generator                                          │
│ ┌────────────────────────────────────────────────────────────┐    │
│ │ ComplianceReportGenerator.generate_report(framework)       │    │
│ │   • Load framework controls                                │    │
│ │   • Evaluate each control                                  │    │
│ │   • Generate recommendations                               │    │
│ │   • Export to format (PDF/Excel/JSON)                      │    │
│ └────────────────────────────────────────────────────────────┘    │
└────────────────────────────┬───────────────────────────────────────┘
                             │
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│ LAYER 5: Output Generation                                         │
│ ┌─────────────┐  ┌─────────────┐  ┌─────────────┐                 │
│ │ fpdf2       │  │ openpyxl    │  │ CSV/JSON    │                 │
│ │ PDF Gen     │  │ Excel Gen   │  │ Export      │                 │
│ └─────────────┘  └─────────────┘  └─────────────┘                 │
└────────────────────────────────────────────────────────────────────┘
```

### Control Status Types

| Status | Description | Score Impact |
|--------|-------------|--------------|
| `PASSED` | Control verified | +1 |
| `FAILED` | Control violation | 0 |
| `NOT_APPLICABLE` | N/A for scope | Ignored |
| `MANUAL_REVIEW` | Needs human | Flagged |
| `ERROR` | Evaluation error | Logged |

### Compliance Score Calculation

```python
# Scoring Algorithm
compliance_score = (passed_controls / total_controls) * 100

# Status Thresholds
if score >= 80:
    status = "COMPLIANT"
elif score >= 60:
    status = "PARTIAL"
else:
    status = "NON_COMPLIANT"
```

### MongoDB Aggregation Pipeline

```python
pipeline = [
    {"$match": {"account_id": account_id}},
    {"$group": {
        "_id": "$service",
        "avg_score": {"$avg": "$compliance_score"},
        "total_findings": {"$sum": 1},
        "critical_count": {
            "$sum": {"$cond": [{"$eq": ["$severity", "CRITICAL"]}, 1, 0]}
        }
    }},
    {"$sort": {"avg_score": -1}}
]
```

---

*ISIS World Mirror - Production Grade Simulation* ⭐⭐⭐⭐⭐
