---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_2e9c59_README"
original_path: "Project_Documentations/03_Testing/00_unit/src/guardian_agent/analyzer/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/src/guardian_agent/analyzer/README.md`*

---

# 📊 Analyzer - Unit Tests

> Caminho: `tests/unit/src/guardian_agent/analyzer/`

## 📊 Módulos Testados

O módulo `analyzer` contém calculadoras de compliance e fábricas de regras.

### Compliance (`compliance/`)

| Arquivo | Descrição |
|---------|-----------|
| `test_compliance_core_core.py` | Lógica principal do compliance |
| `test_compliance_core_helpers.py` | Funções auxiliares |
| `test_rules_factory_core.py` | Fábrica de regras principal |
| `test_rules_factory_helpers.py` | Helpers da fábrica |

### Calculator (Raiz)

| Arquivo | Descrição |
|---------|-----------|
| `test_compliance_calculator_core.py` | Calculadores de score |
| `test_compliance_calculator_helpers.py` | Funções auxiliares |

---

## 🔄 Fluxo de Teste

```mermaid
graph LR
    A[Finding] --> B[Rules Factory]
    B --> C[Compliance Core]
    C --> D[Calculator]
    D --> E[Score]
```

---

## 🧪 Executar

```bash
pytest tests/unit/src/guardian_agent/analyzer/ -v
```

---

## 📈 Métricas

- **Total**: 6 arquivos de teste
- **Cobertura**: ~70%
- **Target**: 80%
