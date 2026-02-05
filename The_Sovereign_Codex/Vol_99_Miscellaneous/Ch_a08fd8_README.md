---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_a08fd8_README"
original_path: "utils/architecture_inventory/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `utils/architecture_inventory/README.md`*

---

# Architecture Inventory

Sistema automatizado para análise completa de componentes, gaps e maturidade do Guardian Agent Enterprise.

## Quick Start

```bash
# Executar pipeline completo
python utils/architecture_inventory/run_all.py
```

## Scripts

| Script | Função | Output |
|--------|--------|--------|
| `01_scan_source.py` | Escaneia código fonte (Python, Go, TS) | `source_inventory.json` |
| `02_scan_docs.py` | Escaneia documentação | `docs_inventory.json` |
| `03_map_components.py` | Mapeia componentes | `component_tree.json` |
| `04_detect_gaps.py` | Detecta gaps | `gaps.json` |
| `05_calculate_maturity.py` | Calcula maturidade | `maturity.json` |
| `06_generate_dashboard.py` | Gera dashboard HTML | `gap_closure_progress.html` |
| `run_all.py` | Orquestrador completo | - |

## Output

Dashboard interativo: `static/dashboards/gap_closure_progress.html`

Features:

- 📊 Métricas de maturidade por componente
- 📈 Distribuição visual de níveis
- ⚠️ Lista de gaps por categoria
- 🔍 Filtros interativos
