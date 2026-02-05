---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_95ae33_QUICK_START"
original_path: "infrastructure/docker/docs/QUICK_START.md"
migration_date: "2026-01-31"
---

# Quick Start

> *From 📙 O Território Físico | Source: `infrastructure/docker/docs/QUICK_START.md`*

---

# Docker - Quick Start

## 5 Minutos para Rodar

```bash
# 1. Entrar no diretório
cd infrastructure/docker

# 2. Build e Start
./scripts/build.sh
./scripts/start.sh

# 3. Testar
curl http://localhost:8000/health
# {"status":"healthy","version":"3.5.0"}
```

## Verificar Status

```bash
docker ps
```

Você deve ver 6 containers rodando:
- `guardian-api-gateway`
- `guardian-celery-worker`
- `guardian-flower`
- `guardian-mcp-server`
- `guardian-redis`
- `guardian-mongodb`

## Parar

```bash
./scripts/stop.sh
```

## Próximos Passos

- Leia o [README.md](./README.md) completo
- Configure AWS credentials no `.env`
- Acesse http://localhost:8000/docs para a documentação da API
