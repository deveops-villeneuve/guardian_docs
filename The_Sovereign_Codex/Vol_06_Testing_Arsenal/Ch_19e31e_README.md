---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_19e31e_README"
original_path: "Project_Documentations/03_Testing/Mocks/matrix/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/matrix/README.md`*

---

# 🔮 Matrix - Chaos Engineering

> *"Order from Chaos, Resilience from Failure."*

**Tipo**: Chaos Engineering & Cell Architecture
**Código**: `src/guardian_cli_go/internal/chaos/`
**Dependência**: [AI_WORK_GUIDE_MOCKS.md](../AI_WORK_GUIDE_MOCKS.md)

---

## 📊 Visão Geral

Matrix é o sistema de **Chaos Engineering** do Guardian Agent. Ele injeta falhas controladas para testar resiliência e implementa a **Cell Architecture** para modularidade.

---

## 🏗️ Arquitetura

### Chaos Engine

```
Request ──► Chaos Engine ──► Effect
                │
    ┌───────────┼───────────┐
    │           │           │
LATENCY      ERROR      THROTTLE
(+500ms)     (503)      (429)
```

### Cell Architecture

```
┌───────────────────────────────────────────┐
│              🔮 MATRIX                    │
│  ┌─────────┐ ┌─────────┐ ┌─────────────┐ │
│  │Identity │ │ Network │ │   Data      │ │
│  │  Cell   │ │  Cell   │ │   Cell      │ │
│  └────┬────┘ └────┬────┘ └──────┬──────┘ │
│       └───────────┴──────────────┘       │
│              Cell Controller              │
└───────────────────────────────────────────┘
```

---

## 📂 Estrutura de Código

### Chaos Engine

```
src/guardian_cli_go/internal/chaos/
└── engine.go          # Chaos Engine principal
```

### Cell Controllers

```
src/guardian_agent/ai_agent/cells/
├── identity/
│   ├── identity_controller.py
│   ├── sts_token_manager.py
│   └── break_glass_protocol.py
├── network/
│   └── network_cell_controller.py
├── data/
│   └── data_cell_controller.py
└── execution/
    └── shadow_executor.py
```

---

## 📄 Documentos

| Arquivo | Descrição |
|---------|-----------|
| [MATRIX_ARCHITECTURE.md](./MATRIX_ARCHITECTURE.md) | Arquitetura completa |

---

## 🔥 Chaos Rules

**Arquivo**: `Project_Documentations/12_Schemas/_mock_templates/chaos_rules.json`

```json
{
  "rules": [
    {
      "id": "latency_us_east_1",
      "condition": {
        "region": "us-east-1",
        "probability": 0.05
      },
      "effect": {
        "type": "latency",
        "params": { "duration_ms": 500 }
      }
    },
    {
      "id": "random_503",
      "condition": { "probability": 0.01 },
      "effect": {
        "type": "error",
        "params": {
          "code": "ServiceUnavailable",
          "status_code": 503
        }
      }
    }
  ]
}
```

---

## 🚀 Como Usar

### 1. Iniciar Mock com Chaos

```bash
./guardian-cli mock-server \
  --port 8080 \
  --chaos-config chaos_rules.json
```

### 2. Criar Regra Determinística (100% fail)

```json
{
  "rules": [{
    "id": "always_503",
    "condition": { "probability": 1.0 },
    "effect": {
      "type": "error",
      "params": {
        "code": "ServiceUnavailable",
        "status_code": 503
      }
    }
  }]
}
```

### 3. Testar Chaos

```bash
pytest tests/integration/test_chaos_engineering.py -v
```

---

## 🧬 Tipos de Efeito

| Tipo | Parâmetros | Descrição |
|------|------------|-----------|
| `latency` | `duration_ms` | Adiciona delay |
| `error` | `code`, `status_code`, `message` | Retorna erro |
| `throttle` | `rate_limit` | Limita requests |

---

## 🔄 Integração com Stress Tests

O Matrix é a base dos **05_stress/** tests:

```
05_stress/
└── chaos/
    ├── latency_injection.py  ← Usa Matrix Engine
    └── error_injection.py    ← Usa Matrix Engine
```

---

## 🧪 Testes

```bash
# Chaos Engine (Go)
cd src/guardian_cli_go
go test -v ./internal/chaos/...

# Chaos Integration (Python)
pytest tests/integration/test_chaos_engineering.py -v

# Cell Controllers (Python)
pytest tests/unit/src/guardian_agent/ai_agent/cells/ -v
```

---

## 📈 Métricas

| Componente | Testes | Cobertura |
|------------|--------|-----------|
| Chaos Engine | 3+ | ~50% |
| Identity Cell | 4+ | ~70% |
| Network Cell | 1+ | ~60% |
| Data Cell | 1+ | ~60% |
| Shadow Executor | 2+ | ~75% |

---

## 🔗 Referências Cruzadas (Testes que usam Matrix)

| Pasta de Testes | Tipo | Descrição |
|-----------------|------|-----------|
| `00_unit/guardian_agent/ai_agent/` | Unit | Cell Controllers |
| [01_integration/](../../01_integration/) | Integration | Chaos tests |
| [04_security/](../../04_security/) | Security | Resilience tests |
| [05_stress/](../../05_stress/) | Stress | Chaos + Load tests |

### Testes Específicos

| Arquivo de Teste | Localização |
|------------------|-------------|
| `test_chaos_engineering.py` | `tests/integration/` |
| `test_cell_controller.py` | `tests/unit/src/guardian_agent/ai_agent/cells/` |
| `test_shadow_executor.py` | `tests/unit/src/guardian_agent/ai_agent/cells/execution/` |
| `test_identity_controller.py` | `tests/unit/src/guardian_agent/ai_agent/cells/identity/` |

---

> Última atualização: December 28, 2025
