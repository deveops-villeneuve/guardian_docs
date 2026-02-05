---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_f40b72_DECREE_SYSTEM"
original_path: "Project_Documentations/05_Design/DECREE_SYSTEM.md"
migration_date: "2026-01-31"
---

# Decree System

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/DECREE_SYSTEM.md`*

---

# Sistema de Decretos - Guardian Agent

> Política de Soberania Digital através de Decretos Automatizados

## 1. Visão Geral

O **Sistema de Decretos** permite que administradores definam e apliquem políticas de segurança e compliance automaticamente em toda a infraestrutura AWS. Decretos são regras declarativas que especificam condições e ações a serem executadas.

```
┌─────────────────────────────────────────────────────────────────┐
│                    DECRETO ENFORCEMENT FLOW                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   ┌──────────┐     ┌───────────┐     ┌─────────────┐            │
│   │  Admin   │────▶│  Decree   │────▶│   Policy    │            │
│   │   CLI    │     │  Manager  │     │   Engine    │            │
│   └──────────┘     └───────────┘     └─────────────┘            │
│                          │                  │                    │
│                          ▼                  ▼                    │
│                    ┌───────────┐     ┌─────────────┐            │
│                    │  MongoDB  │     │   Scanner   │            │
│                    │ (Storage) │◀────│ (Evaluate)  │            │
│                    └───────────┘     └─────────────┘            │
│                                             │                    │
│                                             ▼                    │
│                                      ┌─────────────┐            │
│                                      │   Actions   │            │
│                                      │ (Enforce)   │            │
│                                      └─────────────┘            │
└─────────────────────────────────────────────────────────────────┘
```

## 2. Schema do Decreto (MongoDB)

```json
{
  "_id": "ObjectId",
  "id": "DEC-001",
  "name": "S3 Encryption Requirement",
  "description": "Enforce encryption on all S3 buckets",
  "status": "ENFORCING",           // ENFORCING | MONITORING | ARCHIVED
  "action": "ENCRYPT",             // RESTRICT | QUARANTINE | ENCRYPT | TAG | ALERT
  "tier": "PLATINUM",              // PLATINUM | PREMIUM | STANDARD
  "priority": 1,
  "conditions": {
    "resource_type": "s3:bucket",
    "filters": [
      { "field": "encryption.enabled", "operator": "eq", "value": false }
    ]
  },
  "enforcement": {
    "auto_remediate": true,
    "notify": ["security@company.com"],
    "grace_period_hours": 24
  },
  "metrics": {
    "affected_count": 12,
    "success_rate": 100,
    "last_run": "2026-01-03T03:00:00Z"
  },
  "created_by": "admin@guardian",
  "created_at": "2026-01-01T00:00:00Z",
  "is_demo": false
}
```

## 3. Tipos de Ações

| Ação | Descrição | Exemplo |
|------|-----------|---------|
| `RESTRICT` | Bloqueia acesso público | Remove public access do S3 |
| `QUARANTINE` | Isola recurso | Move VM para SG isolada |
| `ENCRYPT` | Aplica criptografia | Habilita SSE no bucket |
| `TAG` | Adiciona tags | `compliance=required` |
| `ALERT` | Notifica apenas | Email/Slack/SNS |

## 4. CLI Commands

```bash
# Listar decretos ativos
guardian admin decree --list

# Aplicar novo decreto
guardian admin decree --policy /path/to/decree.json

# Verificar status
guardian admin decree --status DEC-001

# Arquivar decreto
guardian admin decree --archive DEC-001
```

## 5. API Endpoints

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| `GET` | `/api/decrees` | Lista todos decretos |
| `GET` | `/api/decrees/{id}` | Detalhes do decreto |
| `POST` | `/api/decrees` | Cria novo decreto |
| `PUT` | `/api/decrees/{id}` | Atualiza decreto |
| `DELETE` | `/api/decrees/{id}` | Remove decreto |
| `POST` | `/api/decrees/{id}/enforce` | Força execução |

## 6. gRPC Service

```protobuf
service MatrixService {
  // Aplica novo decreto de política
  rpc UpdatePolicy(PolicyUpdateRequest) returns (PolicyUpdateResponse);

  // Scan com enforcement de decretos
  rpc ScanWithDecrees(DecreeScanRequest) returns (ScanResponse);
}
```

## 7. Decretos Padrão (Demo)

| ID | Nome | Ação | Descrição |
|----|------|------|-----------|
| DEC-001 | S3 Encryption | ENCRYPT | Criptografia obrigatória |
| DEC-002 | VPC Isolation | RESTRICT | Isolamento de VPCs |
| DEC-003 | IAM MFA | ALERT | MFA obrigatório |
| DEC-004 | Cost Control | TAG | Limite de gastos |
| DEC-005 | Security Groups | QUARANTINE | SGs abertas |

## 8. Fluxo de Enforcement

```mermaid
sequenceDiagram
    participant A as Admin
    participant D as DecreeManager
    participant P as PolicyEngine
    participant S as Scanner
    participant R as Resource

    A->>D: Create Decree
    D->>D: Validate & Store
    D-->>A: Decree ID

    loop Every Scan
        S->>D: Get Active Decrees
        D-->>S: Decree List
        S->>R: Evaluate Resource
        R-->>S: Resource State
        S->>P: Check Compliance
        P-->>S: Violations
        S->>R: Apply Remediation
        S->>D: Update Metrics
    end
```

## 9. Integrações

- **MongoDB**: Armazenamento de decretos e métricas
- **gRPC Matrix**: Comunicação CLI ↔ Backend
- **TUI Dashboard (Panóptico)**: Interface de Governança Visual com Drill-down (Nível 1-3).
- **MCP Server**: Acesso Inteligente (AI) aos Decretos.
- **SNS/SES**: Notificações de enforcement

## 10. Arquivos Relacionados

| Componente | Caminho |
|------------|---------|
| TUI (Go) | `src/guardian_cli_go/internal/tui/dashboard/` |
| CLI (Go) | `src/guardian_cli_go/cmd/guardian-cli/decree_cmd.go` |
| MCP Server | `src/mcp/core_server.py` |
| Policy Engine | `src/guardian_cli_go/internal/governance/policy_engine.go` |
