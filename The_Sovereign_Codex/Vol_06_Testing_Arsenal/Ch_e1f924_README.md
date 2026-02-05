---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_e1f924_README"
original_path: "Project_Documentations/03_Testing/Mocks/prism/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/prism/README.md`*

---

# 🌈 Prism - API Contract Testing

> *"The light that validates contracts between worlds."*

**Tipo**: OpenAPI Mock Server
**Ferramenta**: Stoplight Prism
**Código**: External (npm package)
**Dependência**: [AI_WORK_GUIDE_MOCKS.md](../AI_WORK_GUIDE_MOCKS.md)

---

## 📊 Visão Geral

Prism é uma ferramenta da **Stoplight** que cria mock servers a partir de especificações **OpenAPI**. Usado para testes de contrato da Guardian API.

---

## 🏗️ Arquitetura

```
OpenAPI Spec                    Prism Server                   Consumer
     │                              │                              │
guardian-agent-api-spec.yaml  ──► Mock (4010) ◄───── Go CLI / Tests
```

---

## 💿 Instalação

```bash
# NPM (recomendado)
npm install -g @stoplight/prism-cli

# Docker (alternativa)
docker pull stoplight/prism
```

---

## 📂 Estrutura

```
Prism/
├── README.md                    # Este arquivo
└── PRISM_SCENARIOS.md           # Cenários detalhados
```

**OpenAPI Spec**: `Project_Documentations/schemas/guardian-agent-api-spec.yaml`

---

## 📄 Documentos

| Arquivo | Descrição |
|---------|-----------|
| [PRISM_SCENARIOS.md](./PRISM_SCENARIOS.md) | Cenários de teste |

---

## 🚀 Como Usar

### Quick Start

```bash
# Iniciar mock server na porta 4010
prism mock guardian-agent-api-spec.yaml -p 4010
```

### Cenário 1: Testar Go CLI

```bash
# Terminal 1: Prism rodando
prism mock api-spec.yaml -p 4010

# Terminal 2: Go CLI apontando para mock
API_URL=http://localhost:4010 ./guardian-cli scan --service ec2
```

### Cenário 2: Contract Testing em CI/CD

```yaml
# Jenkinsfile
stage('Contract Tests') {
    steps {
        sh 'prism mock api-spec.yaml -p 4010 &'
        sh 'sleep 3'
        sh 'pytest tests/integration/cli_api --api-url http://localhost:4010'
    }
}
```

### Cenário 3: Simular Erros

```bash
prism mock api-spec.yaml -p 4010 --errors
```

---

## 🧬 Diferença: Prism vs Osiris

| Característica | Prism | Osiris |
|----------------|-------|--------|
| **Target** | Guardian API (REST) | AWS SDK |
| **Spec** | OpenAPI YAML | AWS JSON Schemas |
| **Runtime** | Node.js | Go In-Memory |
| **Use Case** | API Contract | Scanner Testing |

---

## 🧪 Testes Relacionados

```bash
# Contract tests
pytest tests/contract/ -v

# Com Prism rodando
prism mock api-spec.yaml -p 4010 &
pytest tests/integration/api_contract/ -v
```

---

## 📈 Métricas

| Métrica | Valor |
|---------|-------|
| Endpoints Mocked | All API endpoints |
| Response Types | Success + Errors |
| Validation | Schema-based |

---

## 🔗 Referências Cruzadas (Testes que usam Prism)

| Pasta de Testes | Tipo | Descrição |
|-----------------|------|-----------|
| [01_integration/](../../01_integration/) | Integration | Contract tests |
| [02_e2e/](../../02_e2e/) | E2E | API E2E tests |

### Testes Específicos

| Arquivo de Teste | Localização |
|------------------|-------------|
| `test_api_contract.py` | `tests/integration/` |
| `test_cli_api_integration.py` | `tests/e2e/` |

---

## 🔗 Referências

- [Prism Documentation](https://docs.stoplight.io/docs/prism)
- [OpenAPI Specification](https://swagger.io/specification/)

---

> Última atualização: December 28, 2025
