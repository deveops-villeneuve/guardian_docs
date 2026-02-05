---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_498717_README"
original_path: "tests/integration/resilience/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `tests/integration/resilience/README.md`*

---

# Resilience Integration Tests

Testes de resiliência do sistema sob condições adversas.

## Cobertura

- **Chaos Engineering Scenarios**: Cenários de chaos engineering
- **Failure Injection**: Injeção de falhas
- **Recovery Mechanisms**: Mecanismos de recuperação
- **Circuit Breakers**: Testes de circuit breakers

## Testes

### `test_chaos_engineering.py`

- Testes de chaos engineering
- Validação de comportamento sob falhas
- Testes de recuperação

## Chaos Engineering

Os testes de chaos engineering validam o comportamento do sistema quando:

- Serviços estão indisponíveis
- Respostas são lentas
- Erros aleatórios ocorrem
- Recursos são limitados

## Execução

```bash
# Executar todos os testes de resiliência
poetry run pytest tests/integration/resilience/ -v

# Executar teste específico
poetry run pytest tests/integration/resilience/test_chaos_engineering.py -v
```

## Configuração

```bash
# Habilitar chaos mode
export GUARDIAN_CHAOS_MODE="true"
```
