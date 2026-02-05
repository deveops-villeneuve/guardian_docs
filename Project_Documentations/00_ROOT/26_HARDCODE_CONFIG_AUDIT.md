# 🔍 Auditoria de Configurações Hardcoded

> **Data**: 2026-01-31 | **Servidor Produção**: 192.168.1.11

---

## 📊 Resumo Executivo

| Categoria | Arquivos | Status |
|-----------|----------|--------|
| **IP 192.168.1.x** | 17 | 🔶 Misto |
| **localhost:8000** | 28 | ❌ Hardcoded |
| **MongoDB** | 34 | ❌ Hardcoded |
| **Redis** | 9 | ✅ Usa ENV |
| **Total** | **88** | |

---

## 🔴 Crítico: IPs Hardcoded

### Go CLI

| Arquivo | Linha | Valor | Ação |
|---------|-------|-------|------|
| `cmd/smoke/main.go` | 25 | `192.168.1.5:27018` | ⚠️ Dev |
| `cmd/smoke/main.go` | 40 | `192.168.1.5:6380` | ⚠️ Dev |
| `cmd/guardian-cli/seal_cmd.go` | 24 | `192.168.1.11` | ⚠️ Prod |
| `connectivity_smoke.go` | 25,40 | `192.168.1.5` | ⚠️ Dev |
| `internal/config/loader.go` | 107,111 | `192.168.1.11` | ⚠️ Default |
| `internal/agent/diagnostics.go` | 39 | `192.168.1.11` | ⚠️ Fallback |
| `internal/sovereignty/certificate.go` | 84 | `192.168.1.11` | ⚠️ Default |
| `config.yaml` | 4 | `192.168.1.11:8000` | ⚠️ Config |

### Python

| Arquivo | Linha | Valor | Ação |
|---------|-------|-------|------|
| `threat_intel/threat_feed_aggregator.py` | 157 | `192.168.100.1` | ✅ Mock |
| `antigravity/configs/clusters.yaml` | 66 | `192.168.1.100:6443` | ⚠️ Config |

---

## 🟡 Alto: localhost:8000 Hardcoded

### Python CLI

| Arquivo | Linha | Status |
|---------|-------|--------|
| `guardian_cli_python/core/api_client.py` | 61,73 | ❌ Default |
| `cli/config_manager.py` | 26 | ❌ Default |
| `cli/commands/config.py` | 29,80 | ❌ Texto |

### MCP Server

| Arquivo | Linha | Status |
|---------|-------|--------|
| `mcp/demo.py` | 14 | ❌ Hardcoded |
| `mcp/http_app.py` | 29 | ✅ Usa ENV |
| `mcp/config.py` | 12 | ❌ Default |

### Go CLI

| Arquivo | Linha | Status |
|---------|-------|--------|
| `config/config.go` | 79 | ❌ Default |
| `internal/api/client.go` | 29 | ❌ Default |

### API Gateway

| Arquivo | Linha | Status |
|---------|-------|--------|
| `api/core/config.py` | 77 | ✅ Usa ENV |
| `api/services/auth_service.py` | 72 | ❌ Hardcoded |
| `api/routes/oauth_config.py` | 32 | ✅ Usa ENV |
| `api/routes/payment_models.py` | 17 | ✅ Usa ENV |
| `api/openapi.yaml` | 22 | ❌ Doc |

### Reports

| Arquivo | Linha | Status |
|---------|-------|--------|
| `reports/generator/main.py` | 21 | ❌ Hardcoded |
| `reports/generator/data_fetcher.py` | 5,22,38 | ❌ Hardcoded |

### Frontend

| Arquivo | Linha | Status |
|---------|-------|--------|
| `web/frontend/src/App.jsx` | 15 | ❌ Hardcoded |
| `web/frontend/src/components/ScannerList.jsx` | 11 | ❌ Hardcoded |
| `web/frontend/src/components/ThreatIntelDashboard.jsx` | 6 | ❌ Hardcoded |

### Panopticon

