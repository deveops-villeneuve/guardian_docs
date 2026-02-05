---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_1600c0_QUICK_START"
original_path: "infrastructure/podman/docs/QUICK_START.md"
migration_date: "2026-01-31"
---

# Quick Start

> *From 📙 O Território Físico | Source: `infrastructure/podman/docs/QUICK_START.md`*

---

# Podman - Quick Start

## 5 Minutos para Rodar

```bash
# 1. Entrar no diretório
cd infrastructure/podman

# 2. Build e Start
./scripts/build.sh
./scripts/start.sh

# 3. Testar
curl http://localhost:8080/health
# {"status":"healthy","version":"3.5.0"}
```

## Verificar Status

```bash
podman pod ps
podman ps --pod --filter pod=guardian-pod
```

## Parar

```bash
./scripts/stop.sh
```

## Diferenças do Docker

| Docker | Podman |
|--------|--------|
| API: :8000 | API: :8080 |
| MongoDB: :27017 | MongoDB: :27018 |
| Redis: :6379 | Redis: :6380 |

## Próximos Passos

- Leia o [README.md](./README.md) completo
- Configure storage externo se necessário
