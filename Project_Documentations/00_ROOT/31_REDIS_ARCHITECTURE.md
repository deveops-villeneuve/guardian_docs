# 🔴 Redis Architecture - Guardian Agent Enterprise

> **Versão**: 6.0 | **Data**: 2026-02-04 | **Status**: ✅ Documentado | **Issue**: #413

---

## 📋 Visão Geral

O Redis é usado no Guardian Agent para **caching**, **pub/sub em tempo real**, e **event streaming** via Redis Streams.

```text
┌─────────────────────────────────────────────────────────────────────┐
│                    Redis Architecture                                │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│   ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐ │
│   │    Caching      │    │   Event         │    │   Sessions      │ │
│   │    Layer        │    │   Streaming     │    │   & Tokens      │ │
│   └────────┬────────┘    └────────┬────────┘    └────────┬────────┘ │
│            │                      │                      │          │
│            └──────────────────────┼──────────────────────┘          │
│                                   ▼                                  │
│   ┌─────────────────────────────────────────────────────────────┐   │
│   │              Redis Server (192.168.1.11:6379)                │   │
│   └─────────────────────────────────────────────────────────────┘   │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 🔧 Conexão

```python
# Padrão de Conexão
REDIS_URL = os.getenv("REDIS_URL", "redis://localhost:6379/0")
```

| Ambiente | URL |
|----------|-----|
| Development | `redis://localhost:6379/0` |
| Staging | `redis://192.168.1.11:6379/0` |
| Production | Via Vault (`secret/guardian/redis`) |

---

## 📊 Streams (Event Streaming)

### Streams Definidos

| Stream Name | Propósito | Max Length |
|-------------|-----------|------------|
| `guardian:security-events` | Eventos de segurança em tempo real | 10,000 |
| `guardian:correlations` | Correlação de ameaças | 10,000 |
| `guardian:actions` | Ações de remediação | 10,000 |
| `guardian:audit` | Logs de auditoria | 10,000 |

### Estrutura de Evento

```javascript
{
  "id": "EVT-ABC12345",
  "type": "security.finding.created",
  "timestamp": "2026-01-31T17:00:00.000Z",
  "data": {
    "finding_id": "GUARD-2026-001234",
    "severity": "HIGH",
    "resource_id": "i-1234567890abcdef0",
    "account_id": "123456789012"
  }
}
```

### Tipos de Eventos

| Event Type | Descrição |
|------------|-----------|
| `security.finding.created` | Novo finding de segurança |
| `security.finding.resolved` | Finding resolvido |
| `scan.started` | Scan iniciado |
| `scan.completed` | Scan finalizado |
| `correlation.match` | Correlação de ameaça detectada |
| `action.triggered` | Ação automática disparada |
| `action.completed` | Ação finalizada |

---

## 🔄 Consumer Groups

### Arquitetura

```text
Stream: guardian:security-events
    │
    ├── Consumer Group: guardian-consumers
    │       ├── consumer-abc123 (Worker 1)
    │       ├── consumer-def456 (Worker 2)
    │       └── consumer-ghi789 (Worker 3)
    │
    └── Consumer Group: soc-processors
            ├── soc-worker-1
            └── soc-worker-2
```

### Configuração

```python
@dataclass
class StreamConfig:
    stream_name: str
    consumer_group: str = "guardian-consumers"
    consumer_name: str | None = None  # Auto-generated
    max_len: int = 10000
    block_ms: int = 5000
```

---

## 🗄️ Cache Keys

### Naming Convention

```text
guardian:{domain}:{entity}:{id}
```

### Keys Utilizadas

| Pattern | Uso | TTL |
|---------|-----|-----|
| `guardian:scan:status:{scan_id}` | Status do scan | 1 hora |
| `guardian:finding:count:{account_id}` | Contagem de findings | 5 min |
| `guardian:cve:{cve_id}` | Cache de CVE details | 24 horas |
| `guardian:session:{token}` | Sessão de usuário | 8 horas |
| `guardian:rate:{ip}` | Rate limiting | 1 min |
| `guardian:cache:compliance:{account_id}` | Compliance summary | 15 min |

