---
codex: Guardian Agent Enterprise
volume: "Vol_5_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter: 24
chapter_title: "Visual Dashboards"
original_source: "static/dashboards/"
migration_date: "2026-01-31"
semantic_tags:
  - guardian
  - sovereign
  - dashboards
  - visualization
  - d3js
---

# Chapter 24: Visual Dashboards

> *From 📓 O Manual do Guardião*

---

## 📊 Dashboard Inventory

The Guardian Agent Enterprise includes **35 interactive HTML dashboards** powered by D3.js for real-time visualization of security, compliance, and architecture metrics.

### Location

```
static/dashboards/
```

---

## 🎯 Key Dashboards

### Compliance & Security

| Dashboard | Size | Purpose |
|-----------|------|---------|
| [asvs_dashboard.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/asvs_dashboard.html) | 73KB | OWASP ASVS Compliance (227 controls) |
| [zerotrust_dashboard.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/zerotrust_dashboard.html) | 27KB | NSA Zero Trust 7-Pillar Matrix |
| [cmdb_dashboard.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/cmdb_dashboard.html) | 42KB | CMDB Risk Framework |
| [gap_closure_progress.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/gap_closure_progress.html) | 30KB | Compliance Gap Tracking |

### Testing & Quality

| Dashboard | Size | Purpose |
|-----------|------|---------|
| [test_pyramid_dashboard.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/test_pyramid_dashboard.html) | 140KB | Test Pyramid by Component (Unit/Integration/E2E) |
| [tdi_dashboard.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/tdi_dashboard.html) | 14KB | Technical Debt Index |

### Architecture Graphs

| Dashboard | Size | Purpose |
|-----------|------|---------|
| [panopticon_graph.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/panopticon_graph.html) | 48KB | Panopticon UI Architecture |
| [scanners_graph.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/scanners_graph.html) | 52KB | 33 Scanner Domains Visualization |
| [ai_agent_graph.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/ai_agent_graph.html) | 22KB | AI Agent Component Graph |
| [guardian_cli_graph.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/guardian_cli_graph.html) | 20KB | CLI Architecture Graph |

### Component Graphs (25)

All major components have dedicated D3.js graphs:

- `api_gateway_graph.html` - API Gateway
- `audit_ledger_graph.html` - Audit Ledger
- `automation_module_graph.html` - Automation
- `data_cache_graph.html` - Redis Cache
- `data_persistence_graph.html` - MongoDB Persistence
- `guardian_directory_service_graph.html` - Directory Service
- `guardian_sentinel_graph.html` - Sentinel
- `horus_protocol_graph.html` - Horus Protocol
- `infrastructure_graph.html` - Infrastructure
- `k8s_infra_graph.html` - K8s/Podman
- `mcp_server_graph.html` - MCP Server
- `monetizacao_ledger_graph.html` - Monetization
- `multicloud_correlation_graph.html` - Multi-cloud
- `multicloud_dashboard.html` - Multi-cloud Status
- `nds_graph.html` - Neural Defense System
- `observability_module_graph.html` - Observability
- `orchestration_module_graph.html` - Orchestration
- `rag_module_graph.html` - RAG Module
- `reporting_module_graph.html` - Reporting
- `resilience_module_graph.html` - Resilience
- `security_module_graph.html` - Security
- `shadow_executor_graph.html` - Shadow Executor
- `telegram_bot_graph.html` - Telegram Bot
- `threat_intelligence_graph.html` - Threat Intel

---

## 📁 Reports

| File | Size | Description |
|------|------|-------------|
| [guardian_agent_inventory.xlsx](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/reports/guardian_agent_inventory.xlsx) | 6.5MB | Complete Project Inventory |
| [component_inventory_report.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/reports/component_inventory_report.html) | 73KB | Component Inventory HTML Report |

---

## 🛠️ Usage

### Opening Dashboards

```bash
# Open in default browser
xdg-open static/dashboards/asvs_dashboard.html

# Or serve locally
python -m http.server 8080 --directory static/
# Then open http://localhost:8080/dashboards/
```

### Generating New Graphs

```bash
# ASVS Dashboard
python utils/generate_drilldown_dashboards.py

# Test Pyramid Dashboard
python utils/update_test_pyramid_layers.py

# Component Inventory
python utils/generate_full_inventory.py
```

---

*Sprint 46 - Sovereign Codex*
*Issue #391*
