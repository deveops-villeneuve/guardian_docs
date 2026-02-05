---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_461ab0_MCP_PODMAN_GUIDE"
original_path: "Project_Documentations/09_Guides/MCP_PODMAN_GUIDE.md"
migration_date: "2026-01-31"
---

# Mcp Podman Guide

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/MCP_PODMAN_GUIDE.md`*

---

# 🐳 Guia: MCP Server no Podman

**Versão**: 3.5.5
**Data**: 21 de Outubro de 2025
**Status**: ✅ **PRONTO PARA USO**

---

## 📋 **Índice**

1. [Introdução](#introdução)
2. [Pré-requisitos](#pré-requisitos)
3. [Inicialização Rápida](#inicialização-rápida)
4. [Arquitetura](#arquitetura)
5. [Configuração](#configuração)
6. [Uso com LLMs](#uso-com-llms)
7. [Troubleshooting](#troubleshooting)
8. [Comandos Úteis](#comandos-úteis)

---

## 🎯 **Introdução**

O **MCP Server** agora pode ser executado em um container Podman dedicado, oferecendo:

- ✅ **Isolamento completo** do ambiente
- ✅ **Fácil deployment** e portabilidade
- ✅ **Integração automática** com API Gateway
- ✅ **Cache persistente** entre reinicializações
- ✅ **Pronto para produção**

---

## 📦 **Pré-requisitos**

### **1. Software Necessário**

```bash
# Verificar instalações
podman --version          # >= 4.0
podman-compose --version  # >= 1.0
```

### **2. Recursos Mínimos**

- **CPU**: 2+ cores
- **RAM**: 4GB+ disponível
- **Disco**: 10GB+ livre
- **Rede**: Acesso à internet

### **3. Credenciais AWS**

```bash
# Exportar credenciais AWS
export AWS_ACCESS_KEY_ID=sua_chave
export AWS_SECRET_ACCESS_KEY=sua_secret
export AWS_DEFAULT_REGION=us-east-1
```

### **4. API Keys LLM (opcional)**

```bash
# Para usar exemplos com LLMs
export ANTHROPIC_API_KEY=sua_chave_claude
export OPENAI_API_KEY=sua_chave_gpt4
export GOOGLE_API_KEY=sua_chave_gemini
```

---

## 🚀 **Inicialização Rápida**

### **Opção 1: Stack Completo (Recomendado)**

```bash
# 1. Ir para o diretório do projeto
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise

# 2. Iniciar todos os serviços (incluindo MCP Server)
podman-compose -f docker-compose.mcp.yml up -d

# 3. Verificar status
podman-compose -f docker-compose.mcp.yml ps

# 4. Ver logs do MCP Server
podman-compose -f docker-compose.mcp.yml logs -f mcp-server
```

### **Opção 2: Apenas MCP Server**

```bash
# Se você já tem API Gateway rodando em outro lugar
podman-compose -f docker-compose.mcp.yml up -d mcp-server
```

### **Opção 3: Build Manual**

```bash
# Build da imagem
podman build -f docker/Dockerfile.mcp -t guardian-mcp-server:latest .

# Executar container
podman run -d \
  --name guardian-mcp \
  -e GUARDIAN_API_URL=http://localhost:8000 \
  -e GOOGLE_API_KEY=$GOOGLE_API_KEY \
  -v $(pwd):/app:Z \
  guardian-mcp-server:latest
```

---

## 🏗️ **Arquitetura**

### **Stack Completo**

```
┌─────────────────────────────────────────────────────────┐
│                    Podman Network                        │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐              │
│  │  Redis   │  │ MongoDB  │  │  Flower  │              │
│  │  :6379   │  │ :27017   │  │  :5555   │              │
│  └──────────┘  └──────────┘  └──────────┘              │
│       │             │              │                     │
│       ▼             ▼              ▼                     │
│  ┌──────────────────────────────────────┐               │
│  │      API Gateway (FastAPI)           │               │
│  │            :8000                      │               │
│  └──────────────────────────────────────┘               │
│       │                                                  │
│       ▼                                                  │
│  ┌──────────────────────────────────────┐               │
│  │         MCP Server                   │               │
│  │     (Guardian Agent MCP)             │               │
│  │         :9000 (futuro)               │               │
│  └──────────────────────────────────────┘               │
│       │                                                  │
│       ▼                                                  │
│  ┌──────────────────────────────────────┐               │
│  │     LLMs (Claude, GPT-4, Gemini)     │               │
│  │   Via Python Scripts no Container    │               │
│  └──────────────────────────────────────┘               │
└─────────────────────────────────────────────────────────┘
```

### **Containers**

| Container | Porta | Função |
|-----------|-------|--------|
| `redis` | 6379 | Cache e message broker |
| `mongodb` | 27017 | Database persistente |
| `api-gateway` | 8000 | API REST Guardian Agent |
| `celery-worker` | - | Worker assíncrono |
| `mcp-server` | 9000 | MCP Server para LLMs |
| `flower` | 5555 | Monitoring (opcional) |

---

## ⚙️ **Configuração**

### **Variáveis de Ambiente**

Edite o arquivo `.env` ou configure via export:

```bash
# AWS Credentials
AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
AWS_DEFAULT_REGION=us-east-1

