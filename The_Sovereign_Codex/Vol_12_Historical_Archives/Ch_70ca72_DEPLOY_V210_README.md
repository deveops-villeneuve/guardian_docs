---
codex: Guardian Agent Enterprise
volume: "Vol_12_Historical_Archives"
volume_title: "Arquivos Históricos"
chapter_id: "Ch_70ca72_DEPLOY_V210_README"
original_path: "Project_Documentations/13_Historical/DEPLOY_V2.1.0_README.md"
migration_date: "2026-01-31"
---

# Deploy V2.1.0 Readme

> *From 🏛️ Arquivos Históricos | Source: `Project_Documentations/13_Historical/DEPLOY_V2.1.0_README.md`*

---

# 🚀 Deployment Guide: Release v2.1.0 "The Ledger"

**Target Server:** `192.168.1.83`
**Container Runtime:** Podman
**Version:** `v2.1.0`

---

## 🏗️ 1. Build (Remote)

Execute o build no servidor para garantir compatibilidade de arquitetura.

```bash
# Navegue até a raiz do projeto no servidor
cd /path/to/guardian_agent_enterprise

# Build da imagem (Scratch / Distroless)
podman build -t guardian/cli:v2.1.0 -f infrastructure/docker/dockerfiles/Dockerfile.cli .

# Tag como latest para conveniência
podman tag guardian/cli:v2.1.0 guardian/cli:latest
```

## 🧹 2. Cleanup (Importante)

Remova versões antigas para liberar espaço e evitar confusão, conforme solicitado.

```bash
# Remover containers parados que usam a imagem antiga (se houver)
podman ps -a --filter "ancestor=guardian/cli" --format "{{.ID}}" | xargs -r podman rm

# Remover imagens "dangling" (sem tag) geradas durante o build
podman image prune -f

# Opcional: Remover versão v2.0.0 explicitamente se existir
podman rmi guardian/cli:v2.0.0 2>/dev/null || true
```

## 🧪 3. Validação (Run)

Teste a nova versão executando o comando de versão e o novo report do Ledger.

```bash
# 1. Verificar Versão
podman run --rm guardian/cli:v2.1.0 version
# Esperado: "Guardian CLI v2.1.0"

# 2. Testar Ledger Report (Requer acesso ao MongoDB do host ou container linkado)
# Nota: --network host é usado aqui para facilitar acesso ao Mongo local do servidor
podman run --rm --network host guardian/cli:v2.1.0 ledger report
```

---

## 📜 Rollback (Se necessário)

```bash
# Se v2.1.0 falhar, reverta para a tag anterior (se mantida)
podman tag guardian/cli:v2.0.0 guardian/cli:latest
```
