---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_708171_README"
original_path: "Project_Documentations/03_Testing/Performance/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Performance/README.md`*

---

# Guardian Agent Performance Tests

Testes de performance para estabelecer baselines e detectar regressões.

## Diferença: Performance vs Stress

| Aspecto | Performance Tests | Stress Tests |
|---------|------------------|--------------|
| **Objetivo** | Medir baselines | Encontrar limites |
| **Carga** | Normal/esperada | Extrema |
| **Duração** | Curta (segundos) | Longa (minutos) |
| **Métricas** | Latência, throughput | Breaking point |

## Estrutura

```
tests/performance/
├── api_gateway/          # Latência de endpoints
├── guardian_cli_go/      # CLI startup/memory
├── mcp_server/           # Tool execution time
├── scanner/              # Scan duration
├── database/             # Query latency
└── ai_agent/             # Inference time
```

## Executando

```bash
# Por módulo
pytest tests/performance/api_gateway/ -v

# Com benchmarks
pytest tests/performance/ -v --benchmark-only

# Salvar baseline
pytest tests/performance/ -v --benchmark-save=baseline

# Comparar com baseline
pytest tests/performance/ -v --benchmark-compare=baseline
```

## Métricas Coletadas

| Métrica | Descrição | Target |
|---------|-----------|:------:|
| **P50** | Latência mediana | < 100ms |
| **P95** | 95º percentil | < 500ms |
| **P99** | 99º percentil | < 1000ms |
| **RPS** | Requests/segundo | > 100 |
| **Memory** | Uso de RAM | < 512MB |
| **Startup** | Tempo de inicialização | < 100ms |

## Baselines

Baselines são armazenados em `baselines.json`:

```json
{
  "api_gateway": {
    "health_p95": 50,
    "docs_p95": 100
  },
  "cli_go": {
    "startup_ms": 10,
    "categories_ms": 50
  }
}
```

## CI Integration

```yaml
- name: Performance Tests
  run: |
    pytest tests/performance/ -v --benchmark-compare=baseline

- name: Fail on Regression
  run: |
    pytest tests/performance/ --benchmark-compare=baseline --benchmark-compare-fail=mean:10%
```

## Relatórios

Relatórios são gerados em `tests/performance/reports/`:
- `benchmark_YYYYMMDD.json`
- `comparison_report.html`
