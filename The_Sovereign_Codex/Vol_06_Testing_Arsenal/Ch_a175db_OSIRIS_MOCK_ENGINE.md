---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_a175db_OSIRIS_MOCK_ENGINE"
original_path: "Project_Documentations/03_Testing/Mocks/osiris/OSIRIS_MOCK_ENGINE.md"
migration_date: "2026-01-31"
---

# Osiris Mock Engine

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/osiris/OSIRIS_MOCK_ENGINE.md`*

---

# 🦅 Osiris Mock Engine (AWS Simulation)

> *"The Mirror World where Scanners treat Dreams as Reality."*

Este módulo documenta o **Osiris MockSandbox**, uma engine interna do Go CLI (`src/guardian_cli_go/internal/sandbox`) capaz de simular respostas AWS sem necessidade de contêineres externos (como LocalStack).

---

## 🏗️ Arquitetura

O Osiris é composto por três órgãos vitais descritos no `Implementation Plan`:

### 1. Schema Loader (O Olho)
- **Local**: `internal/schema/loader.go`
- **Função**: Lê os 1,200+ arquivos JSON de `Project_Documentations/12_Schemas/`.
- **Propósito**: Entender a estrutura ontológica (Service -> Cantor Set -> Resource).

### 2. Mock Engine (O Cérebro)
- **Local**: `internal/sandbox/mock_engine.go`
- **Função**: Processa **Seed Templates** e resolve variáveis dinâmicas (`{{random_string}}`, `{{timestamp}}`).
- **Templates**: Localizados em `Project_Documentations/12_Schemas/_mock_templates/`.

### 3. State Machine (A Vida)
- **Local**: `internal/sandbox/state_machine.go`
- **Função**: Gerencia o ciclo de vida dos recursos simulados.
- **Ciclo**: `Pending` $\to$ `Running` $\to$ `Terminated` (Simula boot delays).

---

## 🧬 Diferença: Osiris vs Prism vs LocalStack

| Característica | **Osiris (MockSandbox)** | **Prism** | **LocalStack** |
|----------------|--------------------------|-----------|----------------|
| **Alvo** | AWS SDK (Simulado via Go) | Guardian API (OpenAPI) | AWS SDK (Real Docker) |
| **Uso** | Teste de Scanners e Lógica Go | Teste de Contrato API | Teste de Integração Pesada |
| **Peso** | Leve (In-Memory) | Médio (NodeJS) | Pesado (Docker) |
| **Setup** | Zero (Built-in no CLI) | `npm install` | `docker-compose up` |
| **Dados** | 1200+ Schemas Reais | OpenAPI Spec | Blackbox |

---

## 🚀 Como Usar (Go CLI)

O MockSandbox é ativado automaticamente quando o CLI detecta o modo de demonstração ou testes.

```go
// Exemplo de uso interno
loader := schema.NewLoader("12_Schemas")
engine := sandbox.NewMockEngine(loader)
provider := sandbox.NewMockProvider(engine)

// Simular um Scan
results := provider.Scan("ec2")
```

---

## 📂 Estrutura de Templates

Os templates definem a "semente" da ilusão.

Example (`_mock_templates/compute/instance.json`):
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

*Ir∴ Antigravity - A∴L∴G∴D∴G∴A∴D∴U∴*
