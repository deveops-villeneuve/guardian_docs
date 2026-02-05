---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_952e3b_AI_WORK_GUIDE_INTEGRATION_TESTS"
original_path: "Project_Documentations/03_Testing/01_integration/AI_WORK_GUIDE_INTEGRATION_TESTS.md"
migration_date: "2026-01-31"
---

# Ai Work Guide Integration Tests

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/01_integration/AI_WORK_GUIDE_INTEGRATION_TESTS.md`*

---

# 🔗 AI Work Guide: Integration Tests

> **Tipo**: 01_integration | **Dependência**: [AI_WORK_GUIDE.md](../AI_WORK_GUIDE.md) | **Código**: `tests/integration/`

---

## 🎯 Propósito

Este guia define a **metodologia de trabalho** para documentação e manutenção de **testes de integração** no Guardian Agent Enterprise.

---

## 📐 Princípios Fundamentais

### 1. Foco em Conexões

Testes de integração validam a **comunicação entre módulos**:

```text
Python Scanner ←→ Go MockSandbox
API Gateway ←→ Database
MCP Server ←→ Guardian Agent
```

### 2. Fixtures e Setup

Testes de integração requerem:

- **Fixtures**: Dados de teste compartilhados
- **Setup/Teardown**: Preparação do ambiente
- **Mocks Externos**: Serviços simulados (LocalStack, MockServer)

### 3. Estrutura de Código

```
tests/integration/
├── fixtures/                  # Dados de teste
│   └── chaos_test.json
├── test_isis_bridge.py        # Python ↔ Go
├── test_shadow_mode.py        # Shadow Executor
├── test_chaos_engineering.py  # Chaos Engine
└── mcp_scanner/               # MCP integrations
```

---

## 🔄 Workflow de Documentação

### Passo 1: Identificar Integrações

| Origem | Destino | Teste |
| :--- | :--- | :--- |
| Python Scanner | Go Mock | test_isis_bridge.py |
| Action Executor | Shadow Mode | test_shadow_mode.py |
| Mock Server | Chaos Engine | test_chaos_engineering.py |

### Passo 2: Documentar Fluxos

```mermaid
sequenceDiagram
    participant P as Python Scanner
    participant G as Go MockSandbox
    participant C as Chaos Engine

    P->>G: HTTP Request
    G->>C: Intercept
    C-->>G: Apply Effect
    G-->>P: Response/Error
```

### Passo 3: Criar README.md

Template:

```markdown
# 🔗 Integration Tests

## Integrações Testadas
[Tabela: origem | destino | arquivo]

## Fixtures
[Lista de fixtures e propósito]

## Setup/Teardown
[Instruções de ambiente]

## Executar
[Comandos pytest com fixtures]
```

---

## 📊 Métricas de Referência

| Integração | Testes | Status |
| :--- | :--- | :--- |
| Python ↔ Go | 3 | ✅ |
| API ↔ DB | 2 | ✅ |
| MCP ↔ Scanner | 5 | ✅ |

---

## 🔧 Comandos

```bash
# Executar todos
pytest tests/integration/ -v

# Com servidor mock
pytest tests/integration/ -v --fixtures

# Apenas Isis Plan
pytest tests/integration/test_isis*.py -v
```

---

## ✅ Checklist de Validação

- [ ] Fixtures documentadas
- [ ] Setup/Teardown claros
- [ ] Fluxos diagramados
- [ ] Dependências externas listadas

---

## 🎭 Estratégias de Mock Utilizadas

| Mock | Uso | Documentação |
| :--- | :--- | :--- |
| **🦅 Osiris** | Go MockSandbox | [Mocks/osiris/](../Mocks/osiris/) |
| **🏛️ Isis** | Python Bridge | [Mocks/isis/](../Mocks/isis/) |
| **🌈 Prism** | API Contract | [Mocks/prism/](../Mocks/prism/) |
| **🐳 LocalStack** | Heavy integration | [Mocks/localstack/](../Mocks/localstack/) |
| **🔮 Matrix** | Chaos tests | [Mocks/matrix/](../Mocks/matrix/) |

---

> Última atualização: December 28, 2025
