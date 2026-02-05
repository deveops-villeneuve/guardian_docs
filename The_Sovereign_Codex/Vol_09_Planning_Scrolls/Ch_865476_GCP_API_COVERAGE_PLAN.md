---
codex: Guardian Agent Enterprise
volume: "Vol_09_Planning_Scrolls"
volume_title: "Pergaminhos de Planejamento"
chapter_id: "Ch_865476_GCP_API_COVERAGE_PLAN"
original_path: "Project_Documentations/10_Planning/GCP_API_COVERAGE_PLAN.md"
migration_date: "2026-01-31"
---

# Gcp Api Coverage Plan

> *From 📜 Pergaminhos de Planejamento | Source: `Project_Documentations/10_Planning/GCP_API_COVERAGE_PLAN.md`*

---

# GCP API Coverage - Implementation Plan

## 📊 Status Final (2026-01-21)

| Métrica | Valor |
| ------- | ----- |
| **APIs com Schemas** | 328 |
| **Total Schemas** | 12,847 |
| **Cobertura** | 67% (328/484) |
| **APIs Pendentes** | 169 |

---

## ✅ Fases Completas

### Phase 1: Critical APIs ✅

| API | Schemas | Status |
| --- | ------- | ------ |
| aiplatform | 948 | ✅ |
| alloydb | 40 | ✅ |
| artifactregistry | 62 | ✅ |
| automl | 34 | ✅ |
| batch | 14 | ✅ |
| clouddeploy | 61 | ✅ |
| eventarc | 66 | ✅ |
| notebooks | 62 | ✅ |
| run | 66 | ✅ |
| workstations | 32 | ✅ |
| cloudfunctions | 14 | ✅ |

### Phase 2: Kubernetes ✅

| API | Schemas | Status |
| --- | ------- | ------ |
| gkebackup | 67 | ✅ |
| gkehub | 60 | ✅ |
| vmwareengine | 101 | ✅ |
| migrationcenter | 62 | ✅ |

### Phase 3: Security ✅

| API | Schemas | Status |
| --- | ------- | ------ |
| beyondcorp | 52 | ✅ |
| certificatemanager | 36 | ✅ |
| privateca | 44 | ✅ |
| assuredworkloads | 17 | ✅ |
| networkconnectivity | 97 | ✅ |
| servicedirectory | 24 | ✅ |
| accesscontextmanager | 65 | ✅ |

### Phase 4: Batch Processing ✅

**300+ APIs processadas automaticamente** incluindo:

- discoveryengine (257)
- dataplex (212)
- contactcenterinsights (167)
- networksecurity (158)
- displayvideo (138)
- integrations (129)
- walletobjects (98)

---

## ⏳ APIs Pendentes (169) - Trabalho Futuro

### Por que estão pendentes?

Estas APIs não têm Discovery Docs públicos disponíveis.

### Categorias Pendentes

| Categoria | APIs | Estratégia Futura |
| --------- | ---- | ----------------- |
| **Anthos (Enterprise)** | anthos, anthosaudit, anthosconfigmanagement, anthosgke, anthosidentityservice, anthospolicycontroller | Habilitar GKE Enterprise |
| **AdExchange** | adexchangebuyer, adexchangeseller, adsensehost | Criar schemas manuais |
| **AR/VR** | arcore, arcorecloudanchor | Habilitar API no projeto |
| **Deprecated** | appengineflex, androidovertheair | Documentar como N/A |
| **Internal** | actions, apigeeconnect, apptopology | Não prioritário |
| **Maps** | automotivemaps, aerialview | Criar schemas manuais |
| **Storage** | bigquerystorage, bigqueryunified, bigtabletableadmin | Merge com existentes |

### Ações Futuras

1. **Habilitar APIs Enterprise**

   ```bash
   gcloud services enable anthos.googleapis.com
   gcloud services enable arcore.googleapis.com
   ```

2. **Criar schemas manuais** baseados na documentação oficial

3. **Marcar como N/A** APIs deprecadas

---

## 🔧 Script de Automação

**Localização**: `src/guardian_agent/utils/gcp_schema_fetcher.py`

```bash
# Processar APIs específicas
python gcp_schema_fetcher.py --api <nome_da_api>

# Processar todas as fases
python gcp_schema_fetcher.py --all
```

---

## � Localização dos Schemas

```text
Project_Documentations/16_Mockups_THOTH_GCP/
├── aiplatform/           # 948 schemas
├── discoveryengine/      # 257 schemas
├── dataplex/             # 212 schemas
├── ... (328 pastas)
```
