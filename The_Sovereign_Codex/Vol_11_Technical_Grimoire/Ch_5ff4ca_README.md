---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_5ff4ca_README"
original_path: "Project_Documentations/04_Architecture/05_Orchestration/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/05_Orchestration/README.md`*

---

# Orchestration Layer

> **Architecture Domain**: 05 - Orchestration
> **Purpose**: Coordenação e execução de workflows de segurança

---

## Overview

A camada de orquestração do Guardian Agent é responsável por coordenar a execução de múltiplos processos: scans de recursos AWS, análise de compliance, aplicação de decretos e integração com sistemas externos.

```
┌─────────────────────────────────────────────────────────────────┐
│                    ORCHESTRATION LAYER                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   ┌──────────────────┐                                          │
│   │   Orchestrator   │  ← Core: Scanner + Decree Execution      │
│   └────────┬─────────┘                                          │
│            │                                                     │
│   ┌────────┴─────────┬─────────────────┬──────────────────┐    │
│   ▼                  ▼                 ▼                  ▼    │
│ ScannerRegistry  DecreeManager  AchievementEngine  TierManager│
│   (382+ AWS)     (8926 decrees)   (Gamification)   (Billing)  │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## Core Components

### 1. Orchestrator (Main)

**File**: `src/guardian_agent/orchestrator.py` (368 lines)

Orquestrador principal que coordena o ciclo completo de segurança.

| Method | Description |
|--------|-------------|
| `run_scan()` | Executa scan de serviços AWS |
| `run_decrees()` | Aplica decretos de enforcement |
| `scan_and_enforce()` | Pipeline completo: Scan → Persist → Enforce → Achieve |

**Pipeline de Execução**:

```mermaid
sequenceDiagram
    participant CLI as CLI/API
    participant O as Orchestrator
    participant SR as ScannerRegistry
    participant DM as DecreeManager
    participant DB as MongoDB

    CLI->>O: scan_and_enforce()
    O->>SR: get_registered_scanners()
    SR-->>O: [EC2Scanner, S3Scanner, ...]

    loop For each scanner
        O->>SR: execute_scanner()
        SR-->>O: scan_results
    end

    O->>DB: persist_state()
    O->>DM: evaluate_decrees()
    DM-->>O: enforcement_reports
    O->>O: track_achievements()
    O-->>CLI: combined_results
```

---

### 2. API Scan Orchestrator

**File**: `src/api/services/scan_orchestrator.py` (379 lines)

Wrapper para execução via API REST com suporte a Celery.

| Method | Sync/Async | Description |
|--------|------------|-------------|
| `start_scan_async()` | Async (Celery) | Inicia scan em background |
| `execute_scan()` | Sync | Execução síncrona (legacy) |
| `cancel_scan_job()` | - | Cancela job em execução |
| `get_scan_summary()` | - | Retorna resumo do scan |

**Integração Celery**:

```python
# Execução assíncrona (recomendado)
from api.tasks.scan_tasks import run_scan_task

job_id = orchestrator.start_scan_async(
    services=["ec2", "s3", "iam"],
    regions=["us-east-1", "us-west-2"],
    account_id="123456789012"
)
```

---

### 3. ML Orchestrator (Future)

**File**: `src/guardian_agent/ai_agent/orchestrator/ml_orchestrator.py`

**Status**: Placeholder - Planejado para integração com modelos ML para:

- Anomaly detection
- Predictive compliance
- Attack chain prediction

---

## Orchestration Patterns

### Pattern 1: Trust but Verify

Decretos podem operar em dois modos:

| Mode | `auto_enforce` | Behavior |
|------|----------------|----------|
| Dry-Run | `False` | Logs what WOULD happen |
| Enforce | `True` | Executes real actions |

```python
# Safe: apenas simula
results = orchestrator.run_decrees(account_id, auto_enforce=False)

# Danger: executa de verdade
results = orchestrator.run_decrees(account_id, auto_enforce=True)
```

### Pattern 2: Parallel Execution

Scans são executados em paralelo usando `OptimizedExecutor`:

```python
from guardian_agent.utils.parallel_executor import OptimizedExecutor

