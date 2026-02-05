---
codex: Guardian Agent Enterprise
volume: "Vol_14_Mockups_Multicloud"
volume_title: "Mockups Multicloud"
chapter_id: "Ch_e44670_README"
original_path: "Project_Documentations/19_Mockups_THOTH_GCP/00_THOTH_GCP_COLLECTIONS/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From ☁️ Mockups Multicloud | Source: `Project_Documentations/19_Mockups_THOTH_GCP/00_THOTH_GCP_COLLECTIONS/README.md`*

---

# 🐏 AMON - GCP THOTH MongoDB Collections

## Overview

Este diretório contém as collections MongoDB para o scanner GCP THOTH (AMON).

## Collections

| Collection | Descrição | Documentos |
|------------|-----------|------------|
| `gcp_categories` | 24 categorias de serviços GCP | 24 |
| `gcp_services` | Todos os serviços GCP mapeados | 328 |
| `gcp_scanner_config` | Configuração de scan por serviço | 328 |

## Estrutura dos Documentos

### gcp_categories
```json
{
    "_id": "gcp_cat_01",
    "category_id": "01",
    "category_name": "Compute",
    "service_count": 17,
    "cloud_provider": "GCP",
    "scanner_name": "AMON"
}
```

### gcp_services
```json
{
    "_id": "gcp_svc_01_compute",
    "service_name": "compute",
    "category_id": "01",
    "category_name": "Compute",
    "implementation_status": "mockup",
    "scanner_enabled": false
}
```

### gcp_scanner_config
```json
{
    "_id": "gcp_cfg_compute",
    "service_name": "compute",
    "enabled": false,
    "scan_schedule": "0 2 * * *",
    "regions": ["us-central1", "us-east1", "europe-west1"],
    "severity_threshold": "MEDIUM"
}
```

## Import

```bash
# Usando o script de import
./import_to_mongodb.sh

# Ou manualmente
mongoimport --db guardian_gcp --collection gcp_services --file gcp_services.json --jsonArray
```

## Queries Úteis

```javascript
// Listar todas as categorias
db.gcp_categories.find().sort({ category_id: 1 })

// Contar serviços por categoria
db.gcp_services.aggregate([
    { $group: { _id: "$category_name", count: { $sum: 1 } } },
    { $sort: { count: -1 } }
])

// Serviços de segurança
db.gcp_services.find({ category_name: "Security" })

// Scanners habilitados
db.gcp_scanner_config.find({ enabled: true })
```
