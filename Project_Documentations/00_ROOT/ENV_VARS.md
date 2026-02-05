# 🔐 Environment Variables Documentation

> Central documentation for all environment variables used by Guardian Agent Enterprise

*Last Updated: 2026-02-01*

---

## 📊 Summary

| Category | Count | Priority |
|----------|-------|----------|
| Database | 5 | Critical |
| Authentication | 6 | Critical |
| AWS | 6 | High |
| Azure | 2 | Medium |
| GCP | 2 | Medium |
| Redis | 2 | High |
| Feature Flags | 8 | Medium |
| Notifications | 3 | Low |
| Testing | 5 | Development |

---

## 🔴 Critical - Database

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `MONGO_URI` | Yes | `mongodb://localhost:27017` | MongoDB connection string |
| `GUARDIAN_MONGO_URI` | No | Falls back to `MONGO_URI` | Override MongoDB URI for Guardian |
| `DB_NAME` | No | `guardian_agent` | MongoDB database name |
| `REDIS_URL` | Yes | `redis://localhost:6379` | Redis connection URL |
| `REDIS_DB` | No | `0` | Redis database index |

### Usage Examples

```bash
# Production
export MONGO_URI="mongodb://user:pass@mongo-cluster:27017/guardian?authSource=admin"
export REDIS_URL="redis://:password@redis-cluster:6379/0"

# Development
export MONGO_URI="mongodb://localhost:27017/guardian_dev"
export REDIS_URL="redis://localhost:6379/0"
```

---

## 🔐 Critical - Authentication

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `JWT_SECRET` | Yes | `default-jwt-secret` | JWT signing secret (CHANGE IN PROD!) |
| `AUTH_SECRET_KEY` | Yes | `unsafe-development-secret` | Auth encryption key |
| `VAULT_ADDR` | No | `http://localhost:8200` | HashiCorp Vault address |
| `VAULT_TOKEN` | No | - | Vault authentication token |
| `GA_WHATSAPP_SECRET` | No | `mock_token` | WhatsApp API token for alerts |
| `HARDWARE_DNA_KEY` | No | `mock-dna-seed` | Hardware DNA verification seed |

> [!CAUTION]
> **NEVER** use default values for `JWT_SECRET` or `AUTH_SECRET_KEY` in production!

---

## ☁️ AWS Configuration

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `AWS_ACCESS_KEY_ID` | Conditional | - | AWS access key (or use IAM role) |
| `AWS_SECRET_ACCESS_KEY` | Conditional | - | AWS secret key |
| `AWS_SESSION_TOKEN` | No | - | AWS temporary session token |
| `AWS_DEFAULT_REGION` | No | `us-east-1` | Default AWS region |
| `AWS_REGION` | No | Falls back to `AWS_DEFAULT_REGION` | Override region |
| `AWS_ENDPOINT_URL` | No | - | Custom endpoint (LocalStack) |
| `AWS_SECURITY_HUB_ENABLED` | No | `true` | Enable Security Hub integration |

### Usage Examples

```bash
# Production (prefer IAM roles)
export AWS_DEFAULT_REGION="us-west-2"

# Development with LocalStack
export AWS_ENDPOINT_URL="http://localhost:4566"
export AWS_ACCESS_KEY_ID="test"
export AWS_SECRET_ACCESS_KEY="test"
```

---

## ☁️ Azure Configuration

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `AZURE_SUBSCRIPTION_ID` | Conditional | - | Azure subscription ID |
| `GUARDIAN_AZURE_MOCK` | No | `false` | Enable Azure mock mode |

---

## ☁️ GCP Configuration

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `GOOGLE_APPLICATION_CREDENTIALS` | Conditional | - | Path to service account JSON |
| `GUARDIAN_GCP_MOCK` | No | `false` | Enable GCP mock mode (Thoth) |

---

## 🚀 API Configuration

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `GUARDIAN_API_URL` | No | `http://localhost:8000` | Guardian API base URL |
| `GUARDIAN_MOCK_PORT` | No | `8080` | Mock server port |
| `SERVICES_TO_SCAN` | No | - | Comma-separated list of services |
| `REGIONS_TO_SCAN` | No | - | Comma-separated list of regions |

---

## 🔧 Feature Flags

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `GUARDIAN_SHADOW_MODE` | No | `true` | Enable shadow mode (dry-run) |
| `GUARDIAN_MOCK_MODE` | No | `false` | Enable mock mode for all scanners |
| `GUARDIAN_DEMO_MODE` | No | `false` | Enable demo mode |
| `GUARDIAN_USE_LOCALSTACK` | No | `false` | Use LocalStack for AWS |
| `VERTEX_CACHE_TTL` | No | `3600` | Vertex AI cache TTL in seconds |
| `FINDING_DEDUP_TTL` | No | `86400` | Finding dedup TTL (24h default) |

---

## 📧 Notifications

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `SLACK_WEBHOOK_URL` | No | - | Slack webhook for alerts |
| `NOTIFICATION_WEBHOOK_URL` | No | - | Generic webhook for notifications |

---

## 🧪 Testing Only

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `PYTEST_VERSION` | Auto | - | Set automatically by pytest |
| `GUARDIAN_TEST_MODE` | No | - | Test mode: `mock`, `isolated` |
| `TESTING` | No | `false` | Generic testing flag |
| `TEST_MODE` | No | `real` | Test mode for scanners |

> [!NOTE]
> Testing variables are automatically set by the test framework. Do not set manually in production.

---

## 📁 Source References

| File | Variables |
|------|-----------|
| `src/guardian_agent/settings.py` | Core settings |
| `src/guardian_agent/core/vault_client.py` | Vault/secrets |
| `src/guardian_agent/api/auth/jwt_handler.py` | JWT config |
| `src/guardian_agent/db_manager/singleton.py` | Database |
| `src/guardian_agent/utils/session_manager.py` | Session flags |

---

## 🔄 Quick Setup

### Development

```bash
# Minimal development setup
export MONGO_URI="mongodb://localhost:27017/guardian_dev"
export REDIS_URL="redis://localhost:6379/0"
export JWT_SECRET="dev-secret-change-in-prod"
export GUARDIAN_SHADOW_MODE="true"
export GUARDIAN_MOCK_MODE="true"
```

### Production

```bash
# Production (use secrets manager)
export MONGO_URI="$(vault read -field=uri secret/guardian/mongo)"
export REDIS_URL="$(vault read -field=url secret/guardian/redis)"
export JWT_SECRET="$(vault read -field=secret secret/guardian/jwt)"
export GUARDIAN_SHADOW_MODE="false"
```

---

*Cross-Reference: `src/guardian_agent/config/`, `The_Sovereign_Codex/Vol_04_Terra_Firma/`*
