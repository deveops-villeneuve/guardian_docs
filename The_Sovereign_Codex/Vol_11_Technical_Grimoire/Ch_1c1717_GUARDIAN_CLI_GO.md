---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_1c1717_GUARDIAN_CLI_GO"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/cli/GUARDIAN_CLI_GO.md"
migration_date: "2026-01-31"
---

# Guardian Cli Go

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/cli/GUARDIAN_CLI_GO.md`*

---

# 🦾 Guardian CLI Go - Arquitetura

> Interface de Linha de Comando de Alta Performance

## Visão Geral

O Guardian CLI Go é a interface primária para operações de segurança AWS, construída em Go para máxima performance e portabilidade.

```
src/guardian_cli_go/
├── cmd/
│   ├── guardian-cli/
│   │   ├── main.go              # Entry point
│   │   ├── commands/            # Comandos
│   │   │   ├── auth.go          # Device Flow
│   │   │   ├── admin.go         # Gestão admin
│   │   │   ├── admin_supreme.go # Operações supremas
│   │   │   └── simulate.go      # Oracle simulation
│   │   ├── misc_cmds.go         # Comandos auxiliares
│   │   └── report_cmd.go        # Relatórios
│   └── flight-test/             # Testes de voo
├── internal/
│   ├── auth/
│   │   ├── device_flow.go       # Device Flow (RFC 8628)
│   │   └── admin_gate.go        # Verificação admin
│   ├── aws/
│   │   └── session_manager.go   # Tier-based routing
│   ├── resilience/
│   │   └── auto_healing.go      # Retry + Circuit Breaker
│   ├── governance/
│   │   └── policy_engine.go     # Políticas por Tier
│   ├── ui/
│   │   └── renderer.go          # Vault-Tec ASCII
│   ├── engine/
│   │   ├── concurrent_scanner.go
│   │   ├── multicloud_scanner.go
│   │   └── flight_verification.go
│   └── middleware/
│       └── entitlements.go      # Feature Flags
├── scanners.go                  # 412+ scanners
├── config/
│   └── config.go                # Configuração
└── bin/                         # Binários compilados
```

---

## Comandos

### Autenticação
| Comando | Descrição |
|---------|-----------|
| `auth login` | Inicia Device Flow |
| `auth status` | Verifica estado da sessão |

### Scans
| Comando | Descrição |
|---------|-----------|
| `scan --account <id> --all` | Scan completo |
| `scan --account <id> --category compute` | Por categoria |
| `scan --account <id> --service ec2,s3` | Por serviço |

### Admin
| Comando | Descrição |
|---------|-----------|
| `admin create-user --email <e> --tier <t>` | Cria usuário |
| `admin audit --stream` | Auditoria em tempo real |
| `admin decree --policy <json>` | Aplica política |
| `admin revoke-all` | Revoga todos acessos |

### Outros
| Comando | Descrição |
|---------|-----------|
| `dashboard` | Interface visual (TUI) |
| `list categories` | Lista categorias |
| `list scanners --category <c>` | Lista scanners |
| `compliance check --framework cis` | Verifica compliance |
| `report compliance --account <id>` | Gera relatório |
| `simulate "<intent>" --currency USD` | Oracle prediction |

---

## Componentes Internos

### Session Manager (internal/aws/)
Direciona requisições baseado no Tier:
- **Demo** → LocalStack (localhost:4566)
- **Pro/Enterprise** → AWS Real

### Auto-Healing (internal/resilience/)
- Retry exponencial com jitter
- Circuit Breaker para falhas em cascata
- Máximo 5 tentativas

### Policy Engine (internal/governance/)
Regras por Tier:
- Scans/hora limitados
- Horários permitidos
- Regiões habilitadas

### UI Renderer (internal/ui/)
- Estética Vault-Tec (Fallout)
- Barras de severidade ASCII
- Cores ANSI

---

## Scanners

**Total: 412+ scanners** organizados em 29 categorias:

| Categoria | Scanners | Exemplos |
|-----------|----------|----------|
| Compute | 49 | EC2, Lambda, ECS |
| Storage | 35 | S3, EBS, EFS |
| Security | 42 | IAM, KMS, GuardDuty |
| Database | 28 | RDS, DynamoDB |
| Network | 31 | VPC, CloudFront |
| ... | ... | ... |

---

## Device Flow (RFC 8628)

```
┌────────────┐                        ┌────────────┐
│  Go CLI    │                        │  FastAPI   │
└─────┬──────┘                        └─────┬──────┘
      │                                     │
      │ POST /auth/device/authorization     │
      │────────────────────────────────────▶│
      │                                     │
      │     {device_code, user_code}        │
      │◀────────────────────────────────────│
      │                                     │
      │ Display: "Código: XXXX-YYYY"        │
      │                                     │
      │                                     │
      │ Poll: POST /auth/device/token       │
      │────────────────────────────────────▶│
      │                                     │
      │     {error: "authorization_pending"}│
      │◀────────────────────────────────────│
      │           ...                       │
      │     {access_token: "..."}           │
      │◀────────────────────────────────────│
      │                                     │
```

---

## Configuração

### config.yaml
```yaml
server:
  api_url: "http://localhost:8000"
  timeout: 30s

profile:
  default_region: "us-east-1"
  output_format: "table"  # table, json, yaml

auth:
  token_path: "~/.guardian/token"
  refresh_interval: 3600

logging:
  level: "info"
  format: "json"
```

---

## Build & Deploy

```bash
# Compilar
cd src/guardian_cli_go
./build_all.sh

# Binários gerados
bin/
├── guardian-cli-linux-amd64
├── guardian-cli-linux-arm64
├── guardian-cli-darwin-amd64
├── guardian-cli-darwin-arm64
└── guardian-cli-windows-amd64.exe
```
