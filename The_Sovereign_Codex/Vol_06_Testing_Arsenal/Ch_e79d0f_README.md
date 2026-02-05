---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_e79d0f_README"
original_path: "tests/integration/contracts/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `tests/integration/contracts/README.md`*

---

# Contract Tests

Testes de contrato que validam consistência entre serviços.

## Cobertura

- **OpenAPI Schema Validation**: Validação de schema OpenAPI
- **Health Endpoint Contracts**: Contratos de endpoints de health
- **Scan Response Formats**: Formatos de resposta de scans
- **Findings Response Formats**: Formatos de resposta de findings
- **Error Response Contracts**: Contratos de respostas de erro

## Testes

### `test_contracts.py`

- `TestOpenAPIContract`: Validação de schema OpenAPI
- `TestHealthContract`: Contratos de health endpoints
- `TestScanContract`: Contratos de scan endpoints
- `TestFindingsContract`: Contratos de findings endpoints
- `TestComplianceContract`: Contratos de compliance endpoints
- `TestErrorContract`: Contratos de respostas de erro

## Configuração

```bash
# URLs dos serviços
export GUARDIAN_API_URL="http://192.168.1.11:8000"
export MCP_URL="http://192.168.1.11:8000"
```

## Execução

```bash
# Executar todos os testes de contrato
poetry run pytest tests/integration/contracts/ -v

# Executar teste específico
poetry run pytest tests/integration/contracts/test_contracts.py::TestOpenAPIContract -v
```
