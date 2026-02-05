---
codex: Guardian Agent Enterprise
volume: "Vol_14_Mockups_Multicloud"
volume_title: "Mockups Multicloud"
chapter_id: "Ch_ee0923_README"
original_path: "Project_Documentations/20_Mockups_AMON_AZURE_CLOUD/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From ☁️ Mockups Multicloud | Source: `Project_Documentations/20_Mockups_AMON_AZURE_CLOUD/README.md`*

---

# 🔷 AMON - Azure Cloud Scanner Mockups

## Overview

Estrutura organizada dos mockups do scanner Azure AMON para o Guardian Agent Enterprise.

## Estrutura

| Pasta | Descrição |
|-------|-----------|
| `00_AMON_AZURE_COLLECTIONS/` | Collections MongoDB |
| `01_Compute/` - `24_Other/` | Categorias de serviços |
| `26_Azure_Regions/` | Regiões e Availability Zones |

## Estatísticas

- **Categorias**: 24
- **Serviços**: 179
- **Regiões**: 55
- **Scanner**: AMON

## Collections MongoDB

```bash
cd 00_AMON_AZURE_COLLECTIONS
./import_to_mongodb.sh
```

## Links

- [GCP THOTH](../19_Mockups_THOTH_GCP/README.md)
- [AWS RA](../21_Mockups_RA_AWS_CLOUD/README.md)
