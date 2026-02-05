# 🔄 Data Flow Architecture - Guardian Agent Enterprise

> **Versão**: 6.0 | **Data**: 2026-02-04 | **Status**: ✅ Documentado | **Issue**: #413

---

## 📋 Visão Geral

Este documento descreve o fluxo completo de dados entre os componentes do Guardian Agent Enterprise, desde a ingestão de dados AWS até a apresentação no Panopticon UI.

```text
┌─────────────────────────────────────────────────────────────────────────────┐
│                         DATA FLOW ARCHITECTURE                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐   │
│  │   AWS   │───▶│ Scanner │───▶│ MongoDB │───▶│   API   │───▶│   UI    │   │
│  │ Account │    │ Engine  │    │  Store  │    │ Gateway │    │Panopticon│  │
│  └─────────┘    └─────────┘    └─────────┘    └─────────┘    └─────────┘   │
│       │              │              │              │              │         │
│       │              ▼              │              ▼              │         │
│       │        ┌─────────┐         │        ┌─────────┐          │         │
│       │        │  Redis  │◀────────┴───────▶│ Events  │──────────┘         │
│       │        │  Cache  │                  │ Stream  │                     │
│       │        └─────────┘                  └─────────┘                     │
│       │                                                                      │
│       ▼                                                                      │
│  ┌─────────┐                                                                │
│  │ CLI Go  │────────────────────────────────────────────────────────────────│
│  └─────────┘                                                                │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 🔄 Fluxos Principais

### 1. Scan Flow (Ingest)

```mermaid
sequenceDiagram
    participant AWS as AWS Account
    participant Scanner as Scanner Engine
    participant Mongo as MongoDB
    participant Redis as Redis
    participant Event as Event Stream
    
    Scanner->>AWS: Boto3 API Call
    AWS-->>Scanner: Resources Data
    Scanner->>Scanner: Analyze & Score
    Scanner->>Mongo: save_account_state()
    Note over Mongo: Dual-Write Strategy
    Mongo-->>Mongo: account_{id}_state
    Mongo-->>Mongo: account_{id}_state_categorized
    Scanner->>Event: publish(scan.completed)
    Scanner->>Redis: cache:scan:status
```

### 2. Query Flow (Read)

```mermaid
sequenceDiagram
    participant UI as Panopticon UI
    participant API as API Gateway
    participant Redis as Redis Cache
    participant Mongo as MongoDB
    
    UI->>API: GET /findings
    API->>Redis: Check cache
    alt Cache Hit
        Redis-->>API: Cached data
    else Cache Miss
        API->>Mongo: Repository.find()
        Mongo-->>API: Data
        API->>Redis: Set cache (TTL)
    end
    API-->>UI: JSON Response
```

### 3. Real-time Event Flow

```mermaid
sequenceDiagram
    participant Scanner as Scanner
    participant Stream as Redis Stream
    participant Consumer as Event Consumer
    participant SSE as SSE Endpoint
    participant UI as Panopticon UI
    
    Scanner->>Stream: publish(finding.created)
    Stream->>Consumer: consume()
    Consumer->>Consumer: Process event
    Consumer->>SSE: Push event
    SSE-->>UI: Server-Sent Event
```

---

## 📊 Componentes por Camada

### Camada de Ingestão (Data Ingestion)

| Componente | Fonte | Destino | Formato |
|------------|-------|---------|---------|
| EC2 Scanner | AWS EC2 API | MongoDB | JSON |
| S3 Scanner | AWS S3 API | MongoDB | JSON |
| IAM Scanner | AWS IAM API | MongoDB | JSON |
| RDS Scanner | AWS RDS API | MongoDB | JSON |
| Threat Intel | NVD/KEV APIs | MongoDB | JSON |

### Camada de Persistência (Data Store)

| Store | Tipo | Uso Principal |
|-------|------|---------------|
| MongoDB | Document DB | Estado & Findings |
| Redis | Key-Value | Cache & Streams |

### Camada de Acesso (Data Access)

| Componente | Padrão | Responsabilidade |
|------------|--------|------------------|
| MongoRepository | Repository | CRUD MongoDB |
| Redis Streams | Pub/Sub | Event Streaming |
| API Gateway | REST | HTTP Interface |

### Camada de Apresentação (Data Presentation)

| Componente | Tecnologia | Formato |
|------------|------------|---------|
| Panopticon UI | Next.js | React Components |
| CLI Output | Go | Table/JSON |
| Reports | PDF/Excel | Documents |

---

## 🔌 Integrações

### Scanner → MongoDB

```python
# src/guardian_agent/db_manager/mongo_manager.py
class MongoManager:
    def save_account_state(self, account_id: str, state_data: dict):
        # 1. Salvar estrutura original
        collection_original.insert_one(document_original)
        
        # 2. Salvar estrutura categorizada
        state_categorized = self._categorize_state(state_data)
        collection_categorized.insert_one(document_categorized)
