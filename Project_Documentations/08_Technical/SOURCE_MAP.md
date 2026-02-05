# 📖 Technical Grimoire - Source Map

> Mapping between Technical documentation and source code

## Core Engine

| Component | Source Path | Description |
|-----------|-------------|-------------|
| **Guardian Core** | `src/guardian_agent/core/` | Central engine |
| **API Layer** | `src/guardian_agent/api/` | REST/GraphQL |
| **Defense System** | `src/guardian_agent/defense/` | GDS |
| **Scanners** | `src/guardian_agent/scanners/` | Multi-cloud |

## Security Patterns

| Pattern | Source Reference |
|---------|------------------|
| Authentication | `src/guardian_agent/auth/` |
| Authorization | `src/guardian_agent/auth/authorization.py` |
| Token Management | `src/guardian_agent/auth/tokens.py` |
| Secrets Handling | `src/guardian_agent/config/secrets.py` |

## Data Flow

| Flow | Source Path |
|------|-------------|
| MongoDB Client | `src/guardian_agent/clients/mongodb.py` |
| Redis Streams | `src/guardian_agent/streams/` |
| Data Models | `src/guardian_agent/models/` |
| Schemas | `src/guardian_agent/schemas/` |

## Remediation Engine

| Component | Source Path |
|-----------|-------------|
| Architect | `src/guardian_agent/architect/` |
| Templates | `src/guardian_agent/architect/templates/` |
| Terraform | `src/guardian_agent/architect/terraform/` |
| CloudFormation | `src/guardian_agent/architect/cloudformation/` |

## Integration Clients

| Client | Source Path |
|--------|-------------|
| AWS SDK | `src/guardian_agent/clients/aws/` |
| GCP SDK | `src/guardian_agent/clients/gcp/` |
| Azure SDK | `src/guardian_agent/clients/azure/` |
| Jira | `src/guardian_agent/clients/jira.py` |
| Slack | `src/guardian_agent/clients/slack.py` |

## Related Documentation

- Sovereign Codex: `The_Sovereign_Codex/Vol_11_Technical_Grimoire/`

---

*Source Truth Mapping for Technical Grimoire domain*