executor = OptimizedExecutor(max_workers=10)
results = executor.map(task_func, services)
```

### Pattern 3: Dependency Injection

`Orchestrator` recebe `IPersistenceLayer` via DI:

```python
orchestrator = Orchestrator(
    db_provider=mongodb_provider,  # ou MockProvider para testes
    region="us-east-1"
)
```

---

## Integration Points

| Component | Integration Type | Purpose |
|-----------|-----------------|---------|
| **ScannerRegistry** | Direct | Dynamic scanner discovery |
| **DecreeManager** | Direct | Policy enforcement |
| **MongoDB** | Persistence | State storage |
| **Celery** | Task Queue | Async execution |
| **Redis** | Cache | Rate limiting |
| **MCP Server** | Protocol | LLM integration |

---

## Execution Flows

### Flow 1: CLI Scan

```
guardian-cli scan --services ec2,s3
    └─→ Orchestrator.run_scan()
        └─→ ScannerRegistry.execute_scanner()
            └─→ MongoDB.persist_state()
```

### Flow 2: API Scan

```
POST /api/scans
    └─→ APIScanOrchestrator.start_scan_async()
        └─→ Celery.send_task("run_scan_task")
            └─→ [Background Worker]
                └─→ Orchestrator.run_scan()
```

### Flow 3: Decree Enforcement

```
guardian-cli admin decree --enforce
    └─→ Orchestrator.run_decrees()
        └─→ DecreeManager.evaluate()
            └─→ DecreeManager.enforce()
                └─→ AWS API (boto3)
```

---

## Configuration

**Environment Variables**:

| Variable | Default | Description |
|----------|---------|-------------|
| `AWS_REGION` | us-east-1 | Default scan region |
| `AWS_PROFILE` | - | AWS CLI profile |
| `SCAN_TIMEOUT` | 300s | Timeout por scanner |
| `PARALLEL_WORKERS` | 10 | Workers paralelos |
| `CELERY_BROKER_URL` | redis://localhost | Celery broker |

---

## 🔮 Future Vision: Temporal-Inspired Architecture

> Baseado na análise estrutural do [Temporal.io](https://temporal.io) (190 repositórios, 17k+ stars)

### Evolução Arquitetural

A orquestração do Guardian Agent evoluirá de um sistema centralizado para uma **arquitetura modular inspirada no Temporal.io**, focada em SDKs, contratos de API, e execução durável.

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    FUTURE: TEMPORAL-INSPIRED ARCHITECTURE               │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   ┌─────────────┐     ┌─────────────┐     ┌─────────────┐              │
│   │ guardian-api│────▶│ guardian-   │────▶│ guardian-   │              │
│   │ (Protobuf)  │     │ sdk-python  │     │ samples     │              │
│   └─────────────┘     └─────────────┘     └─────────────┘              │
│         │                                                                │
│         ▼                                                                │
│   ┌─────────────┐     ┌─────────────┐     ┌─────────────┐              │
│   │ guardian    │     │ guardian-   │     │ guardian-   │              │
│   │ (core mono) │────▶│ helm-charts │────▶│ learning    │              │
│   └─────────────┘     └─────────────┘     └─────────────┘              │
│                                                                          │
└─────────────────────────────────────────────────────────────────────────┘
```

---

### Roadmap de Evolução

#### Fase 1: Quick Wins (Sem novo repositório)

| Ação | Esforço | Impacto |
|------|---------|---------|
| Criar `examples/` rico com samples Python/CLI/Terraform | 2 dias | 📈 Alto |
| Documentar API OpenAPI 3.0 completa | 1-2 dias | 📈 Alto |
| Melhorar demo interativo (ISIS Mirror World) | 1 dia | 📈 Alto |

#### Fase 2: Separação Estratégica (Multi-repo)

| Repositório | Descrição | Prioridade |
|-------------|-----------|------------|
| `guardian-api` | Protobuf + OpenAPI definitions | **P1** |
| `guardian-sdk-python` | SDK público para desenvolvedores | **P1** |
| `guardian-helm-charts` | Charts Helm públicos | P2 |
| `guardian-samples` | Exemplos por linguagem | P2 |
| `guardian-docs` | Site Docusaurus | P3 |

#### Fase 3: Ecosystem Growth

| Componente | Descrição | Benefício |
|------------|-----------|-----------|
| `guardian-terraform-provider` | Provider Terraform oficial | IaC native |
| `guardian-github-action` | CI/CD integration | DevSecOps |
| `guardian-vscode-extension` | Editor integration | DX |
| `guardian-learning` | Cursos e certificações | Comunidade |