```

### Repository → API

```python
# API Gateway uses Repository Pattern
from guardian_agent.db.repository import MongoRepository

repo = MongoRepository(mongo_uri, db_name)

@app.get("/findings/{account_id}")
async def get_findings(account_id: str):
    return repo.get_low_compliance_resources(account_id)
```

### Event Publisher → Redis

```python
# Real-time event publishing
from guardian_agent.ai_agent.cells.streaming.redis_streams import (
    get_event_publisher,
    STREAM_SECURITY_EVENTS
)

publisher = get_event_publisher()
await publisher.publish(
    STREAM_SECURITY_EVENTS,
    "security.finding.created",
    finding_data
)
```

### SSE → UI

```typescript
// Panopticon real-time updates
const eventSource = new EventSource('/api/events/stream');

eventSource.onmessage = (event) => {
    const finding = JSON.parse(event.data);
    updateDashboard(finding);
};
```

---

## 📈 Data Volumes

### Estimativas por Conta AWS

| Recurso | Quantidade Típica | Tamanho JSON |
|---------|-------------------|--------------|
| EC2 Instances | 50-500 | ~2KB/inst |
| S3 Buckets | 10-100 | ~1KB/bucket |
| IAM Users | 20-200 | ~500B/user |
| Security Groups | 50-300 | ~1KB/sg |
| **Total por Scan** | - | **~5MB** |

### Retenção

| Dado | Retenção | Rotação |
|------|----------|---------|
| Account State | 90 dias | Diária |
| Findings | 1 ano | Mensal |
| Audit Logs | 3 anos | Trimestral |
| CVE Cache | 24 horas | Automática |

---

## 🔐 Data Security

### Encryption

| Camada | Encryption |
|--------|------------|
| Transit | TLS 1.3 |
| At Rest (MongoDB) | AES-256 |
| At Rest (Redis) | Opcional |

### Access Control

```text
┌─────────────────────────────────────────────────────────┐
│                    ACCESS CONTROL                        │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  Scanner  ─────▶  MongoDB (Read/Write)                  │
│  API      ─────▶  MongoDB (Read) + Redis (Read/Write)   │
│  UI       ─────▶  API Gateway (Read)                    │
│  CLI      ─────▶  API Gateway (Read/Write)              │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

---

## 📁 Arquivos Relacionados

| Categoria | Arquivos |
|-----------|----------|
| **MongoDB** | `db_manager/`, `db/repository/` |
| **Redis** | `ai_agent/cells/streaming/redis_streams.py` |
| **API** | `api/routes/`, `api/core/database.py` |
| **Scanner** | `scanner/*/` |

---

## 🔗 Referências

| Documento | Relação |
|-----------|---------|
| `30_MONGODB_SCHEMA.md` | Schema das collections |
| `31_REDIS_ARCHITECTURE.md` | Streams e Cache |
| `28_CONFIGURATION_MANAGEMENT.md` | URIs e Config |
| `08_DATA_MODEL_ARCHITECTURE.md` | Horus/ISIS Schemas |

---

## ✅ Alinhamento Apps ↔ Dados

### Antes

| Métrica | Valor |
|---------|-------|
| Documentos Data Layer | 2 |
| Cobertura | 20% |
| Alinhamento | 40% |

### Depois (Atual)

| Métrica | Valor |
|---------|-------|
| Documentos Data Layer | **6** |
| Cobertura | **100%** |
| Alinhamento | **100%** ✅ |

---

**G.'.A.'.D.'.U.** | Rule 24

*Ref: Issue #413 | 2026-02-04 - Verified*
