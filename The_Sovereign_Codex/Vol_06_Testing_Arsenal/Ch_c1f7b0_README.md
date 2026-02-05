---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_c1f7b0_README"
original_path: "tests/integration/core/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `tests/integration/core/README.md`*

---

# Core Integration Tests

Testes de integração fundamentais que validam os fluxos principais do Guardian Agent.

## Cobertura

- **Scanner → Database Pipeline**: Validação do fluxo completo de scan até armazenamento
- **API → Scanner Integration**: Integração entre API e scanners
- **ML Pipeline Integration**: Integração com modelos de ML
- **Configuration Loading**: Carregamento de configurações

## Testes

### `test_scanner_integration.py`

- `TestScannerToDBIntegration`: Scanner → DB flow
- `TestAPIToScannerIntegration`: API → Scanner flow
- `TestMLPipelineIntegration`: ML pipeline
- `TestConfigurationIntegration`: Configuration loading

## Execução

```bash
# Executar todos os testes core
poetry run pytest tests/integration/core/ -v

# Executar teste específico
poetry run pytest tests/integration/core/test_scanner_integration.py -v
```
