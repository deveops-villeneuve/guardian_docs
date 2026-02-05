---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_89a67b_FUNCTIONAL_LAYERS"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/00_overview/FUNCTIONAL_LAYERS.md"
migration_date: "2026-01-31"
---

# Functional Layers

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/00_overview/FUNCTIONAL_LAYERS.md`*

---

# 📐 Functional Layers

> **Camadas Funcionais da Aplicação**

Este documento define as camadas funcionais do Guardian Agent e como elas se relacionam.

---

## 🏗️ Arquitetura em Camadas

```
┌─────────────────────────────────────────────────────────────┐
│                    GUARDIAN AGENT STACK                      │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌─────────────────────────────────────────────────────┐    │
│  │              PRESENTATION LAYER                      │    │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐             │    │
│  │  │ CLI (Go) │ │ API REST │ │ Web UI   │ │ MCP │     │    │
│  │  └──────────┘ └──────────┘ └──────────┘ └─────┘     │    │
│  └─────────────────────────────────────────────────────┘    │
│                           │                                  │
│                           ▼                                  │
│  ┌─────────────────────────────────────────────────────┐    │
│  │              ORCHESTRATION LAYER                     │    │
│  │  ┌──────────────────────────────────────────────┐   │    │
│  │  │             ScanOrchestrator                  │   │    │
│  │  └──────────────────────────────────────────────┘   │    │
│  └─────────────────────────────────────────────────────┘    │
│                           │                                  │
│                           ▼                                  │
│  ┌─────────────────────────────────────────────────────┐    │
│  │               BUSINESS LOGIC LAYER                   │    │
│  │  ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐        │    │
│  │  │Scanner │ │Analyzer│ │AI Agent│ │Remediat│        │    │
│  │  └────────┘ └────────┘ └────────┘ └────────┘        │    │
│  └─────────────────────────────────────────────────────┘    │
│                           │                                  │
│                           ▼                                  │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                 DATA ACCESS LAYER                    │    │
│  │  ┌────────────┐ ┌────────────┐ ┌────────────┐       │    │
│  │  │ DBManager  │ │SchemaCache │ │ ConfigMgr  │       │    │
│  │  └────────────┘ └────────────┘ └────────────┘       │    │
│  └─────────────────────────────────────────────────────┘    │
│                           │                                  │
│                           ▼                                  │
│  ┌─────────────────────────────────────────────────────┐    │
│  │               EXTERNAL SERVICES LAYER                │    │
│  │  ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐       │    │
│  │  │ AWS  │ │MongoDB│ │Redis │ │Telegram│ │Vault│     │    │
│  │  └──────┘ └──────┘ └──────┘ └──────┘ └──────┘       │    │
│  └─────────────────────────────────────────────────────┘    │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 📋 Detalhamento por Camada

### Layer 1: Presentation (Interface)

| Componente | Localização | Protocolo |
|------------|-------------|-----------|
| **Guardian CLI (Go)** | `src/guardian_cli_go/` | Terminal |
| **Guardian CLI (Python)** | `src/cli/` | Terminal |
| **FastAPI REST** | `src/api/` | HTTP/REST |
| **Web Dashboard** | `src/web/` | HTTP/HTML |
| **MCP Protocol** | `src/mcp/` | gRPC/MCP |
| **Telegram Bot** | `src/bot/` | Telegram API |

---

### Layer 2: Orchestration (Coordenação)

| Componente | Localização | Responsabilidade |
|------------|-------------|-----------------|
| **ScanOrchestrator** | `orchestrator.py` | Coordena fluxo de scan |
| **DecreeManager** | `decree_manager.py` | Gerencia decretos |
| **RetryHandler** | `retry_handler.py` | Gerencia retentativas |

---

### Layer 3: Business Logic (Lógica de Negócio)

| Componente | Localização | Responsabilidade |
|------------|-------------|-----------------|
| **Scanner** | `scanner/` | Coleta recursos AWS |
| **Analyzer** | `analyzer/` | Análise de compliance |
| **AI Agent** | `ai_agent/` | Inteligência artificial |
| **Analytics** | `analytics/` | Métricas e relatórios |

---

### Layer 4: Data Access (Acesso a Dados)

| Componente | Localização | Responsabilidade |
|------------|-------------|-----------------|
| **DBManager** | `db_manager.py` | MongoDB CRUD |
| **SchemaCache** | `schema_cache.py` | Cache de schemas |
| **SchemaValidator** | `schema_validator.py` | Validação |
| **ConfigManager** | `config/` | Configurações |

---

### Layer 5: External Services (Serviços Externos)

| Serviço | Uso | Protocolo |
|---------|-----|-----------|
| **AWS** | Scan de recursos | boto3/botocore |
| **MongoDB** | Persistência | pymongo |
| **Redis** | Cache | redis-py |
| **Telegram** | Notificações | Bot API |
| **Vault** | Secrets | HTTP API |

---

## 🔄 Fluxo entre Camadas

```mermaid
sequenceDiagram
    participant CLI as CLI/API
    participant ORCH as Orchestrator
    participant BL as Business Logic
    participant DA as Data Access
    participant EXT as External

    CLI->>ORCH: scan --all
    ORCH->>BL: scanner.scan_all()
    BL->>EXT: boto3.client('ec2')
    EXT-->>BL: EC2 instances
    BL->>DA: db.save(instances)
    DA->>EXT: MongoDB insert
    EXT-->>DA: OK
    DA-->>BL: OK
    BL-->>ORCH: ScanResult
    ORCH-->>CLI: Report
```

---

## 📊 Métricas por Camada

| Camada | Arquivos | LOC | Complexidade |
|--------|----------|-----|--------------|
| **Presentation** | 50+ | 5K | Média |
| **Orchestration** | 3 | 800 | Alta |
| **Business Logic** | 820+ | 100K+ | Alta |
| **Data Access** | 10 | 2K | Média |
| **External** | N/A | N/A | N/A |

---

## 🔗 Referências

- `APPLICATION_EGO.md`
- `NEURAL_NETWORK_ARCHITECTURE.md`
- `MICROSERVICES_ARCHITECTURE.md`

---

*Atualizado: 2026-01-02 | Release 06*