### TTL Policies

| Categoria | TTL Default | Configurável |
|-----------|-------------|--------------|
| Sessions | 8 horas | Sim |
| CVE Cache | 24 horas | Sim |
| Scan Status | 1 hora | Não |
| Rate Limit | 60 segundos | Sim |
| Compliance Cache | 15 minutos | Sim |

---

## 📡 Pub/Sub Channels

### Channels Definidos

| Channel | Propósito |
|---------|-----------|
| `guardian:alerts` | Alertas em tempo real |
| `guardian:soc:events` | Eventos SOC para Panopticon |
| `guardian:matrix:pulse` | Heartbeat do sistema Matrix |

### Pub/Sub vs Streams

| Característica | Pub/Sub | Streams |
|----------------|---------|---------|
| Persistência | ❌ Não | ✅ Sim |
| Replay | ❌ Não | ✅ Sim |
| Consumer Groups | ❌ Não | ✅ Sim |
| At-most-once | ✅ Sim | ❌ Não |
| Uso | Alertas | Eventos críticos |

---

## 🏗️ Classes de Implementação

### EventPublisher

```python
class EventPublisher:
    """
    Publishes events to Redis Streams.
    
    Supports:
    - Multiple streams
    - JSON serialization
    - Automatic trimming
    """
    
    async def publish(
        self, 
        stream: str, 
        event_type: str, 
        data: dict, 
        max_len: int = 10000
    ) -> str | None:
        """Publish event to stream."""
        
    async def publish_batch(
        self, 
        stream: str, 
        events: list[tuple[str, dict]]
    ) -> list[str]:
        """Publish multiple events."""
```

### EventConsumer

```python
class EventConsumer:
    """
    Consumes events from Redis Streams.
    
    Supports:
    - Consumer groups
    - Acknowledgment
    - Dead letter queue
    """
    
    def on(self, event_type: str, handler: Callable) -> None:
        """Register handler for event type."""
        
    async def consume(self, count: int = 10) -> list[dict]:
        """Consume events from stream."""
        
    async def run(self) -> None:
        """Run consumer loop."""
```

---

## 📁 Arquivos de Implementação

| Arquivo | Função | Linhas |
|---------|--------|--------|
| `ai_agent/cells/streaming/redis_streams.py` | Event Streaming | 299 |

---

## 🔧 Uso

### Publisher

```python
from guardian_agent.ai_agent.cells.streaming.redis_streams import (
    get_event_publisher,
    STREAM_SECURITY_EVENTS
)

publisher = get_event_publisher()
await publisher.connect()

await publisher.publish(
    STREAM_SECURITY_EVENTS,
    "security.finding.created",
    {
        "finding_id": "GUARD-2026-001234",
        "severity": "HIGH"
    }
)
```

### Consumer

```python
from guardian_agent.ai_agent.cells.streaming.redis_streams import (
    get_event_consumer,
    STREAM_SECURITY_EVENTS
)

consumer = get_event_consumer(STREAM_SECURITY_EVENTS)
await consumer.connect()

@consumer.on("security.finding.created")
async def handle_finding(event):
    print(f"New finding: {event['data']}")

await consumer.run()
```

---

## 📈 Monitoramento

### Comandos Redis

```bash
# Ver streams
redis-cli XINFO STREAM guardian:security-events

# Ver consumer groups
redis-cli XINFO GROUPS guardian:security-events

# Ver pending messages
redis-cli XPENDING guardian:security-events guardian-consumers

# Tamanho da stream
redis-cli XLEN guardian:security-events
```

### Métricas

| Métrica | Comando |
|---------|---------|
| Memory usage | `INFO memory` |
| Connected clients | `INFO clients` |
| Stream length | `XLEN {stream}` |
| Pending messages | `XPENDING {stream} {group}` |

---

## ✅ Checklist de Compliance

- [x] Streams documentadas
- [x] Keys naming convention
- [x] TTL policies definidas
- [x] Consumer groups
- [x] Pub/Sub channels
- [x] Monitoramento

---

**G.'.A.'.D.'.U.** | Rule 24

*Ref: Issue #413 | 2026-02-04 - Verified*
