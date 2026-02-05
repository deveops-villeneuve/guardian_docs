---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_5c6bca_ARCHITECTURE_OVERVIEW"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/00_overview/ARCHITECTURE_OVERVIEW.md"
migration_date: "2026-01-31"
---

# Architecture Overview

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/00_overview/ARCHITECTURE_OVERVIEW.md`*

---

# 🏛️ Application Architecture Overview

> **Visão Consolidada da Arquitetura de Aplicação do Guardian Agent Enterprise**
> **TOGAF Phase C - Application Architecture**

---

## 📖 Sumário Executivo

O Guardian Agent Enterprise é uma plataforma enterprise-grade de segurança e compliance AWS construída sobre conceitos de **identidade neural** (EGO) e **arquitetura em camadas**.

### Números Chave

| Métrica | Valor |
|---------|-------|
| **Versão** | 4.0.6 (Release 06) |
| **Scanner Cells** | 755 arquivos |
| **AI Agent Cells** | 55 componentes |
| **Horus Schemas** | 21,744 |
| **Microservices** | 17 containers |
| **Interfaces** | 3 (Web, CLI, Bot) |

---

## 🧠 1. Conceito EGO (Identidade)

O Guardian Agent possui uma **identidade neural** com 6 componentes funcionais que simulam um organismo:

| Componente | Analogia | Função | Localização |
|------------|----------|--------|-------------|
| 👁️ **Scanner** | Eyes | Percepção - vê recursos AWS | `scanner/` (755 arquivos) |
| 🧠 **Analyzer** | Brain | Pensamento - processa e analisa | `analyzer/compliance/` |
| ✋ **Remediation** | Hands | Ação - corrige problemas | `ai_agent/auto_remediation/` |
| 🎭 **Arbitration** | Judge | Decisão - resolve conflitos | `ai_agent/arbitration/` |
| 🔮 **Oracle** | Intuition | Previsão - antecipa problemas | `ai_agent/oracle/` |
| 🎼 **Orchestrator** | Nervous System | Coordenação - conecta tudo | `orchestrator.py` |

### Fluxo de Consciência

```
PERCEPÇÃO → COGNIÇÃO → AÇÃO
   │            │         │
Scanner → Analyzer → Remediation
           Oracle
         Arbitration
