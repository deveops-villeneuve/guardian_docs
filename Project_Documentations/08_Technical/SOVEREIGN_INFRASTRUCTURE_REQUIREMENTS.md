# Guardian Sovereign Infrastructure Requirements

> **Data:** 2026-02-04 | **Sprint:** 51 | **Status:** ✅ Operacional

## Visão Geral

O Guardian Sovereign Pod é composto por **15 containers** que devem estar rodando para funcionalidade completa do sistema.

---

## Containers Críticos (Must Have)

### 1. Data Layer (Infraestrutura Base)

| Container | Imagem | Porta | Função | Crítico |
|-----------|--------|-------|--------|---------|
| `guardian-sovereign-redis` | `redis:7-alpine` | 6379 | Message broker (Celery) | ⚠️ **SIM** |
| `guardian-sovereign-mongodb` | `mongo:4.4` | 27017 | Persistência | ⚠️ **SIM** |

> **CAUTION:** MongoDB DEVE ser versão 4.4! Versões 5.0+ requerem CPU com suporte AVX que o servidor não possui.

#### Configuração MongoDB

```bash
# Usuário admin (init)
MONGO_INITDB_ROOT_USERNAME=guardian_admin
MONGO_INITDB_ROOT_PASSWORD=guardian_secret_2024

# Usuário API (precisa ser criado manualmente após start)
podman exec guardian-sovereign-mongodb mongo admin -u guardian_admin -p guardian_secret_2024 --eval '
db.getSiblingDB("guardian_db").createUser({
  user: "api_svc",
  pwd: "api_s3cr3t_v4_guardian",
  roles: [{ role: "readWrite", db: "guardian_db" }]
});
'
```

---

### 2. Core Application Layer

| Container | Imagem | Porta | Função | Crítico |
|-----------|--------|-------|--------|---------|
| `guardian-sovereign-api-gateway` | `guardian-api:v4.0` | 8000 | REST API principal | ⚠️ **SIM** |
| `guardian-sovereign-celery-worker` | `guardian-api:v4.0` | - | Execução async de scans | ⚠️ **SIM** |
| `guardian-sovereign-telegram-bot` | `guardian-telegram:v1.5` | - | Bot Telegram | ⚠️ **SIM** |

#### Dependências do API Gateway

- Redis (broker)
- MongoDB (storage)  
- LocalStack (ISIS scans)

---

### 3. ISIS/OSIRIS Layer (Scan Simulation)

| Container | Imagem | Porta | Função |
|-----------|--------|-------|--------|
| `guardian-sovereign-localstack` | `localstack:4.0` | 4566 | AWS mock (ISIS) |
| `guardian-sovereign-isis-api` | `guardian-isis-api:v1.0` | 8100 | ISIS REST API |

---

### 4. Supporting Services

| Container | Imagem | Porta | Função |
|-----------|--------|-------|--------|
| `guardian-sovereign-flower` | `guardian-api:v4.0` | 5555 | Monitor Celery UI |
| `guardian-sovereign-panopticon` | `guardian-panopticon:v1.0` | 8200 | Dashboard Web |
| `guardian-sovereign-mcp-bridge` | `guardian-mcp-jenkins:v2.13.0` | 3001 | Jenkins integration |
| `guardian-sovereign-ai-orchestrator` | `guardian-api:v4.0` | - | AI agents |
| `guardian-sovereign-sentinel-agent` | `guardian-agent:v4.0` | - | Defense automation |

---

### 5. Blockchain Layer (Opcional)

| Container | Imagem | Porta |
|-----------|--------|-------|
| `guardian-sovereign-ledger-orderer` | `hyperledger/fabric-orderer:2.5` | 7050 |
| `guardian-sovereign-ledger-peer` | `hyperledger/fabric-peer:2.5` | 7051 |

---

## Interdependência de Serviços

### Mapa de Dependências

