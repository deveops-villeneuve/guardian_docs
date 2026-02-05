---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_98da0a_README"
original_path: "tests/integration/auto_remediation/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `tests/integration/auto_remediation/README.md`*

---

# Auto-Remediation Integration Tests

Testes de integração para o sistema de Auto-Remediation.

## Cobertura

- **Shadow Mode Interception**: Validação de interceptação de ações em modo shadow
- **Action Execution**: Execução de ações de remediação
- **Risk Assessment**: Avaliação de risco de ações

## Testes

### `test_shadow_mode.py`

- `test_shadow_mode_interception`: Verifica que Shadow Mode intercepta ações
- `test_normal_execution`: Verifica execução normal sem Shadow Mode

## Shadow Mode

O Shadow Mode permite testar ações de remediação sem executá-las de fato:

```python
os.environ["GUARDIAN_SHADOW_MODE"] = "true"
```

```bash

## Configuração Externa

Os testes podem ser configurados via arquivo JSON ou variáveis de ambiente.

**Arquivo**: `tests/integration/auto_remediation/config.json`

**Variáveis de Ambiente**:
- `TEST_SHADOW_INSTANCE_ID`: ID da instância para testes Shadow
- `TEST_NORMAL_INSTANCE_ID`: ID da instância para testes Normais
- `TEST_RISK_LEVEL`: Nível de risco padrão
## Execução

```bash
# Executar todos os testes de auto-remediation
poetry run pytest tests/integration/auto_remediation/ -v

# Executar teste específico
poetry run pytest tests/integration/auto_remediation/test_shadow_mode.py -v
```
