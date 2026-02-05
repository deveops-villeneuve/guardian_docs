---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_7da008_README"
original_path: "static/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `static/README.md`*

---

# 📊 Guardian Static Assets

> *Visual Governance & Interactive Dashboards*

---

## 📁 Structure

```
static/
├── dashboards/     # 35 D3.js interactive HTML dashboards
├── reports/        # Excel inventory & HTML reports
└── dashboard/      # Standalone dashboard components
```

---

## 🎯 Dashboards (35)

### Compliance & Security

| Dashboard | Description |
|-----------|-------------|
| `asvs_dashboard.html` | OWASP ASVS Compliance (227 controls) |
| `zerotrust_dashboard.html` | NSA Zero Trust 7-Pillar Matrix |
| `cmdb_dashboard.html` | CMDB Risk Framework |
| `gap_closure_progress.html` | Compliance Gap Tracking |

### Testing & Quality

| Dashboard | Description |
|-----------|-------------|
| `test_pyramid_dashboard.html` | Test Pyramid by Component |
| `tdi_dashboard.html` | Technical Debt Index |

### Architecture Graphs (25+)

D3.js interactive graphs for all major components:

- `ai_agent_graph.html`
- `api_gateway_graph.html`
- `panopticon_graph.html`
- `scanners_graph.html`
- ... and 21 more

---

## 📈 Reports

| File | Description |
|------|-------------|
| `guardian_agent_inventory.xlsx` | Complete Project Inventory (6.5MB) |
| `component_inventory_report.html` | Component Inventory HTML |

---

## 🛠️ Usage

```bash
# Open any dashboard
xdg-open static/dashboards/asvs_dashboard.html

# Or serve all dashboards
python -m http.server 8080 --directory static/
```

---

## 🔄 Generation Scripts

Located in `utils/`:

```bash
python utils/generate_drilldown_dashboards.py  # Architecture graphs
python utils/update_test_pyramid_layers.py     # Test pyramid
python utils/generate_full_inventory.py        # Inventory reports
```

---

*Part of The Sovereign Codex - Sprint 46*
