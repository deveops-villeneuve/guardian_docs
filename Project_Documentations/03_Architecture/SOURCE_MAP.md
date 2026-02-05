# 🏛️ Architecture Source Map

> Mapping between architectural documentation and source code

## Core Architecture

| Component | Source Path | Description |
|-----------|-------------|-------------|
| **Guardian Core** | `src/guardian_agent/core/` | Central orchestration engine |
| **API Gateway** | `src/guardian_agent/api/` | REST/GraphQL endpoints |
| **Scanners Engine** | `src/guardian_agent/scanners/` | Multi-cloud security scanners |
| **Defense System** | `src/guardian_agent/defense/` | GDS threat detection |
| **AI Agent** | `src/guardian_agent/ai_agent/` | Neural core intelligence |

## Scanner Architecture

| Scanner Domain | Source Path | Cloud |
|----------------|-------------|-------|
| AWS RA | `src/guardian_agent/scanners/aws/` | Amazon Web Services |
| GCP Thoth | `src/guardian_agent/scanners/gcp/` | Google Cloud Platform |
| Azure Amon | `src/guardian_agent/scanners/azure/` | Microsoft Azure |
| Kubernetes | `src/guardian_agent/scanners/kubernetes/` | Container Orchestration |
| LocalStack | `src/guardian_agent/mocks/` | ISIS World Mirror |

## API Layer

| Endpoint | Source File |
|----------|-------------|
| `/api/v1/scan` | `src/guardian_agent/api/routes/scan.py` |
| `/api/v1/findings` | `src/guardian_agent/api/routes/findings.py` |
| `/api/v1/remediation` | `src/guardian_agent/api/routes/remediation.py` |
| `/api/v1/health` | `src/guardian_agent/api/routes/health.py` |
| `/api/v1/reports` | `src/guardian_agent/api/routes/reports.py` |

## Infrastructure Components

| Component | Source Path |
|-----------|-------------|
| Celery Workers | `src/guardian_agent/tasks/` |
| Redis Streams | `src/guardian_agent/streams/` |
| MongoDB Client | `src/guardian_agent/clients/mongodb.py` |
| Config Manager | `src/guardian_agent/config/` |
| Auth | `src/guardian_agent/auth/` |

## Go Modules

| Module | Source Path |
|--------|-------------|
| Guardian CLI | `src/guardian_cli_go/` |
| Antigravity Executor | `src/antigravity/` |
| Matrix Protocol | `src/guardian_cli_go/internal/matrix/` |
| TUI Interface | `src/guardian_cli_go/internal/tui/` |

## Remediation Engine

| Component | Source Path |
|-----------|-------------|
| Architect | `src/guardian_agent/architect/` |
| Terraform Templates | `src/guardian_agent/architect/terraform/` |
| CloudFormation | `src/guardian_agent/architect/cloudformation/` |
| Pulumi | `src/guardian_agent/architect/pulumi/` |

## Narrative Cross-Reference

| Architecture Concept | Implementation |
|---------------------|----------------|
| Cellular Intelligence | `src/guardian_agent/ai_agent/cells/` |
| Sovereign Shield | `src/guardian_agent/defense/` |
| Terra Firma | `src/guardian_agent/clients/` |
| Guardian Manual | `src/guardian_cli/` |

## Related Documentation

- Architecture Diagrams: [SCANNER_ARCHITECTURE.drawio](./SCANNER_ARCHITECTURE.drawio)
- Multi-Agent Framework: [MULTI_AGENT_FRAMEWORK.md](./MULTI_AGENT_FRAMEWORK.md)
- Sovereign Codex: `The_Sovereign_Codex/Vol_03_Sovereign_Shield/`
- Neural Core: `Project_Documentations/07_Neural_Core/`
- Infrastructure: `Project_Documentations/05_infrastructure/`

---

*Source Truth Mapping for Architecture & Shield domain*