```

---

## 🕸️ 2. Arquitetura Neural (4 Camadas)

O processamento de dados segue um modelo de **rede neural** com 4 camadas:

### Camadas

| Camada | Neurônios | Função |
|--------|-----------|--------|
| **Input** | AWS, Azure, GCP, CLI, API | Coleta de dados brutos |
| **Hidden 1** | Scanner, Parser, Validator | Processamento inicial |
| **Hidden 2** | Compliance, Risk, Cost Engines | Análise especializada |
| **Hidden 3** | Oracle, Arbitrator, Priority | Tomada de decisão |
| **Output** | Report, Alert, Remediate, Learn | Ações e outputs |

### Dual Path Processing

| Path | Velocidade | Uso | Exemplo |
|------|------------|-----|---------|
| ⚡ **Fast Path** | <100ms | Ameaças conhecidas, pattern matching | "S3 público → Bloquear" |
| 🧠 **Slow Path** | 1-10s | Padrões desconhecidos, deep analysis | "Comportamento incomum → Investigar" |

---

## 🏗️ 3. Stack Funcional (5 Camadas)

A arquitetura técnica segue um modelo de **5 camadas funcionais**:

| # | Camada | Componentes | LOC Est. |
|---|--------|-------------|----------|
| 1 | **Presentation** | CLI (Go/Python), API REST, Web, MCP, Bot | 5K |
| 2 | **Orchestration** | ScanOrchestrator, DecreeManager, RetryHandler | 800 |
| 3 | **Business Logic** | Scanner, Analyzer, AI Agent, Analytics | 100K+ |
| 4 | **Data Access** | DBManager, SchemaCache, ConfigManager | 2K |
| 5 | **External** | AWS (boto3), MongoDB, Redis, Telegram, Vault | N/A |

---

## 🤖 4. AI Agent (3 Fases)

O componente de inteligência artificial evoluiu em 3 fases:

### Evolução

| Fase | Versão | Componentes | Status |
|------|--------|-------------|--------|
| **Phase 1: Foundation** | v3.5.4 | MLflow, Feature Store, Data Pipeline, Background Workers | ✅ |
| **Phase 2: Core Models** | v3.5.4 | AnomalyDetector, PredictiveCompliance, IntelligentCorrelator | ✅ |
| **Phase 3: Advanced** | v3.5.5 | GNN Correlation, Auto-Remediation, LLM Integration | ✅ |

### Auto-Remediation System

| Aspecto | Detalhes |
|---------|----------|
| **Ações Disponíveis** | 12 tipos (revoke_permissions, disable_user, remove_public_access, enable_encryption, etc.) |
| **Níveis de Risco** | LOW (auto), MEDIUM (auto+log), HIGH (aprovação), CRITICAL (aprovação+notificação) |
| **Limites de Segurança** | Máx 10 auto-remediações/hora |
| **Rollback** | Automático em caso de falhas |

### Attack Detection (GNN)

5 tipos de ataque detectados:

1. `PRIVILEGE_ESCALATION` - Escalação de privilégios
2. `DATA_EXFILTRATION` - Exfiltração de dados
3. `LATERAL_MOVEMENT` - Movimentação lateral
4. `PERSISTENCE` - Persistência de acesso
5. `DEFENSE_EVASION` - Evasão de defesas

---

## 🖥️ 5. Frontend (3 Interfaces)

O sistema possui 3 interfaces de usuário:

| Interface | Tech Stack | Componentes Principais |
|-----------|------------|------------------------|
| 🌐 **Web Dashboard** | Next.js 14, React 18, TailwindCSS, shadcn/ui | Pages, Widgets, Hooks, Services, Store |
| 💻 **CLI** | Go 1.21, Cobra, Viper, Bubble Tea, gRPC | Commands, UI Layer, Client, Auth |
| 🤖 **Telegram Bot** | Python, aiogram | Handlers, Keyboards, Messages, Notifier |

### Matriz de Componentes

| Camada | Web | CLI | Bot |
|--------|-----|-----|-----|
| **Entry** | App.tsx | main.go | main.py |
| **Routing** | React Router | Cobra | Dispatcher |
| **Pages/Cmds** | Pages/ | cmd/ | handlers/ |
| **Widgets** | widgets/ | lipgloss | messages/ |
| **Core UI** | ui/ | Bubble Tea | keyboards/ |
| **API Client** | services/ | client/ | services/ |
| **State** | Redux | Viper Config | Session |
| **Auth** | useAuth | device_flow | session |

---

## 🐳 6. Microservices Architecture

A arquitetura de containers consiste em **17 imagens**:

### Base Images (2)

| Image | Base | Tamanho | Propósito |
|-------|------|---------|-----------|
| `guardian-base-python` | python:3.11-slim | ~1.8 GB | Runtime Python CPU-only |
| `guardian-base-scanner` | guardian-base-python | ~2.0 GB | Framework de scanners |

### Service Containers (15)

| Categoria | Containers | Tamanho Médio |
|-----------|------------|---------------|
| **Core Services** | api, bot, finance, mcp, remediation, core | 350-500 MB |
| **AI Services** | anomaly, compliance, cost, ai-orchestrator | 300-700 MB |
| **Scanners** | infrastructure, security, specialized | 900 MB-1.2 GB |
| **Orchestration** | celery, flower | 200-250 MB |

### Métricas de Redução

| Métrica | Antes (Monolith) | Depois (Microservices) | Redução |
|---------|------------------|------------------------|---------|
| Tamanho médio | 2.68 GB | ~600 MB | 77% |
| Total registry | ~3.4 GB | ~8.1 GB | N/A (mais containers) |
| Overhead por deploy | 100% | ~15% | 85% |

---

## 🔌 7. API Architecture

### Estrutura de Endpoints

| Grupo | Pattern | Tipo | Propósito |
|-------|---------|------|-----------|
| **1. Scans** | `/v1/scans/*` | Async | Gerenciamento de jobs de varredura |
| **2. Resources** | `/v1/resources/aws/{service}/{type}/{id}` | Sync | Análise de recursos específicos |
| **3. Reports** | `/v1/findings/*`, `/v1/reports/*` | Sync | Inteligência e compliance |

### Authentication

```
Authorization: Bearer <jwt_token>
X-API-Key: <api_key>
```

### OpenAPI Specification

- **Versão**: OpenAPI 3.0.3
- **Localização**: `api/openapi.yaml`
- **Schemas principais**: ScanRequest, ScanResponse, Finding, ResourceAnalysis

---

## 🔗 8. Conexões Entre Documentos

```
APPLICATION_EGO.md
       │
       ├──→ NEURAL_NETWORK_ARCHITECTURE.md
       │            │
       │            └──→ FUNCTIONAL_LAYERS.md
       │                         │
       │                         └──→ MICROSERVICES_ARCHITECTURE.md
       │
       └──→ core/AI_AGENT_ARCHITECTURE_GUIDE.md
                    │
                    └──→ core/API_ARCHITECTURE_GUIDE.md

FRONTEND_EGO.md
       │
       ├──→ FRONTEND_ARCHITECTURE.md
       │            │
       │            └──→ cli/GUARDIAN_CLI_GO.md
       │
       └──→ UX_UI_EVOLUTION.md
                    │
                    └──→ UX_WIREFRAMES.md
```

---

## 📚 Referências

| Documento | Propósito |
|-----------|-----------|
| [ARCHITECTURE_MAP.md](./ARCHITECTURE_MAP.md) | Visualização interativa com diagramas Mermaid |
| [INDEX.md](./INDEX.md) | Navegação rápida por todos os documentos |
| [00_ROOT/09_TECH_STACK.md](../../../00_ROOT/09_TECH_STACK.md) | Stack tecnológico detalhado |
| [00_ROOT/08_DATA_MODEL_ARCHITECTURE.md](../../../00_ROOT/08_DATA_MODEL_ARCHITECTURE.md) | Modelo de dados Horus & ISIS |

---

*Atualizado: 2026-01-02 | Release 06*
