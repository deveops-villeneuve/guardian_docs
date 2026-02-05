---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_f1d458_README"
original_path: "Project_Documentations/03_Testing/00_unit/src/guardian_agent/ai_agent/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/src/guardian_agent/ai_agent/README.md`*

---

# 🧠 AI Agent - Unit Tests

> Caminho: `tests/unit/src/guardian_agent/ai_agent/`

## 📊 Módulos Testados

### 1. Arbitration
Resolução de conflitos entre fontes de remediação.

| Arquivo | Função |
|---------|--------|
| `test_conflict_arbiter.py` | Policy A/B arbitration |

### 2. Auto Remediation
Engine de remediação automática.

| Arquivo | Função |
|---------|--------|
| `test_auto_remediation.py` | Regras de remediação |
| `test_auto_remediation_engine.py` | Engine principal |

### 3. Cells (Matrix Architecture)
Controladores de células para Phase 4.

| Subpasta | Arquivos | Descrição |
|----------|----------|-----------|
| `data/` | `test_data_cell_controller.py` | S3, KMS, Secrets |
| `execution/` | `test_shadow_executor.py` | Sandbox execution |
| `identity/` | 4 arquivos | IAM, STS, Break-Glass |
| `network/` | `test_network_cell_controller.py` | VPC, SG, WAF |

### 4. Data Pipeline
Pipeline de processamento de dados.

| Arquivo | Função |
|---------|--------|
| `test_data_pipeline.py` | ETL e transformações |

### 5. Fast Path
Detecção rápida de ameaças MITRE.

| Arquivo | Função |
|---------|--------|
| `test_fast_path_detector.py` | Detecção <100ms |

### 6. Memory
Sistema de memória episódica.

| Arquivo | Função |
|---------|--------|
| `test_episodic_memory.py` | Armazenamento de eventos |
| `test_memory_consolidator.py` | Consolidação de memória |

### 7. Models (ML)
Modelos de Machine Learning.

| Arquivo | Descrição |
|---------|-----------|
| `test_anomaly_detector.py` | Detecção de anomalias |
| `test_advanced_correlation_*.py` | Correlação avançada (3 arquivos) |
| `test_calculator_*.py` | Calculadoras de score (4 arquivos) |
| `test_correlator_*.py` | Correlator core (4 arquivos) |
| `test_predictive_*.py` | Modelos preditivos (3 arquivos) |

### 8. Remediation
Prevenção de rollback e ações preventivas.

| Arquivo | Função |
|---------|--------|
| `test_preventive_rollback.py` | Prevenção de rollback |

### 9. Workers
Background workers para ML.

| Arquivo | Função |
|---------|--------|
| `test_ml_background_workers.py` | Workers de treinamento |

---

## 🧪 Executar

```bash
pytest tests/unit/src/guardian_agent/ai_agent/ -v
```

---

## 📈 Métricas

- **Total**: 33+ arquivos de teste
- **Cobertura**: ~75%
- **Target**: 85%
