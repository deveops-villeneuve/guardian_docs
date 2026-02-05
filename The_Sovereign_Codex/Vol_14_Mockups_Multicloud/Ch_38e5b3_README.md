---
codex: Guardian Agent Enterprise
volume: "Vol_14_Mockups_Multicloud"
volume_title: "Mockups Multicloud"
chapter_id: "Ch_38e5b3_README"
original_path: "Project_Documentations/21_Mockups_RA_AWS_CLOUD/00_RA_AWS_COLLECTIONS/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From ☁️ Mockups Multicloud | Source: `Project_Documentations/21_Mockups_RA_AWS_CLOUD/00_RA_AWS_COLLECTIONS/README.md`*

---

# 🦅 RA - AWS Cloud MongoDB Collections

## Overview

Este diretório contém as collections MongoDB para o scanner AWS RA.

## Collections

| Collection | Descrição | Documentos |
|------------|-----------|------------|
| `aws_categories` | 30 categorias de serviços AWS | 30 |
| `aws_services` | Todos os serviços AWS mapeados | 219 |
| `aws_regions` | Regiões AWS globais | 31 |
| `aws_availability_zones` | Zonas de disponibilidade | 93 |

## Estrutura

```
21_Mockups_RA_AWS_CLOUD/
├── 00_RA_AWS_COLLECTIONS/
│   ├── aws_categories.json
│   ├── aws_services.json
│   ├── aws_regions.json
│   ├── aws_availability_zones.json
│   ├── import_to_mongodb.sh
│   └── README.md
├── 01_Compute/
├── 02_Storage/
├── ...
├── 30_Other/
└── 25_AWS_Regions/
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
