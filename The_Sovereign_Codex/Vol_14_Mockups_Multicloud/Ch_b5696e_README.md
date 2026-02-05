---
codex: Guardian Agent Enterprise
volume: "Vol_14_Mockups_Multicloud"
volume_title: "Mockups Multicloud"
chapter_id: "Ch_b5696e_README"
original_path: "Project_Documentations/20_Mockups_AMON_AZURE_CLOUD/00_AMON_AZURE_COLLECTIONS/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From ☁️ Mockups Multicloud | Source: `Project_Documentations/20_Mockups_AMON_AZURE_CLOUD/00_AMON_AZURE_COLLECTIONS/README.md`*

---

# 🔷 AMON - Azure Cloud MongoDB Collections

## Overview

Este diretório contém as collections MongoDB para o scanner Azure AMON.

## Collections

| Collection | Descrição | Documentos |
|------------|-----------|------------|
| `azure_categories` | 24 categorias de serviços Azure | 24 |
| `azure_services` | Todos os serviços Azure mapeados | 179 |
| `azure_regions` | Regiões Azure globais | 55 |

## Estrutura

```
20_Mockups_AMON_AZURE_CLOUD/
├── 00_AMON_AZURE_COLLECTIONS/
│   ├── azure_categories.json
│   ├── azure_services.json
│   ├── azure_regions.json
│   ├── import_to_mongodb.sh
│   └── README.md
├── 01_Compute/
├── 02_Storage/
├── ...
├── 24_Other/
└── 25_Azure_Regions/
    ├── 01_Americas/
    ├── 02_Europe/
    ├── 03_Asia_Pacific/
    ├── 04_Middle_East/
    └── 05_Africa/
```

## Import

```bash
./import_to_mongodb.sh
```
