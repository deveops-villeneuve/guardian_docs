---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_08a2bd_README"
original_path: "infrastructure/podman/docs/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/docs/README.md`*

---

# Guardian Agent Enterprise - Podman Infrastructure

Documentação para deploy e operação usando Podman (alternativa rootless ao Docker).

## Pré-requisitos

- Podman 4.0+
- 4GB RAM mínimo
- 10GB disco

## Quick Start

```bash
# 1. Build das imagens
./scripts/build.sh

# 2. Iniciar infraestrutura
./scripts/start.sh

# 3. Verificar status
podman pod ps

# 4. Parar
./scripts/stop.sh
```

## Endpoints

| Serviço | URL | Descrição |
|---------|-----|-----------|
| API Gateway | http://localhost:8080 | API REST principal |
| Flower | http://localhost:5555 | Monitor Celery |
| MCP Server | http://localhost:9010 | MCP para LLMs |

> **Nota**: Podman usa portas diferentes do Docker para evitar conflitos (8080 vs 8000, etc.)

## Arquitetura

```
┌───────────────────────────────────────────────────────────────┐
│                       guardian-pod                             │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐          │
│  │  Redis  │  │ MongoDB │  │   API   │  │   MCP   │          │
│  │  :6379  │  │  :27017 │  │ Gateway │  │ Server  │          │
│  └─────────┘  └─────────┘  │  :8000  │  │  :9000  │          │
│                            └─────────┘  └─────────┘          │
│  ┌─────────┐  ┌─────────┐                                    │
│  │ Celery  │  │ Flower  │                                    │
│  │ Worker  │  │  :5555  │                                    │
│  └─────────┘  └─────────┘                                    │
└───────────────────────────────────────────────────────────────┘
    Portas expostas: 8080→8000, 6380→6379, 27018→27017, 5555, 9010→9000
```

## Comandos Úteis

```bash
# Status do pod
podman pod ps

# Status dos containers
podman ps --pod --filter pod=guardian-pod

# Logs de um container
podman logs guardian-pod-api-gateway -f

# Shell em container
podman exec -it guardian-pod-api-gateway /bin/bash

# Remover pod completamente
./scripts/stop.sh --remove

# Restart do pod
podman pod restart guardian-pod
```

## Configuração de Storage Externo

Se você tem disco cheio, pode migrar o storage do Podman:

```bash
# Criar diretório no disco externo
mkdir -p /media/seu-disco/podman/storage

# Configurar storage
cat > ~/.config/containers/storage.conf << EOF
[storage]
driver = "overlay"
graphroot = "/media/seu-disco/podman/storage"

[storage.options.overlay]
mount_program = "/usr/bin/fuse-overlayfs"
EOF

# Reset e rebuild
podman system reset --force
./scripts/build.sh
./scripts/start.sh
```

## Variáveis de Ambiente

Você pode customizar as portas via variáveis:

```bash
API_PORT=8888 MCP_PORT=9999 ./scripts/start.sh
```

## Troubleshooting

### Pod não inicia
```bash
podman pod logs guardian-pod
```

### Container crashando
```bash
podman logs guardian-pod-api-gateway
```

### Reset completo
```bash
./scripts/stop.sh --remove
podman system prune -f
./scripts/start.sh --build
```
