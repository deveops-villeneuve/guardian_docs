---
codex: Guardian Agent Enterprise
volume: "Vol_14_Mockups_Multicloud"
volume_title: "Mockups Multicloud"
chapter_id: "Ch_3899b3_README"
original_path: "Project_Documentations/21_Mockups_RA_AWS_CLOUD/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From ☁️ Mockups Multicloud | Source: `Project_Documentations/21_Mockups_RA_AWS_CLOUD/README.md`*

---

# 🦅 RA - AWS Cloud Scanner Mockups

## Overview

Estrutura organizada dos mockups do scanner AWS RA para o Guardian Agent Enterprise.

## Estrutura

| Pasta | Descrição |
|-------|-----------|
| `00_RA_AWS_COLLECTIONS/` | Collections MongoDB |
| `01_Compute/` - `30_Other/` | Categorias de serviços (30) |
| `32_AWS_Regions/` | Regiões e Availability Zones |

## Estatísticas

- **Categorias**: 30
- **Serviços**: 523
- **Regiões**: 31
- **Availability Zones**: 98
- **Scanner**: RA

## Collections MongoDB

```bash
cd 00_RA_AWS_COLLECTIONS
./import_to_mongodb.sh
```

## Links

- [GCP THOTH](../19_Mockups_THOTH_GCP/README.md)
- [Azure AMON](../20_Mockups_AMON_AZURE_CLOUD/README.md)
