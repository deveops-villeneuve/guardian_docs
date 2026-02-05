---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_1c0f52_README"
original_path: "examples/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `examples/README.md`*

---

# Guardian Agent - Examples

> Exemplos práticos de integração com o Guardian Agent Enterprise.

## 📂 Estrutura

| Diretório | Descrição |
|-----------|-----------|
| `python/` | Exemplos Python usando SDK/API |
| `cli/` | Exemplos de automação com CLI |
| `terraform/` | IaC para security baseline |
| `kubernetes/` | Manifests K8s |

## 🚀 Quick Start

```bash
# Python
cd python/01_basic_scan
pip install -r requirements.txt
python main.py

# CLI
cd cli/01_interactive
./run.sh
```

## 📚 Exemplos Disponíveis

### Python

- `01_basic_scan/` - Scan básico de segurança
- `02_decree_enforcement/` - Aplicação de decretos
- `03_custom_scanner/` - Scanner customizado
- `04_mcp_client/` - Cliente MCP
- `05_threat_intel/` - Threat Intelligence
- `06_report_generation/` - Geração de relatórios

### CLI

- `01_interactive/` - Modo interativo
- `02_batch_operations/` - Operações em lote
- `03_automation_scripts/` - Scripts de automação

### Terraform

- `01_aws_security_baseline/` - Baseline de segurança AWS
- `02_guardian_deployment/` - Deploy do Guardian

### Kubernetes

- `01_basic_deployment/` - Deployment básico
- `02_production_setup/` - Setup produção