```
                    ┌─────────────────┐
                    │   Telegram Bot  │
                    │ (telegram:v1.5) │
                    └────────┬────────┘
                             │ HTTP
                             ▼
┌─────────────┐     ┌─────────────────┐     ┌─────────────┐
│  Panopticon │────▶│   API Gateway   │◀────│  MCP Bridge │
│  (8200)     │     │   (api:v4.0)    │     │   (3001)    │
└─────────────┘     └───────┬─┬───────┘     └─────────────┘
                            │ │
              ┌─────────────┘ └─────────────┐
              ▼                             ▼
       ┌──────────────┐              ┌──────────────┐
       │    Redis     │◀─────────────│   MongoDB    │
       │   (6379)     │              │   (27017)    │
       └──────┬───────┘              └──────────────┘
              │ Celery Queue                  
              ▼                             
       ┌──────────────┐              ┌──────────────┐
       │ Celery Worker│─────────────▶│  LocalStack  │
       │  (api:v4.0)  │  AWS API     │   (4566)     │
       └──────────────┘              └──────────────┘
```

### Imagens Docker Compartilhadas

| Imagem | Containers que Usam | Arquivos Críticos |
|--------|---------------------|-------------------|
| `guardian-api:v4.0` | api-gateway, celery-worker, ai-orchestrator, flower | `scan_service.py`, `celery_app.py` |
| `guardian-telegram:v1.5` | telegram-bot | `bot.py` |
| `guardian-panopticon:v1.0` | panopticon | HTML/JS dashboards |
| `guardian-mcp-jenkins:v2.13.0` | mcp-bridge | `mcp_server.py` |

### ⚠️ Impacto de Rebuilds

Ao atualizar uma imagem, TODOS os containers que a usam serão afetados:

| Se atualizar... | Afeta containers... |
|-----------------|---------------------|
| `guardian-api` | api-gateway, celery-worker, ai-orchestrator, flower |
| `guardian-telegram` | telegram-bot (apenas 1) |

### Ordem de Start (Dependências)

1. **Primeiro:** Redis, MongoDB (base)
2. **Segundo:** LocalStack, Celery Worker (processamento)
3. **Terceiro:** API Gateway (depende de Redis, MongoDB, Celery)
4. **Quarto:** Telegram Bot (depende de API)
5. **Último:** Panopticon, MCP Bridge (dependem de API)

## Checklist de Verificação

### Verificar todos os containers

```bash
podman ps --format "{{.Names}} - {{.Status}}" | grep sovereign | wc -l
# Esperado: 15 containers
```

### Verificar API health

```bash
curl http://localhost:8000/health
# Esperado: {"status":"healthy","version":"3.5.0"}
```

### Verificar MongoDB conectável

```bash
podman exec guardian-sovereign-redis nc -zv localhost 27017
# Esperado: localhost (127.0.0.1:27017) open
```

### Verificar Celery pronto

```bash
podman logs guardian-sovereign-celery-worker 2>&1 | grep "ready"
# Esperado: celery@guardian-sovereign ready.
```

### Verificar Telegram Bot ativo

```bash
podman logs guardian-sovereign-telegram-bot 2>&1 | grep "Run polling"
# Esperado: Run polling for bot @aws_villeneuve_bot
```

---

## Fluxo do Scan via Telegram

```
User → Bot → API → Redis → Celery → Redis → API → Bot → User
  1. Click "Scan Now → ISIS"
  2. POST /v1/scans/
  3. Queue task
  4. {job_id, status: QUEUED}
  5. Execute scan (3-5s)
  6. Store result
  7. Polling GET /v1/scans/{job_id}
  8. {status: COMPLETED, findings}
  9. "✅ Scan Complete!"
```

---

## Problemas Conhecidos

### 1. MongoDB AVX Error

**Sintoma:** Container mongodb crashando com `Illegal instruction`  
**Causa:** MongoDB 5.0+ requer AVX  
**Solução:** Usar `mongo:4.4`

### 2. API Authentication Failed

**Sintoma:** `UserNotFound: Could not find user "api_svc"`  
**Causa:** Usuário não criado no MongoDB  
**Solução:** Executar script de criação de usuário (acima)

### 3. Scan stuck em RUNNING

**Sintoma:** Bot mostra timeout após 600s  
**Causa:** `scan_service.py` não verificava resultado do Celery  
**Solução:** Hot patch aplicado para verificar `AsyncResult`

---

## Comandos de Manutenção

```bash
# Reiniciar API + Celery
podman restart guardian-sovereign-api-gateway guardian-sovereign-celery-worker

# Reiniciar Bot
podman restart guardian-sovereign-telegram-bot

# Ver logs em tempo real
podman logs -f guardian-sovereign-api-gateway

# Verificar tasks do Celery
podman logs guardian-sovereign-celery-worker 2>&1 | grep "Task"
```
