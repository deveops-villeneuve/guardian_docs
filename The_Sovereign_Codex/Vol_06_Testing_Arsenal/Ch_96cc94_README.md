---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_96cc94_README"
original_path: "Project_Documentations/03_Testing/Mocks/osiris/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/osiris/README.md`*

---

# 🦅 Osiris - Go MockSandbox

> *"The Mirror World where Scanners treat Dreams as Reality."*

**Tipo**: In-Memory AWS Simulation
**Código**: `src/guardian_cli_go/internal/sandbox/`
**Dependência**: [AI_WORK_GUIDE_MOCKS.md](../AI_WORK_GUIDE_MOCKS.md)

---

## 📊 Visão Geral

Osiris é o **motor principal de mocking** do Guardian Agent. Ele simula respostas AWS diretamente em memória (Go), sem necessidade de containers externos.

---

## 🏗️ Arquitetura (A Tríade Interna)

```text
                🦅 OSIRIS
                    │
     ┌──────────────┼──────────────┐
     │              │              │
📖 LOADER      🧠 ENGINE      ⚙️ STATE
(O Olho)       (O Cérebro)    (A Vida)
     │              │              │
1200+ Schemas   Templates     Lifecycle
```

### 1. Schema Loader (O Olho)

- **Arquivo**: `internal/schema/loader.go`
- **Função**: Lê 1,200+ JSON schemas de `12_Schemas/`
- **Output**: Estrutura ontológica (Service → Cantor Set → Resource)

### 2. Mock Engine (O Cérebro)

- **Arquivo**: `internal/sandbox/mock_engine.go`
- **Função**: Processa seed templates, resolve variáveis
- **Variables**: `{{random_string}}`, `{{timestamp}}`, `{{uuid}}`

### 3. State Machine (A Vida)

- **Arquivo**: `internal/sandbox/state_machine.go`
- **Função**: Gerencia ciclo de vida dos recursos
- **Ciclo**: `Pending → Running → Terminated`

---

## 📂 Estrutura de Código

```text
src/guardian_cli_go/internal/sandbox/
├── mock_engine.go           # Engine principal
├── mock_provider.go         # Provider pattern
├── mock_response.go         # Estrutura de resposta
├── state_machine.go         # Lifecycle management
├── demo_seed_data.go        # Dados de demonstração
├── ecs_mock.go              # ECS virtualization
├── eks_mock.go              # EKS virtualization
└── ecr_mock.go              # ECR virtualization
```

---

## 📄 Documentos

| Arquivo | Descrição |
| :--- | :--- |
| [OSIRIS_MOCK_ENGINE.md](./OSIRIS_MOCK_ENGINE.md) | Arquitetura detalhada |
| [DATA_SEEDING_STRATEGY.md](./DATA_SEEDING_STRATEGY.md) | Templates e seeds |

---

## 🧬 Templates (Seeds)

Os templates definem a "semente" da ilusão.

**Localização**: `Project_Documentations/12_Schemas/_mock_templates/`

```json
{
  "resource_type": "ec2:instance",
  "template": {
    "InstanceId": "i-{{random_string:17}}",
    "State": { "Name": "running" }
  },
  "cantor_set": "C10_Instances"
}
```

---

## 🚀 Como Usar

### Via Go CLI (Interno)

```go
loader := schema.NewLoader("12_Schemas")
engine := sandbox.NewMockEngine(loader)
provider := sandbox.NewMockProvider(engine)

// Simular um Scan
results := provider.Scan("ec2")
```

### Via HTTP (Mock Server)

```bash
# Iniciar mock server
./guardian-cli mock-server --port 8080

# Testar
curl -X POST http://localhost:8080/
```

---

## 🧪 Testes

```bash
# Testes do Sandbox
cd src/guardian_cli_go
go test -v ./internal/sandbox/...

# Com cobertura
go test -cover ./internal/sandbox/...
```

---

## 📈 Métricas

| Métrica | Valor |
| :--- | :--- |
| Arquivos de código | 8 |
| Testes | 11+ |
| Cobertura | ~58.6% |
| Services Mocked | EC2, ECS, EKS, ECR, Lambda |

---

## 🔗 Referências Cruzadas (Testes que usam Osiris)

| Pasta de Testes | Tipo | Descrição |
| :--- | :--- | :--- |
| `00_unit/guardian_cli_go/` | Unit | Testes Go do Sandbox |
| `00_unit/guardian_agent/scanner/` | Unit | Scanners usando mock |
| [01_integration/](../../01_integration/) | Integration | test_isis_bridge.py |

### Testes Específicos

| Arquivo de Teste | Localização |
| :--- | :--- |
| `mock_server_test.go` | `tests/unit/guardian_cli_go/cmd/` |
| `state_machine_test.go` | `tests/unit/guardian_cli_go/internal/sandbox/` |
| `container_mocks_test.go` | `tests/unit/guardian_cli_go/internal/sandbox/` |

---

> Última atualização: December 28, 2025
