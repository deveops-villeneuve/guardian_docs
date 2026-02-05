---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_6503c4_CELERY_PODMAN_OPTIONS"
original_path: "Project_Documentations/09_Guides/CELERY_PODMAN_OPTIONS.md"
migration_date: "2026-01-31"
---

# Celery Podman Options

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/CELERY_PODMAN_OPTIONS.md`*

---

# 🐳 Celery + Podman: Opções de Execução

## 🔗 Redis como Base do Celery

**Redis é ESSENCIAL para o Celery funcionar:**

- **Message Broker**: Armazena tasks em filas
- **Result Backend**: Armazena resultados das execuções
- **Worker Coordination**: Workers se comunicam via Redis

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│    API      │───▶│    Redis    │◀───│   Celery    │
│  (Sender)   │    │   (Queue)   │    │  (Worker)   │
└─────────────┘    └─────────────┘    └─────────────┘
```

## 🏗️ Opções de Execução

### 1️⃣ **Containers Separados** (Recomendado para Produção)

```bash
# 1. Redis (já rodando)
podman ps | grep redis

# 2. API Gateway
podman run -d --name guardian-api \
  -p 8000:8000 \
  -e REDIS_URL=redis://host.containers.internal:6379/0 \
  -e MONGO_URI=mongodb://admin:password@host.containers.internal:27017/guardian_agent \
  api_guardian_agent_enterprise:latest \
  uvicorn api.gateway.main:app --host 0.0.0.0 --port 8000

# 3. Celery Worker
podman run -d --name guardian-celery \
  -e REDIS_URL=redis://host.containers.internal:6379/0 \
  -e MONGO_URI=mongodb://admin:password@host.containers.internal:27017/guardian_agent \
  api_guardian_agent_enterprise:latest \
  celery -A api.gateway.tasks.scan_tasks worker --loglevel=info --concurrency=2

# 4. Celery Flower (monitoramento)
podman run -d --name guardian-flower \
  -p 5555:5555 \
  -e REDIS_URL=redis://host.containers.internal:6379/0 \
  -e FLOWER_UNAUTHENTICATED_API=1 \
  api_guardian_agent_enterprise:latest \
  celery -A api.gateway.tasks.scan_tasks flower --port=5555 --address=0.0.0.0
```

**Vantagens:**
- ✅ Isolamento completo entre serviços
- ✅ Escalabilidade independente
- ✅ Restart individual de componentes
- ✅ Resource limits por container

### 2️⃣ **Docker Compose** (Recomendado para Desenvolvimento)

```bash
# Usar o arquivo já configurado
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise
podman-compose -f docker-compose.podman.yml up -d

# Ou iniciar serviços específicos
podman-compose -f docker-compose.podman.yml up -d redis mongodb celery-worker
```

**Configuração atual (`docker-compose.podman.yml`):**
- ✅ Redis como message broker
- ✅ MongoDB para persistência
- ✅ API Gateway (FastAPI)
- ✅ Celery Worker separado
- ✅ Flower para monitoramento

### 3️⃣ **Container Único** (Não Recomendado)

```bash
# ❌ Não recomendado: API + Worker no mesmo container
# Causa problemas de resource management e escalabilidade
```

## 🔧 Configurações Críticas

### **Variáveis de Ambiente Essenciais:**

```bash
# Redis Connection (todos os serviços)
REDIS_URL=redis://redis:6379/0  # dentro do compose
REDIS_URL=redis://host.containers.internal:6379/0  # containers separados

# MongoDB Connection
MONGO_URI=mongodb://admin:password@mongodb:27017/guardian_agent?authSource=admin

# Celery Configuration
CELERY_BROKER_URL=$REDIS_URL
CELERY_RESULT_BACKEND=$REDIS_URL
```

### **Network Configuration:**

```bash
# Para containers separados, use host networking
podman run --network=host ...

# Ou configure DNS interno
podman run -e REDIS_URL=redis://host.containers.internal:6379/0 ...
```

## 📊 Monitoramento

### **Verificar Status:**

```bash
# Containers rodando
podman ps | grep -E "(guardian|redis|celery)"

# Redis conectividade
podman exec redis-container redis-cli ping

# Celery workers ativos (via Flower)
curl http://localhost:5555/api/workers

# API health
curl http://localhost:8000/health
```

## 🚀 Comando Completo de Inicialização

```bash
#!/bin/bash
# scripts/start-full-stack.sh

set -e

echo "🐳 Iniciando Guardian Agent Stack Completa"

# 1. Verificar Redis
if ! podman exec aws-scanner-redis redis-cli ping 2>/dev/null | grep -q PONG; then
    echo "❌ Redis não está rodando!"
    podman start aws-scanner-redis
    sleep 3
fi

# 2. Iniciar API Gateway
podman run -d --name guardian-api \
  -p 8000:8000 \
  -e REDIS_URL=redis://host.containers.internal:6379/0 \
  api_guardian_agent_enterprise:latest \
  uvicorn api.gateway.main:app --host 0.0.0.0 --port 8000

# 3. Iniciar Celery Worker
podman run -d --name guardian-celery \
  -e REDIS_URL=redis://host.containers.internal:6379/0 \
  api_guardian_agent_enterprise:latest \
  celery -A api.gateway.tasks.scan_tasks worker --loglevel=info --concurrency=2

# 4. Iniciar Flower
podman run -d --name guardian-flower \
  -p 5555:5555 \
  -e REDIS_URL=redis://host.containers.internal:6379/0 \
  -e FLOWER_UNAUTHENTICATED_API=1 \
  api_guardian_agent_enterprise:latest \
  celery -A api.gateway.tasks.scan_tasks flower --port=5555 --address=0.0.0.0

echo "✅ Stack iniciada!"
echo "API: http://localhost:8000"
echo "Flower: http://localhost:5555"
```

## 🎯 Status Atual do Projeto

**✅ Funcionando:**
- Redis container (`aws-scanner-redis`) ✅
- API Gateway local (poetry run) ✅
- Flower local ✅

**🔄 Para Containerizar Completamente:**
- Usar `docker-compose.podman.yml` para stack completa
- Ou containers separados conforme documentado acima
