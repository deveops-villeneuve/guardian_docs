---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_0cd20f_CONTAINER_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/03_technology/CONTAINER_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Container Architecture

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/CONTAINER_ARCHITECTURE.md`*

---

# Guardian Agent Enterprise - Arquitetura de Containers

> **Versão:** 3.5.5 | **Atualizado:** 2025-12-23 | **Container Runtime:** Podman/Docker

---

## 📊 Visão Geral

O Guardian Agent Enterprise utiliza uma arquitetura de **3 containers principais** + infraestrutura:

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    GUARDIAN AGENT CONTAINER STACK                       │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│   ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐        │
│   │   API GATEWAY   │  │  SCANNER WORKER │  │   MCP SERVER    │        │
│   │                 │  │                 │  │                 │        │
│   │  FastAPI        │  │  Celery         │  │  LLM Tools      │        │
│   │  Port: 8000     │  │  2 workers      │  │  Port: 9000     │        │
│   │                 │  │                 │  │                 │        │
│   │  src/api/       │  │  guardian_agent │  │  src/mcp/       │        │
│   └────────┬────────┘  └────────┬────────┘  └────────┬────────┘        │
│            │                    │                    │                  │
│   ┌────────┴────────────────────┴────────────────────┴────────┐        │
│   │                    INFRASTRUCTURE                          │        │
│   │  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐ │        │
│   │  │   MongoDB    │  │    Redis     │  │  Celery Beat     │ │        │
│   │  │   :27017     │  │    :6379     │  │  (scheduler)     │ │        │
│   │  └──────────────┘  └──────────────┘  └──────────────────┘ │        │
│   └────────────────────────────────────────────────────────────┘        │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## 📁 Mapeamento src/ → Containers

| Pasta src/ | Container | Dockerfile | Descrição |
|------------|-----------|------------|-----------|
| `api/` | **guardian-api** | `Dockerfile.api` | FastAPI Gateway, endpoints REST |
| `guardian_agent/` | **guardian-worker** | `Dockerfile.worker` | Celery Worker, executa scans AWS |
| `mcp/` | **guardian-mcp** | `Dockerfile.mcp` | Model Context Protocol, LLM tools |
| `cli/` | ❌ Não containerizado | - | Ferramenta CLI local |
| `remediation/` | ❌ Não containerizado | - | Scripts de remediação manual |

---

## 🐳 Arquivos Docker

```
docker/
├── Dockerfile.api           # API Gateway (FastAPI)
├── Dockerfile.worker        # Scanner Worker (Celery)
├── Dockerfile.mcp           # MCP Server (LLM)
├── docker-compose.full.yml  # Stack completa (recomendado)
├── docker-compose.api.yml   # Apenas API + infra
├── docker-compose.mcp.yml   # Apenas MCP + infra
└── docker-compose.podman.yml # Otimizado para Podman
```

---

## 🚀 Quick Start com Podman

### Pré-requisitos

```bash
# Verificar Podman
podman --version

# Verificar podman-compose
podman-compose --version

# Se não tiver podman-compose:
pip install podman-compose
```

### Iniciar Stack Completa

```bash
# Navegar para o projeto
cd /home/villeneuve/Github/guardian_agent_enterprise

# Configurar variáveis de ambiente
cp .env.example .env
# Editar .env com suas credenciais AWS

# Build das imagens
podman-compose -f docker/docker-compose.full.yml build

# Iniciar stack básica (3 containers + infra)
podman-compose -f docker/docker-compose.full.yml up -d

# Verificar status
podman-compose -f docker/docker-compose.full.yml ps
```

### Com Profiles (Opcionais)

```bash
# Incluir Celery Beat (agendamentos)
podman-compose -f docker/docker-compose.full.yml --profile scheduled up -d

# Incluir Flower (monitoring Celery)
podman-compose -f docker/docker-compose.full.yml --profile monitoring up -d

# Todos os serviços
podman-compose -f docker/docker-compose.full.yml --profile scheduled --profile monitoring up -d
```

### Comandos Úteis

```bash
# Ver logs de um container
podman logs guardian-api -f
podman logs guardian-worker -f
podman logs guardian-mcp -f

# Executar comando em container
podman exec -it guardian-api bash

# Parar stack
podman-compose -f docker/docker-compose.full.yml down

# Limpar volumes
podman-compose -f docker/docker-compose.full.yml down -v
```

---

## ⚙️ Configuração

### Variáveis de Ambiente (.env)

```bash
# AWS Credentials
AWS_ACCESS_KEY_ID=your-access-key
AWS_SECRET_ACCESS_KEY=your-secret-key
AWS_SESSION_TOKEN=           # Opcional
AWS_DEFAULT_REGION=us-east-1

# MongoDB
MONGO_USER=guardian
MONGO_PASSWORD=guardian_secret
DB_NAME=guardian_agent

# Scans
SERVICES_TO_SCAN=EC2,S3,IAM
REGIONS_TO_SCAN=us-east-1,sa-east-1

# Environment
ENVIRONMENT=development
```

### Portas Expostas

| Serviço | Porta | Descrição |
|---------|-------|-----------|
| API Gateway | 8000 | Endpoints REST |
| MCP Server | 9000 | LLM Integration |
| MongoDB | 27017 | Database |
| Redis | 6379 | Cache/Broker |
| Flower | 5555 | Celery Monitoring (opcional) |

---

## 🔒 Segurança

### Boas Práticas Implementadas

- ✅ **Non-root user**: Containers rodam como `appuser` ou `worker`
- ✅ **Slim images**: Base `python:3.11-slim` (menor superfície de ataque)
- ✅ **Health checks**: Todos os containers têm healthcheck
- ✅ **Secrets via env**: Credenciais via variáveis de ambiente
- ✅ **Network isolation**: Rede bridge dedicada

### Em Produção

```bash
# Usar AWS Secrets Manager
ENVIRONMENT=production

# Configurar em AWS Secrets Manager:
# guardian-agent/aws_access_key_id
# guardian-agent/aws_secret_access_key
# guardian-agent/secret_key
```

---

## 📊 Recursos (Limits)

| Container | CPU Limit | Memory Limit | Replicas |
|-----------|-----------|--------------|----------|
| api | - | - | 1 |
| worker | 2 CPUs | 2GB | 1 |
| mcp | - | - | 1 |
| mongodb | - | - | 1 |
| redis | - | - | 1 |

### Escalar Workers

```bash
# Aumentar workers para 3 réplicas
podman-compose -f docker/docker-compose.full.yml up -d --scale worker=3
```

---

## 🧪 Desenvolvimento Local

### Sem Containers (Poetry)

```bash
# Instalar dependências
poetry install

# Rodar API
poetry run uvicorn api.main:app --reload

# Rodar Worker
poetry run celery -A api.tasks.scan_tasks worker --loglevel=INFO

# Rodar MCP
poetry run python -m mcp.server
```

### Híbrido (Infra em Container)

```bash
# Apenas MongoDB + Redis
podman-compose -f docker/docker-compose.full.yml up -d mongodb redis

# API e Worker localmente via Poetry
poetry run uvicorn api.main:app --reload
```

---

## 📚 Referências

- [Podman Documentation](https://docs.podman.io/)
- [podman-compose](https://github.com/containers/podman-compose)
- [Celery Configuration](https://docs.celeryq.dev/)
- [FastAPI Deployment](https://fastapi.tiangolo.com/deployment/)

---

**Última Atualização:** 2025-12-23
