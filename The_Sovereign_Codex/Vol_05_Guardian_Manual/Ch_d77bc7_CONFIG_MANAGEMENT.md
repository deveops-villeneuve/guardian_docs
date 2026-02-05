---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_d77bc7_CONFIG_MANAGEMENT"
original_path: "Project_Documentations/09_Guides/CONFIG_MANAGEMENT.md"
migration_date: "2026-01-31"
---

# Config Management

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/CONFIG_MANAGEMENT.md`*

---

# Guardian Agent Enterprise - Configuration Management

> **Truth Directive**: Configuration MUST be decoupled from code. Credentials MUST be isolated from source control.

This document outlines the standard mechanisms for configuring the Guardian Agent ecosystem. We follow the **12-Factor App** methodology, prioritizing strict separation between config and code.

---

## 🏗️ 1. Guardian CLI (Go Agent)

The Go-based CLI Agent (`guardian-cli-go`) uses a hierarchical configuration system powered by YAML files.

### Priority Order (Precedence)

The agent loads configuration in the following order. The **first file found** takes precedence:

1. `./config.yaml` (Current Working Directory - **Highest Priority**)
    * *Usage*: Development, Local Overrides.
2. `./guardian-cli.yaml` (Alternative name in CWD)
3. `$HOME/.guardian-cli.yaml` (User-specific configuration)
4. `/etc/guardian-cli/config.yaml` (System-wide configuration)
5. **Hardcoded Defaults** (Last Resort: `localhost` safety net)

### Configuration Structure (`config.yaml`)

```yaml
# Environment Tier: 'dev', 'pro', 'enterprise'
tier: pro
environment: local

# Server Connection
server:
    api_url: http://192.168.1.83:8000  # API Gateway Address
    api_version: v1
    timeout: 30
    max_retries: 3

# Authentication
auth:
    type: none  # 'none', 'api_key', 'jwt'
    api_key: "" 
    jwt_token: ""

# AWS Integration
aws:
    region: us-east-1
    profile: "default"
    default_services:
        - ec2
        - s3

# Security Scanning
scan:
    output_format: table
    compliance_enabled: true
    workers: 4
    results_path: ./scan-results

# Redis (Remote DB)
redis:
    host: 192.168.1.83
    port: 6379
```

---

## 🧠 2. Guardian Brain (Neural API)

The Python-based Neural API (`service_brain`) is configured primarily via **Environment Variables** (Dev) and **AWS Secrets Manager** (Prod).

### Configuration Source: `src/api/core/config.py`

| Mechanism | Environment | Description |
| :--- | :--- | :--- |
| **Environment Variables** | Development | Read from shell or `.env`. Fast and simple. |
| **AWS Secrets Manager** | Production | If `ENVIRONMENT=production`, the code automatically fetches sensitive keys from AWS. |

---

## 🐳 3. Infrastructure (Podman)

Podman configuration controls storage, registries, and container runtime behavior.

### Configuration Locations

* **Global (Root)**: `/etc/containers/`
  * `storage.conf`: Defines where images/containers live (Graph Root).
  * `registries.conf`: Defines allowed container registries.
* **User (Rootless)**: `~/.config/containers/`
  * `storage.conf`: User-specific storage override.

### Storage Management

To change where Podman stores data (e.g., to a secondary drive):

1. Edit `storage.conf`.
2. Update `graphroot = "/path/to/new/storage"`.
3. **Warning**: Moving storage requires migrating existing data or starting fresh.

---

## 🧪 4. Mock Providers (Isis)

For testing and simulation, the **Isis Provider** allows hardcoded "Magic Strings" to enable determinism.

* **Credentials**: `test` / `test` (Used to trigger LocalStack or Mock mode).
* **Region**: `us-east-1` (Default simulation region).

---

## 🔑 5. System Variables & Credentials Reference

A complete reference of all environment variables and secrets used by the system components.

### 🌐 Global System Variables (Brain & Workers)

| Variable | Description | Default | Example |
| :--- | :--- | :--- | :--- |
| `ENVIRONMENT` | Deployment environment | `development` | `production`, `staging`, `development` |
| `LOG_LEVEL` | Logging verbosity | `INFO` | `DEBUG`, `WARNING`, `ERROR` |
| `TZ` | System Timezone | `UTC` | `America/Sao_Paulo` |
| `API_WORKERS` | Number of Uvicorn workers | `1` | `4` |

### 🔐 Application Secrets (API & Auth)

> **Security Note**: In PRODUCTION, these must be injected via Secrets Manager, NOT plaintext env vars.

| Variable | Description | Development Default |
| :--- | :--- | :--- |
| `SECRET_KEY` | Flask/FastAPI Session Key | `your-secret-key-change-in-production` |
| `API_KEYS` | Comma-separated allowed API Keys | `local-api-key-1,local-api-key-2` |
| `JWT_SECRET` | Secret for signing JWT tokens | *(Same as SECRET_KEY usually)* |
| `ALGORITHM` | JWT Algorithm | `HS256` |

### ☁️ Infrastructure Credentials (AWS & DB)

| Variable | Description | usage |
| :--- | :--- | :--- |
| `MONGO_URI` | MongoDB Connection String | `mongodb://localhost:27017/guardian_agent` |
| `REDIS_URL` | Redis Connection String | `redis://localhost:6379` |
| `AWS_ACCESS_KEY_ID` | AWS Identity | *(Standard AWS SDK)* |
| `AWS_SECRET_ACCESS_KEY`| AWS Secret | *(Standard AWS SDK)* |
| `AWS_SESSION_TOKEN`| AWS Session (MFA/TS) | *(Optional)* |
| `AWS_REGION` | AWS Region | `us-east-1` |

### 🖥️ Frontend Variables (Panopticon)

These variables are baked into the frontend build.

| Variable | Description | Required? |
| :--- | :--- | :--- |
| `NEXT_PUBLIC_BRAIN_API_URL` | URL of the Brain API | **YES** |
| `NEXT_PUBLIC_ENABLE_ANALYTICS`| Toggle Analytics | No |

---

## ✅ Best Practices

1. **Never Commit Secrets**: Ensure `config.yaml` with real keys is in `.gitignore`.
2. **Use Templates**: Commit `config.example.yaml` to the repo.
3. **Code Agnosticism**: Source code should default to `localhost` or safe values. Specific IPs (like `192.168.1.83`) belong in `config.yaml`, not Go/Python files.
4. **Rotation**: Rotate `SECRET_KEY` and `API_KEYS` periodically in production.