# Guardian API (interno ao container)
GUARDIAN_API_URL=http://api-gateway:8000
GUARDIAN_API_KEY=dev-api-key

# MCP Configuration
MCP_LOG_LEVEL=INFO
MCP_CACHE_TTL_SECONDS=300
MCP_CACHE_MAX_SIZE=1000
MCP_ENABLE_CONTEXT_AWARENESS=true
MCP_MAX_RESPONSE_ITEMS=100
MCP_BATCH_MAX_CONCURRENT=5
MCP_BATCH_TIMEOUT_SECONDS=120

# LLM API Keys (opcional)
ANTHROPIC_API_KEY=sk-ant-...
OPENAI_API_KEY=sk-...
GOOGLE_API_KEY=AIza...

# MongoDB
MONGO_URI=mongodb://admin:password@mongodb:27017/guardian_agent?authSource=admin
DB_NAME=guardian_agent_db

# Redis
REDIS_URL=redis://redis:6379/0
```

### **Persistência**

Os seguintes volumes são criados automaticamente:

```bash
# Ver volumes
podman volume ls | grep guardian

# Volumes criados:
# - redis_data: Cache Redis
# - mongodb_data: Database MongoDB
# - mcp_cache: Cache do MCP Server
# - flower_data: Histórico Flower
```

---

## 🧠 **Uso com LLMs**

### **1. Usar MCP Server dentro do Container**

```bash
# Acessar o container
podman exec -it guardian-agent-enterprise-mcp-server-1 bash

# Dentro do container, executar exemplos
cd /app

# Teste rápido Gemini
export GOOGLE_API_KEY=AIza...
python test_gemini_quick.py

# Assistente interativo Gemini
python examples/gemini_assistant.py

# Assistente Claude
export ANTHROPIC_API_KEY=sk-ant-...
python examples/claude_assistant.py

# Assistente GPT-4
export OPENAI_API_KEY=sk-...
python examples/gpt4_assistant.py
```

### **2. Usar MCP Server do Host**

```bash
# O MCP Server está acessível via rede
# API Gateway em: http://localhost:8000

# Executar exemplos no host
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise

# Configurar para usar API no container
export GUARDIAN_API_URL=http://localhost:8000
export GOOGLE_API_KEY=AIza...

# Executar
python test_gemini_quick.py
```

### **3. Usar via API REST (futuro)**

```bash
# Quando implementarmos servidor HTTP do MCP
curl http://localhost:9000/mcp/tools/compliance_summary
```

---

## 🔍 **Troubleshooting**

### **Problema 1: Container não inicia**

```bash
# Ver logs
podman-compose -f docker-compose.mcp.yml logs mcp-server

# Verificar health
podman inspect guardian-agent-enterprise-mcp-server-1 | grep -A 10 Health
```

### **Problema 2: API Gateway inacessível**

```bash
# Verificar se API está rodando
curl http://localhost:8000/health

# Se não responder, reiniciar
podman-compose -f docker-compose.mcp.yml restart api-gateway
```

### **Problema 3: MongoDB Connection Error**

```bash
# Verificar MongoDB
podman exec guardian-agent-enterprise-mongodb-1 \
  mongosh --eval "db.adminCommand('ping')"

# Verificar credenciais no .env
echo $MONGO_URI
```

### **Problema 4: LLM API Key inválida**

```bash
# Verificar dentro do container
podman exec guardian-agent-enterprise-mcp-server-1 \
  env | grep API_KEY

# Reconfigurar se necessário
podman-compose -f docker-compose.mcp.yml down
# Editar .env
podman-compose -f docker-compose.mcp.yml up -d
```

### **Problema 5: Cache não persiste**

```bash
# Verificar volume
podman volume inspect guardian-agent-enterprise_mcp_cache

# Recriar se necessário
podman volume rm guardian-agent-enterprise_mcp_cache
podman-compose -f docker-compose.mcp.yml up -d
```

---

## 🛠️ **Comandos Úteis**

### **Gerenciamento de Containers**

```bash
# Iniciar stack
podman-compose -f docker-compose.mcp.yml up -d

