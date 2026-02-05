# HashiCorp Vault Deployment Plan

> **Issue**: #412 | **Data**: 2026-01-31 | **Servidor**: 192.168.1.11

---

## 📋 Objetivo

Instalar HashiCorp Vault no servidor 192.168.1.11 como container Podman e centralizar todas as configurações e secrets da aplicação Guardian Agent Enterprise.

---

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────────────────────────┐
│                       192.168.1.11                              │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────┐                                                │
│  │    Vault    │◄──── Port 8200                                 │
│  │  (Secrets)  │                                                │
│  └──────┬──────┘                                                │
│         │                                                       │
│         ▼                                                       │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │              Guardian Sovereign Cell                      │  │
│  │  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐        │  │
│  │  │   API   │ │   MCP   │ │ Celery  │ │Telegram │        │  │
│  │  │ Gateway │ │ Server  │ │ Worker  │ │   Bot   │        │  │
│  │  └────┬────┘ └────┬────┘ └────┬────┘ └────┬────┘        │  │
│  │       │           │           │           │              │  │
│  │       └───────────┴───────────┴───────────┘              │  │
│  │                       │                                   │  │
│  │                       ▼                                   │  │
│  │  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐         │  │
│  │  │   MongoDB   │ │    Redis    │ │ LocalStack  │         │  │
│  │  │   :27017    │ │    :6379    │ │    :4566    │         │  │
│  │  └─────────────┘ └─────────────┘ └─────────────┘         │  │
│  └──────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📦 Componentes

### 1. Vault Container

| Configuração | Valor |
|--------------|-------|
| **Image** | `docker.io/hashicorp/vault:1.15` |
| **Port** | `8200` |
| **Storage** | File-based (dev) |
| **Volume** | `vault-data:/vault/data` |

### 2. Secrets Structure

```
secret/
├── guardian/
│   ├── mongodb/
│   │   ├── uri       = mongodb://admin:***@192.168.1.11:27017
│   │   └── database  = guardian_agent
│   ├── redis/
│   │   └── url       = redis://192.168.1.11:6379
│   ├── api/
│   │   ├── base_url  = http://192.168.1.11:8000
│   │   ├── jwt_secret
│   │   └── api_key
│   ├── telegram/
│   │   └── bot_token
│   ├── aws/
│   │   ├── access_key_id
│   │   ├── secret_access_key
│   │   └── region
│   └── stripe/
│       ├── api_key
│       └── webhook_secret
```

---

## ✅ Fases de Implementação

### Fase 1: Deploy Vault Container

### Fase 2: Seed Secrets

### Fase 3: Criar guardian.env Centralizado

### Fase 4: Atualizar Aplicações

---

**G.'.A.'.D.'.U.** | Rule 24
