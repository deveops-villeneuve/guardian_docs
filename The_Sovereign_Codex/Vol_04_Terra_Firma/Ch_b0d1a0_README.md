---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_b0d1a0_README"
original_path: "infrastructure/monitoring/grafana/dashboards/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/monitoring/grafana/dashboards/README.md`*

---

# Guardian Agent - Test Dashboard

Dashboard Grafana para monitorar métricas de testes.

## Métricas Exibidas

| Panel | Descrição |
|-------|-----------|
| **Code Coverage %** | Gauge mostrando % de cobertura |
| **Failed Tests** | Contador de testes falhando |
| **Total Tests** | Total de testes no suite |
| **P95 Latency** | Latência P95 dos endpoints |
| **Pass Rate Over Time** | Gráfico de taxa de sucesso |
| **Tests by Category** | Pie chart por tipo de teste |

## Setup

### 1. Importar Dashboard

```bash
# Via curl
curl -X POST \
  -H "Content-Type: application/json" \
  -d @test-dashboard.json \
  http://192.168.1.48:3000/api/dashboards/db
```

### 2. Configurar Datasource

O dashboard usa Prometheus como datasource. Certifique-se que:
- Prometheus está configurado em `http://192.168.1.48:9091`
- Métricas de teste estão sendo exportadas

### 3. Métricas Prometheus

Para popular o dashboard, exporte métricas após cada CI run:

```python
# Exemplo de exportação
from prometheus_client import Gauge, push_to_gateway

coverage = Gauge('test_coverage_percent', 'Code coverage percentage')
coverage.set(78.5)

push_to_gateway('localhost:9091', job='tests', registry=REGISTRY)
```

## Thresholds

| Métrica | Verde | Amarelo | Vermelho |
|---------|:-----:|:-------:|:--------:|
| Coverage | >80% | 60-80% | <60% |
| Failed Tests | 0 | 1-4 | 5+ |
| P95 Latency | <50ms | 50-100ms | >100ms |

## Screenshots

O dashboard estará disponível em:
```
http://192.168.1.48:3000/d/guardian-tests/
```