# Parar stack
podman-compose -f docker-compose.mcp.yml down

# Parar e remover volumes
podman-compose -f docker-compose.mcp.yml down -v

# Restart de um serviço
podman-compose -f docker-compose.mcp.yml restart mcp-server

# Ver status
podman-compose -f docker-compose.mcp.yml ps

# Ver logs em tempo real
podman-compose -f docker-compose.mcp.yml logs -f mcp-server

# Acessar shell do container
podman exec -it guardian-agent-enterprise-mcp-server-1 bash
```

### **Build e Rebuild**

```bash
# Rebuild apenas MCP Server
podman-compose -f docker-compose.mcp.yml build mcp-server

# Rebuild tudo
podman-compose -f docker-compose.mcp.yml build

# Rebuild sem cache
podman-compose -f docker-compose.mcp.yml build --no-cache mcp-server

# Rebuild e reiniciar
podman-compose -f docker-compose.mcp.yml up -d --build
```

### **Limpeza**

```bash
# Remover containers parados
podman container prune -f

# Remover imagens não usadas
podman image prune -f

# Remover volumes não usados
podman volume prune -f

# Limpeza completa (CUIDADO!)
podman system prune -af --volumes
```

### **Monitoramento**

```bash
# CPU e Memória de cada container
podman stats

# Logs de todos os serviços
podman-compose -f docker-compose.mcp.yml logs --tail=50

# Flower UI (monitoring Celery)
firefox http://localhost:5555

# API Health
curl http://localhost:8000/health | jq

# MCP Server health
podman exec guardian-agent-enterprise-mcp-server-1 \
  python -c "from mcp.server import GuardianAgentMCPServer; print('OK')"
```

---

## 📊 **Status de Verificação**

Execute este checklist para verificar se tudo está funcionando:

```bash
#!/bin/bash
echo "🔍 Verificando Stack Guardian Agent MCP..."

# 1. Containers rodando
echo -e "\n✅ 1. Verificando containers..."
podman-compose -f docker-compose.mcp.yml ps

# 2. Health checks
echo -e "\n✅ 2. Verificando health..."
curl -s http://localhost:8000/health | jq

# 3. MongoDB
echo -e "\n✅ 3. Verificando MongoDB..."
podman exec guardian-agent-enterprise-mongodb-1 \
  mongosh --quiet --eval "db.adminCommand('ping')"

# 4. Redis
echo -e "\n✅ 4. Verificando Redis..."
podman exec guardian-agent-enterprise-redis-1 redis-cli ping

# 5. MCP Server
echo -e "\n✅ 5. Verificando MCP Server..."
podman exec guardian-agent-enterprise-mcp-server-1 \
  python -c "from mcp.server import GuardianAgentMCPServer; print('MCP Server OK')"

# 6. API Endpoints
echo -e "\n✅ 6. Verificando API Endpoints..."
curl -s http://localhost:8000/v1/scans/ | jq '.[] | .scan_id' | head -3

echo -e "\n🎉 Verificação completa!"
```

---

## 🚀 **Próximos Passos**

Agora que o MCP Server está rodando no Podman:

1. ✅ **Testar integração Gemini**
   ```bash
   podman exec -it guardian-agent-enterprise-mcp-server-1 bash
   export GOOGLE_API_KEY=AIza...
   python test_gemini_quick.py
   ```

2. ✅ **Usar assistente interativo**
   ```bash
   python examples/gemini_assistant.py
   ```

3. ✅ **Integrar com frontend** (futuro)
   - Expor MCP Server via HTTP REST
   - Criar dashboard web

4. ✅ **Deploy em produção**
   - Configurar volumes externos
   - Adicionar monitoring (Prometheus/Grafana)
   - Configurar SSL/TLS

---

## 📚 **Documentação Relacionada**

- **MCP_USAGE_GUIDE.md** - Como usar o MCP Server
- **MCP_LLM_INTEGRATION_GUIDE.md** - Integração com LLMs
- **GEMINI_QUICKSTART.md** - Início rápido com Gemini
- **MCP_ARCHITECTURE_GUIDE.md** - Arquitetura do MCP

---

## 🎉 **Conclusão**

O **MCP Server** agora está completamente containerizado e pronto para uso com Podman!

**Benefícios**:
- ✅ Isolamento completo
- ✅ Fácil deployment
- ✅ Portabilidade
- ✅ Pronto para produção
- ✅ Integração com 3 LLMs (Claude, GPT-4, Gemini)

**Para iniciar**:
```bash
podman-compose -f docker-compose.mcp.yml up -d
```

**🚀 Bom uso do Guardian Agent MCP Server!**
