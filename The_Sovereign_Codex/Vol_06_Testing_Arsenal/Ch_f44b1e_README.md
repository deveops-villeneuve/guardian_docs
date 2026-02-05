---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_f44b1e_README"
original_path: "Project_Documentations/03_Testing/03_performance/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/03_performance/README.md`*

---

# 🚀 Performance Tests

Este diretório documenta a estratégia de testes de performance do Guardian Agent.

## Tipos de Teste

| Tipo | Objetivo | Ferramenta |
|------|----------|------------|
| **Load** | Comportamento sob carga normal | Locust, K6 |
| **Stress** | Limites do sistema | Scripts custom |
| **Spike** | Picos súbitos de tráfego | K6 |
| **Endurance** | Estabilidade prolongada | Locust |

## Estrutura de Testes

```
tests/performance/
├── api_gateway/      # Testes de carga na API
├── scanner/          # Performance dos scanners
└── database/         # Throughput do MongoDB
```

## Métricas Coletadas

- **Latência**: p50, p95, p99
- **Throughput**: req/s
- **Taxa de Erro**: %
- **Uso de Recursos**: CPU, Memória

## Execução

```bash
# Locust (se disponível)
locust -f tests/performance/locustfile.py

# Scripts custom
python scripts/performance/flight_test.py
```

## Referências

- `scripts/performance/` - Scripts de carga
- `.cursorrules` Rule 6: Load and Stress Testing
