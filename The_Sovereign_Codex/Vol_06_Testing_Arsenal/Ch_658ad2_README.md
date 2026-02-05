---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_658ad2_README"
original_path: "Project_Documentations/03_Testing/05_stress/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/05_stress/README.md`*

---

# Guardian Agent Stress Tests

Stress tests organizados por módulo para validar performance sob carga.

## Estrutura

```
tests/stress/
├── api_gateway/              # API Gateway stress tests
├── guardian_cli_go/          # Go CLI stress tests
├── mcp_server/               # MCP Server stress tests
├── scanner/                  # Scanner stress tests
└── database/                 # Database stress tests
```

## Configuração

### Variáveis de Ambiente

```bash
export STRESS_API_URL="http://192.168.1.48:8000"
export STRESS_MCP_URL="http://192.168.1.48:8001"
export STRESS_CONCURRENCY=50
export STRESS_DURATION=60
```

## Executando Stress Tests

### Por Módulo

```bash
# API Gateway
pytest tests/stress/api_gateway/ -v -s

# MCP Server
pytest tests/stress/mcp_server/ -v -s

# Scanner
pytest tests/stress/scanner/ -v -s

# Database
pytest tests/stress/database/ -v -s

# CLI Go
pytest tests/stress/guardian_cli_go/ -v -s
```

### Todos os Stress Tests

```bash
pytest tests/stress/ -v -s --tb=short
```

### Com Parâmetros

```bash
# Alta concorrência
pytest tests/stress/ -v -s --concurrency=100 --duration=120

# Spike test
pytest tests/stress/api_gateway/test_spike.py -v -s
```

## Tipos de Testes

| Tipo | Descrição | Uso |
|------|-----------|-----|
| **Load Test** | Carga constante | Validar capacidade normal |
| **Spike Test** | Pico repentino | Validar recuperação |
| **Soak Test** | Carga prolongada | Detectar memory leaks |
| **Stress Test** | Além da capacidade | Encontrar breaking point |

## Métricas Coletadas

- **Throughput**: Requests/segundo (RPS)
- **Latência**: P50, P95, P99, Max
- **Errors**: Taxa de erros
- **Resources**: CPU, Memory (se disponível)

## Thresholds

| Métrica | Aceitável | Warning | Crítico |
|---------|:---------:|:-------:|:-------:|
| P95 Latency | < 500ms | < 1000ms | > 1000ms |
| Error Rate | < 1% | < 5% | > 5% |
| RPS | > 100 | > 50 | < 50 |

## Relatórios

Relatórios são salvos em `tests/stress/reports/`:

```
reports/
├── api_gateway_20241224_230000.json
├── mcp_server_20241224_230100.json
└── summary.html
```