---

### SDK Architecture (guardian-sdk-python)

```python
# Visão do SDK público para desenvolvedores
from guardian import GuardianClient

async with GuardianClient(api_key="...") as client:
    # Scan
    scan = await client.scan.start(
        account_id="123456789012",
        services=["s3", "ec2", "iam"]
    )

    # Decrees
    decrees = await client.decrees.search(
        service="s3",
        action="AUTO_REMEDIATE"
    )

    # Evaluate & Apply
    result = await client.decrees.apply(
        decree_id="DEC-001",
        resource_id="my-bucket",
        dry_run=True
    )
```

**Estrutura proposta:**

```
guardian-sdk-python/
├── src/guardian/
│   ├── client.py           # GuardianClient
│   ├── models/             # Pydantic models
│   ├── services/           # Scan, Decrees, etc.
│   └── utils/              # HTTP, Auth
├── tests/
├── examples/
└── docs/
```

---

### API Contract (guardian-api)

**Protobuf-first** para garantir compatibilidade entre linguagens:

```protobuf
// proto/guardian/v1/decrees.proto
service DecreeService {
  rpc SearchDecrees(SearchDecreesRequest) returns (SearchDecreesResponse);
  rpc EvaluateResource(EvaluateResourceRequest) returns (EvaluationResult);
  rpc ApplyDecree(ApplyDecreeRequest) returns (ApplyDecreeResponse);
}
```

**OpenAPI** para REST API:

```yaml
# openapi/guardian-api.yaml
openapi: 3.0.3
info:
  title: Guardian Agent API
  version: 1.0.0
paths:
  /scan:
    post:
      operationId: startScan
  /decrees:
    get:
      operationId: listDecrees
  /decrees/{id}/apply:
    post:
      operationId: applyDecree
```

---

### Durable Execution (Temporal.io Pattern)

**Conceito**: Workflows que sobrevivem a falhas, retries automáticos, e timeouts configuráveis.

**Aplicação em Guardian:**

```
┌────────────────────────────────────────────────────────────────┐
│               DURABLE WORKFLOW EXECUTION                        │
├────────────────────────────────────────────────────────────────┤
│                                                                  │
│  workflow: SecurityAuditWorkflow                                │
│  ├── activity: ScanAWSResources()          ⏱️ 5min timeout     │
│  ├── activity: EvaluateDecrees()           ⏱️ 2min timeout     │
│  ├── activity: SendApprovalRequest()       ⏱️ 24h timeout      │
│  │   └── signal: ApprovalReceived ─────────────────────┐       │
│  ├── activity: ExecuteRemediation()        ⏱️ 10min timeout   ◀┘
│  └── activity: GenerateAuditReport()       ⏱️ 1min timeout     │
│                                                                  │
│  Features:                                                       │
│  ✓ Automatic retries on transient failures                     │
│  ✓ State persisted across restarts                             │
│  ✓ Human-in-the-loop approvals                                 │
│  ✓ Full audit trail                                            │
│                                                                  │
└────────────────────────────────────────────────────────────────┘
```

---

### Benefícios Projetados

| Benefício | Impacto Estimado |
|-----------|-----------------|
| SDKs públicos | 📈 Adoção **+300%** |
| API documentada | 📈 Integrações **+200%** |
| Samples & demos | 📈 Onboarding **-50%** tempo |
| Learning content | 📈 Comunidade **+500%** |
| Helm charts públicos | 📈 Enterprise adoption |
| GitHub Actions | 📈 CI/CD integrations |

---

### Mapeamento Temporal.io → Guardian

| Temporal | Guardian Atual | Guardian Futuro |
|----------|----------------|-----------------|
| `temporal` (core) | `src/guardian_agent/` | ✅ Mantém |
| `sdk-*` | N/A | `guardian-sdk-python` |
| `api` (protobuf) | `proto/` interno | `guardian-api` |
| `helm-charts` | `infrastructure/helm/` | `guardian-helm-charts` |
| `samples-*` | Básico | `guardian-samples` |
| `documentation` | Interno | `guardian-docs` (Docusaurus) |
| `edu-*` | N/A | `guardian-learning` |

---

## Related Documentation

- `Scanner Registry`
- [Decree System](../../05_Design/DECREE_SYSTEM.md)
- `MCP Roadmap`

---

*Part of Guardian Agent Enterprise - Architecture Layer 05*
