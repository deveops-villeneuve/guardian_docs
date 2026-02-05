---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_ed1d49_README"
original_path: "infrastructure/docker/docs/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/docker/docs/README.md`*

---

# Guardian Agent Enterprise - Docker Infrastructure

Documentação para deploy e operação usando Docker/Docker Compose.

## Pré-requisitos

- Docker 24.0+
- Docker Compose v2.0+
- 4GB RAM mínimo
- 10GB disco

## Quick Start

```bash
# 1. Build das imagens
./scripts/build.sh

# 2. Iniciar infraestrutura
./scripts/start.sh

# 3. Verificar status
docker ps

# 4. Parar
./scripts/stop.sh
```

## Endpoints

| Serviço | URL | Descrição |
|---------|-----|-----------|
| API Gateway | http://localhost:8000 | API REST principal |
| Swagger UI | http://localhost:8000/docs | Documentação API |
| Flower | http://localhost:5555 | Monitor Celery |
| MCP Server | http://localhost:9000 | MCP para LLMs |

## Arquitetura

```
┌─────────────────────────────────────────────────────┐
│                  Docker Network                      │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐             │
│  │  Redis  │  │ MongoDB │  │   API   │←────────────┼── :8000
│  │  :6379  │  │  :27017 │  │ Gateway │             │
│  └────┬────┘  └────┬────┘  └────┬────┘             │
│       │            │            │                   │
│  ┌────┴────────────┴────────────┴────┐             │
│  │          Celery Worker            │             │
│  └───────────────────────────────────┘             │
│  ┌─────────┐  ┌─────────┐                          │
│  │ Flower  │  │   MCP   │←─────────────────────────┼── :9000
│  │  :5555  │  │ Server  │                          │
│  └─────────┘  └─────────┘                          │
└─────────────────────────────────────────────────────┘
```

## Comandos Úteis

```bash
# Logs de um serviço
docker logs guardian-api-gateway -f

# Todos os logs
docker-compose -f compose/docker-compose.yml logs -f

# Rebuild específico
docker-compose -f compose/docker-compose.yml build api-gateway

# Remover volumes (reset completo)
./scripts/stop.sh --volumes

# Shell em container
docker exec -it guardian-api-gateway /bin/bash
```

## Variáveis de Ambiente

Crie um arquivo `.env` no diretório do compose:

```env
# AWS Credentials
AWS_ACCESS_KEY_ID=your_key
AWS_SECRET_ACCESS_KEY=your_secret
AWS_DEFAULT_REGION=us-east-1

# Segurança
SECRET_KEY=your-production-secret-key
```

## Troubleshooting

### Container não inicia
```bash
docker logs <container_name>
docker inspect <container_name>
```

### Problemas de rede
```bash
docker network inspect guardian-network
```

### Reset completo
```bash
./scripts/stop.sh --volumes
docker system prune -f
./scripts/start.sh --build
```
