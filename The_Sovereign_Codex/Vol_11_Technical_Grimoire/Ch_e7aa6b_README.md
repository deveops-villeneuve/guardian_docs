---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_e7aa6b_README"
original_path: "Project_Documentations/04_Architecture/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/README.md`*

---

# 🏛️ Architecture Documentation

> **Virtuous Circle**: This architecture is the "Map" (Column 03). Ensure any changes here are reflected in Code (`src`), Tests (`02`), and Schemas (`12`). See `AI_CONSCIOUSNESS.md`.

> Guardian Agent Enterprise - Documentação de Arquitetura Completa

## Estrutura

```
03_Architecture/
├── README.md              # Este índice
├── api/                   # API e Backend
├── cli/                   # Guardian CLI Go
├── core/                  # Componentes principais
├── data/                  # Estrutura de dados
├── infrastructure/        # Infraestrutura e CI/CD
├── demo-tier/             # Matrix Demo
└── legacy/                # Arquivados
```

---

## CLI - Guardian CLI Go

| Documento | Descrição |
|-----------|-----------|
| `GUARDIAN_CLI_GO.md` | Arquitetura completa, 12 comandos, Device Flow |

**412+ scanners** | 29 categorias | Cross-platform

---

## API & Backend

| Documento | Descrição |
|-----------|-----------|
| `API_ENDPOINTS.md` | 16+ endpoints REST |
| `BACKEND_SERVICES.md` | Serviços, scanners, AI |

---

## Core Components

| Documento | Descrição |
|-----------|-----------|
| `FEATURE_FLAGS.md` | Entitlements por Tier |
| `SCANNER_ARCHITECTURE.md` | Scanners AWS |
| `AI_AGENT_ARCHITECTURE_GUIDE.md` | IA/ML |
| `MCP_ARCHITECTURE_GUIDE.md` | MCP Server |
| `API_ARCHITECTURE_GUIDE.md` | FastAPI |

---

## Data Models

| Documento | Descrição |
|-----------|-----------|
| `DATA_MODELS.md` | Collections e schemas |
| `MONGODB_SCHEMAS.md` | JSON Schemas validação |

**Collections:** users, scans, findings, resources, organizations

---

## Infrastructure

 | Documento | Descrição |
 |-----------|-----------|
-| `CONTAINER_ARCHITECTURE.md` | Containers |
-| `WORKFLOW_CI_CD.md` | CI/CD |
-| `ORGANIZATIONS_ARCHITECTURE.md` | Multi-account |
+| `K3S_HYBRID_ARCHITECTURE.md` | **NEW**: K3s + FinOps Hybrid Node |
+| `CONTAINER_ARCHITECTURE.md` | Container Standards |
+| `WORKFLOW_CI_CD.md` | CI/CD Pipelines |
 | `SCALABLE_ARCHITECTURE_GUIDE.md` | Escalabilidade |
-| `EC2_ARCHITECTURE_DIAGRAMS.md` | EC2 |

 ---

## Demo Tier (Matrix)

 | Documento | Descrição |
 |-----------|-----------|
 | `MATRIX_ARCHITECTURE.md` | Simulação completa |

 ---

## FinOps & Monitoring (New)

 | Componente | Descrição |
 |------------|-----------|
 | **Telegram Bot** | Feature Flag Controller (`src/bot`) |
 | **Notification Handler** | SNS Webhook Receiver (`api/services`) |
 | **Burn Rate Alarms** | CloudWatch Cost Anomaly Detection |

 ---

## Legacy

 Documentos arquivados em `legacy/`

 ---

 *Última atualização: 2025-12-30 | Release 05 (K3s + FinOps)*
