---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_e71b3a_README"
original_path: "Project_Documentations/03_Testing/00_unit/src/guardian_agent/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/src/guardian_agent/README.md`*

---

# 🤖 Guardian Agent - Unit Tests

> Caminho do Código: `tests/unit/src/guardian_agent/`

## 📊 Visão Geral

O módulo `guardian_agent` é o motor principal do sistema, contendo:
- **AI Agent**: Machine Learning, Anomaly Detection, Auto-Remediation
- **Scanner**: 17+ categorias de scanners AWS
- **Analyzer**: Calculadoras de Compliance

---

## 📂 Estrutura de Testes

```
tests/unit/src/guardian_agent/
├── ai_agent/                 # IA e ML
│   ├── arbitration/         # ConflictArbiter
│   ├── auto_remediation/    # Engine de Remediação
│   ├── cells/               # Matrix Cells (Identity, Network, Data, Execution)
│   ├── data_pipeline/       # Pipeline de Dados
│   ├── fast_path/           # FastPathDetector
│   ├── memory/              # Episodic Memory
│   ├── models/              # Anomaly, Correlation, Predictive
│   ├── remediation/         # Rollback Prevention
│   └── workers/             # Background Workers
├── scanner/                  # Scanners AWS
│   ├── analytics/           # Athena, Glue, Kafka
│   ├── compute/             # EC2, Lambda, ECS
│   ├── database/            # RDS, DynamoDB
│   ├── developer_tools/     # CodeBuild, CodePipeline
│   ├── gen_ai/              # Bedrock, SageMaker
│   ├── management/          # CloudWatch, Config
│   ├── network/             # VPC, Route53
│   ├── security/            # IAM, KMS, GuardDuty
│   └── storage/             # S3, EBS, EFS
├── analyzer/                 # Análise de Compliance
│   └── compliance/          # Rules Factory, Calculator
└── utils/                    # Utilitários
```

---

## 📋 Principais Arquivos de Teste

### AI Agent

| Arquivo | Descrição | Linhas |
|---------|-----------|--------|
| `test_auto_remediation_engine.py` | Engine de remediação automática | ~200 |
| `test_anomaly_detector.py` | Detector de anomalias ML | ~150 |
| `test_cell_controller.py` | Orquestrador de células | ~100 |
| `test_fast_path_detector.py` | Detecção MITRE <100ms | ~80 |
| `test_episodic_memory.py` | Memória episódica | ~120 |
| `test_conflict_arbiter.py` | Arbitragem de conflitos | ~90 |

### Scanner

| Categoria | Arquivos | Cobertura |
|-----------|----------|-----------|
| compute | 8+ | ~80% |
| security | 6+ | ~75% |
| storage | 5+ | ~75% |
| database | 4+ | ~70% |
| network | 4+ | ~65% |
| analytics | 10+ | ~60% |
| developer_tools | 3+ | ~70% |
| gen_ai | 2+ | ~65% |

### Analyzer

| Arquivo | Descrição |
|---------|-----------|
| `test_compliance_core_core.py` | Core do calculador |
| `test_compliance_core_helpers.py` | Helpers |
| `test_rules_factory_core.py` | Fábrica de regras |

---

## 🧪 Executar Testes

```bash
# Todos os testes do guardian_agent
pytest tests/unit/src/guardian_agent/ -v

# Apenas AI Agent
pytest tests/unit/src/guardian_agent/ai_agent/ -v

# Apenas Scanners
pytest tests/unit/src/guardian_agent/scanner/ -v

# Com cobertura
pytest tests/unit/src/guardian_agent/ --cov=src/guardian_agent --cov-report=html
```

---

## 📈 Métricas

- **Total de Testes**: 81+
- **Cobertura Atual**: ~75%
- **Target**: 85%

---

## 🎭 Estratégias de Mock Utilizadas

| Mock | Uso | Documentação |
|------|-----|--------------|
| **🦅 Osiris** | AWS responses para Scanners | `Mocks/osiris/` |
| **🏛️ Isis** | SessionManager redirection | `Mocks/isis/` |
| **🔮 Matrix** | Cell Controllers, Chaos | `Mocks/matrix/` |

---

> Ver também: [ai_agent/](./ai_agent/) | [scanner/](./scanner/) | [analyzer/](./analyzer/)