| Arquivo | Linha | Status |
|---------|-------|--------|
| `guardian-panopticon/src/lib/oauth.ts` | 43 | ✅ Usa ENV |
| `guardian-panopticon/src/context/AuthContext.tsx` | 31 | ✅ Usa ENV |
| `guardian-panopticon/Dockerfile` | 20,22 | ✅ ARG |

### Telegram Bot

| Arquivo | Linha | Status |
|---------|-------|--------|
| `telegram_bot/bot.py` | 32 | ✅ Usa ENV |

---

## 🟠 Médio: MongoDB Hardcoded

### Padrão Correto (usa ENV)

```python
# ✅ Padrão Correto
MONGO_URI = os.getenv("MONGO_URI", "mongodb://localhost:27017")
```

### Arquivos com Hardcode Crítico

| Arquivo | Problema |
|---------|----------|
| `guardian_cli_python/core/database.py` | Senha em código |
| `guardian_agent/utils/organizer/organizer.py` | Senha em código |
| `threat_intel/kev_mongo_store.py` | Senha em código |
| `telegram_bot/osiris_soc_service.py` | Senha em código |

### Arquivos com Default Aceitável

| Arquivo | Status |
|---------|--------|
| `guardian_agent/thoth/provider.py` | ✅ ENV |
| `guardian_agent/main.py` | ✅ ENV |
| `api/core/config.py` | ✅ ENV |
| `api/core/database.py` | ✅ ENV |
| `mcp/tools/thoth.py` | ✅ ENV |
| `mcp/tools/decree/db.py` | ✅ ENV |
| `guardian_agent/db_manager/singleton.py` | ✅ ENV |

---

## 🟢 Baixo: Redis (Maioria OK)

Todos os arquivos Redis usam `os.getenv()` com fallback.

---

## 📋 Ações Recomendadas

### P0: Senhas Hardcoded (CRÍTICO)

| # | Arquivo | Ação |
|---|---------|------|
| 1 | `guardian_cli_python/core/database.py` | Remover senha |
| 2 | `guardian_agent/utils/organizer/organizer.py` | Usar ENV |
| 3 | `threat_intel/kev_mongo_store.py` | Usar ENV |
| 4 | `telegram_bot/osiris_soc_service.py` | Usar ENV |

### P1: localhost:8000 → ENV

| # | Arquivo | Ação |
|---|---------|------|
| 1 | `cli/config_manager.py` | Usar `GUARDIAN_API_URL` |
| 2 | `api/services/auth_service.py` | Usar `API_BASE_URL` |
| 3 | `reports/generator/*.py` | Usar ENV |
| 4 | `web/frontend/src/*.jsx` | Usar `VITE_API_URL` |
| 5 | `mcp/demo.py` | Usar ENV |

### P2: IPs Internos → Config Centralizado

| # | Arquivo | Ação |
|---|---------|------|
| 1 | `cmd/smoke/main.go` | Usar ENV |
| 2 | `connectivity_smoke.go` | Usar ENV |
| 3 | `internal/config/loader.go` | Manter como default |
| 4 | `antigravity/configs/clusters.yaml` | OK (config file) |

---

## ✅ Padrões Aprovados

### Python

```python
# Padrão para API
API_URL = os.getenv("GUARDIAN_API_URL", "http://localhost:8000")

# Padrão para MongoDB
MONGO_URI = os.getenv("MONGO_URI", "mongodb://localhost:27017")

# Padrão para Redis
REDIS_URL = os.getenv("REDIS_URL", "redis://localhost:6379")
```

### Go

```go
// Padrão para API
apiURL := os.Getenv("GUARDIAN_API_URL")
if apiURL == "" {
    apiURL = "http://localhost:8000"
}

// Padrão para MongoDB
mongoURI := os.Getenv("MONGODB_URI")
if mongoURI == "" {
    mongoURI = "mongodb://localhost:27017"
}
```

### TypeScript/JavaScript

```typescript
// Padrão para API
const API_URL = process.env.NEXT_PUBLIC_API_URL || 'http://localhost:8000';
```

---

**G.'.A.'.D.'.U.** | Rule 24

*Ref: Auditoria 2026-01-31*
