# CI/CD Pipeline Architecture

## 📋 Overview

The Guardian Agent Enterprise implements a **SemVer-based CI/CD pipeline** for container image management. This document describes the architecture, components, and workflows for building, testing, and deploying container images.

---

## 🏗️ Architecture

> [!TIP]
> **Diagrama Interativo**: Abra o arquivo DrawIO para visualização detalhada com 4 abas:
> [cicd_self_healing_architecture.drawio](images/cicd_self_healing_architecture.drawio)

```text
┌─────────────────────────────────────────────────────────────────────────┐
│                     GUARDIAN CI/CD PIPELINE                              │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   ┌──────────┐    ┌──────────┐    ┌──────────┐    ┌───────────────┐    │
│   │  BUILD   │───▶│   TEST   │───▶│   ISIS   │───▶│  TERRA FIRMA  │    │
│   │   🔨     │    │    🧪    │    │    🌙    │    │      ☀️       │    │
│   └──────────┘    └──────────┘    └──────────┘    └───────────────┘    │
│                                                                          │
│   ┌──────────────────────────────────────────────────────────────┐      │
│   │                    AUDIT LEDGER (MongoDB)                     │      │
│   │   audit_releases: version, digest, hardware_dna, timestamp   │      │
│   └──────────────────────────────────────────────────────────────┘      │
│                                                                          │
│   Registry: localregistry:5000                                          │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## 📦 Components

### Version Source

| File | Description |
|------|-------------|
| `VERSION` | Single source of truth containing SemVer (e.g., `3.7.0`) |
| `pyproject.toml` | Python project version (synced via `sync_pyproject()`) |

### SemVer Module (`scripts/semver/`)

| Script | Purpose |
|--------|---------|
| `version_manager.py` | Core CRUD operations for version management |
| `build_container.py` | Build images with SemVer tags |
| `get_version.py` | CLI getter for Jenkins/shell integration |
| `register_ledger.py` | Record builds in MongoDB audit_releases |
| `promote_release.py` | Promote RC images to production |

### Container Images

| Image | Registry Tag |
|-------|--------------|
| guardian-api | `localregistry:5000/guardian-api:{version}` |
| guardian-agent | `localregistry:5000/guardian-agent:{version}` |
| guardian-mcp | `localregistry:5000/guardian-mcp:{version}` |
| guardian-isis-api | `localregistry:5000/guardian-isis-api:{version}` |
| guardian-telegram | `localregistry:5000/guardian-telegram:{version}` |
| guardian-panopticon | `localregistry:5000/guardian-panopticon:{version}` |
| guardian-celery | `localregistry:5000/guardian-celery:{version}` |
| guardian-flower | `localregistry:5000/guardian-flower:{version}` |

---

## 🔄 Pipeline Stages

### 1. BUILD

```bash
# Build all components with current version
./scripts/build_images_remote.sh

# Build with release candidate suffix
./scripts/build_images_remote.sh --suffix=rc.1

# Build specific component
python scripts/semver/build_container.py --component api
```

### 2. TEST

```bash
# Run unit tests
pytest tests/unit/scripts/semver/test_version_manager.py -v

# Full test suite
pytest tests/ --timeout=300
```

### 3. ISIS (Staging)

Images tagged with `-rc.N` suffix are deployed to ISIS (Mirror World) for validation:

```bash
python scripts/semver/build_container.py --component api --suffix rc.1
```

### 4. TERRA FIRMA (Production)

After validation, promote RC to production:

```bash
python scripts/semver/promote_release.py --component api --from rc.1
```

---

## 🏷️ Version Semantics

| Tag Format | Environment | Example |
|------------|-------------|---------|
| `X.Y.Z` | Production | `3.7.0` |
| `X.Y.Z-rc.N` | Staging (ISIS) | `3.7.0-rc.1` |
| `X.Y.Z-dev.HASH` | Development | `3.7.0-dev.abc123` |

### Version Bumping

```python
from scripts.semver.version_manager import GuardianVersionManager

vm = GuardianVersionManager()

# Bump versions
vm.bump_patch()  # 3.7.0 → 3.7.1 (bug fixes)
vm.bump_minor()  # 3.7.1 → 3.8.0 (new features)
vm.bump_major()  # 3.8.0 → 4.0.0 (breaking changes)

# Sync with pyproject.toml
vm.sync_pyproject()
```

---

## 📜 Audit Ledger

Every build is recorded in MongoDB `audit_releases` collection:

```json
{
  "image_tag": "localregistry:5000/guardian-api:3.7.0",
  "version": "3.7.0",
  "digest": "sha256:abc123...",
  "build_timestamp": "2026-02-02T00:26:40Z",
  "hardware_dna": {
    "hostname": "sovereign-192-168-1-11",
    "user": "villeneuve",
    "platform": "linux"
  },
  "status": "registered"
}
```

### Register a Build

```bash
python scripts/semver/register_ledger.py \
  --image localregistry:5000/guardian-api:3.7.0 \
  --note "Sprint 52 release"
```

---

## 📊 Dashboard

The CI/CD Pipeline Dashboard provides real-time visualization:

**Location**: `static/dashboards/cicd_pipeline_dashboard.html`

### Features

- Pipeline stage visualization (BUILD → TEST → ISIS → TERRA FIRMA)
- Release history with status badges
- Trust Score gauge (post-deploy health)
- Component status grid (8 containers)
- Action buttons (Bump Patch, Bump Minor, Trigger Build)

---

## 🔧 Configuration

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `MONGO_URI` | `mongodb://admin:guardian_secure@localhost:27017/guardian` | MongoDB connection |
| `REGISTRY` | `localregistry:5000` | Container registry URL |

### Build Script Options

```bash
./scripts/build_images_remote.sh [OPTIONS]

Options:
  --suffix=X    Add pre-release suffix (e.g., rc.1, dev.abc123)
  --push        Push images to registry after build
  --help        Show help message
```

---

## 🧪 Testing

### Unit Tests

```bash
# Version manager tests (17 tests)
pytest tests/unit/scripts/semver/test_version_manager.py -v
```

### Test Coverage

| Test | Description |
|------|-------------|
| `test_get_version_returns_semver_string` | Verify VERSION file reading |
| `test_bump_patch_increments_correctly` | 3.7.0 → 3.7.1 |
| `test_bump_minor_resets_patch` | 3.7.5 → 3.8.0 |
| `test_bump_major_resets_minor_and_patch` | 3.7.5 → 4.0.0 |
| `test_sync_pyproject_updates_toml` | Sync pyproject.toml |
| `test_get_image_tag_formats_correctly` | Tag generation |

---

## 📁 File Structure

```text
guardian_agent_enterprise/
├── VERSION                              # Single source of truth
├── scripts/
│   ├── semver/
│   │   ├── __init__.py                 # Module exports
│   │   ├── version_manager.py          # Core version logic
│   │   ├── build_container.py          # Build orchestrator
│   │   ├── get_version.py              # CLI getter
│   │   ├── register_ledger.py          # Audit Journal
│   │   └── promote_release.py          # RC → Prod promotion
│   └── build_images_remote.sh          # Shell build script
├── static/dashboards/
│   └── cicd_pipeline_dashboard.html    # Visual dashboard
├── tests/unit/scripts/semver/
│   └── test_version_manager.py         # Unit tests
└── Project_Documentations/08_Technical/
    ├── SEMVER_GUIDE.md                 # Quick reference
    ├── CICD_ARCHITECTURE.md            # This document
    └── CICD_DASHBOARD_FUTURE.md        # Next.js/TUI roadmap
```

---

## 🔄 Self-Healing Pipeline Loop

> [!IMPORTANT]
> **Status: ✅ VERIFICADO (Feb 3, 2026 @ 17:32)**  
> Build #22 SUCCESS após correção automática pelo Vertex AI (95% confidence)  
> Commit: [25a31a9c1](https://github.com/deveops-villeneuve/guardian_agent_enterprise/commit/25a31a9c1)

### Overview

O Guardian Agent Enterprise implementa um **Self-Healing Loop autônomo** que detecta falhas de pipeline, analisa a causa raiz com Vertex AI (Gemini 2.0), aplica correções automaticamente via GitHub API, e dispara rebuild.

![Self-Healing Architecture](images/self_healing_architecture.png)

> **Diagrama DrawIO**: [cicd_self_healing_architecture.drawio](images/cicd_self_healing_architecture.drawio) (Aba 2: Self-Healing Flow)

### Arquitetura

```text
┌─────────────────────────────────────────────────────────────────────────────┐
│                      GUARDIAN SELF-HEALING LOOP                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   ┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐             │
│   │ JENKINS  │───▶│   MCP    │───▶│  GEMINI  │───▶│  GITHUB  │──┐          │
│   │  FAIL    │    │  BRIDGE  │    │    AI    │    │   API    │  │          │
│   └──────────┘    └──────────┘    └──────────┘    └──────────┘  │          │
│        ▲                │               │               │        │          │
│        │                ▼               ▼               ▼        │          │
│        │         ┌──────────────────────────────────────┐       │          │
│        │         │        HASHICORP VAULT               │       │          │
│        │         │  guardian/healing: github_token,     │       │          │
│        │         │                    gemini_api_key    │       │          │
│        │         │  guardian/jenkins: admin_user,       │       │          │
│        │         │                    admin_password    │       │          │
│        │         └──────────────────────────────────────┘       │          │
│        │                                                         │          │
│        └─────────────────── REBUILD ◀───────────────────────────┘          │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Componentes (v2.12.0)

| Componente | Versão | Localização | Descrição |
|------------|--------|-------------|-----------|
| **MCP Bridge** | v2.12.0 | `jenkins/core/mcp_bridge/` | FastAPI server (64 endpoints, 100% coverage) |
| **Healing Loop** | v2.12.0 | `jenkins/core/healing_loop.py` | Orquestrador com env-first secret resolution |
| **Vertex Oracle** | v2.12.0 | `jenkins/core/vertex_healing_oracle.py` | Vertex AI integration com path context |
| **Git Remediator** | v2.12.0 | `jenkins/core/git_remediator.py` | GitHub API commit com regex patch matching |
| **Vault Client** | v2.8.0 | `jenkins/core/vault_client.py` | HashiCorp Vault client (fallback para env) |

### Fluxo de Execução

1. **Detecção de Falha**: Jenkins detecta build failure
2. **Webhook**: Pipeline envia POST para `/analyze` no MCP Bridge
3. **Console Log**: MCP obtém console log do build falhado
4. **Análise AI**: Gemini analisa erro e sugere correção com 95% confidence
5. **Vault Secrets**: Obtém GITHUB_TOKEN do Vault
6. **GitHub Commit**: Cria commit com a correção via GitHub API
7. **Rebuild**: Dispara rebuild do job no Jenkins
8. **Loop**: Repete até sucesso ou MAX_RETRIES

### API Endpoints

```bash
# Analisar e corrigir job falhado
POST http://192.168.1.11:3001/analyze
Content-Type: application/json
{
    "job_name": "guardian-healing-demo"
}

# Response
{
    "status": "success",
    "attempts": 1,
    "message": "Fixed and rebuilt successfully",
    "analysis": {
        "root_cause": "Script não encontrado",
        "suggested_fix": "Substituir comando por echo",
        "severity": "MEDIUM",
        "confidence": 0.95
    }
}
```

### Secrets no Vault

```bash
# Path: guardian/healing
vault kv get guardian/healing
  github_token     ghp_xxx...
  gemini_api_key   AIzaSy...

# Path: guardian/jenkins  
vault kv get guardian/jenkins
  admin_user       villeneuve
  admin_password   a
  github_webhook_secret  guardian-webhook-2024

# Path: guardian/aws
vault kv get guardian/aws
  access_key_id      AKIAIOSFODNN7EXAMPLE
  secret_access_key  wJalrXUtnFEMI/K7MDENG...
  region             us-east-1
```

### Configuração do Container MCP (v2.12.0)

```bash
# Deploy standalone com env-first secret resolution
podman run -d --name guardian-mcp-bridge \
  -p 3002:3001 \
  -e JENKINS_URL=http://192.168.1.11:8082 \
  -e GITHUB_TOKEN=$GITHUB_TOKEN \
  -e GOOGLE_CLOUD_PROJECT=thoth-mirror-world \
  -e GOOGLE_APPLICATION_CREDENTIALS=/app/secrets/guardian-vertex-oracle.json \
  -e VAULT_ADDR=http://192.168.1.11:8200 \
  -e VAULT_TOKEN=guardian-vault-token-2024 \
  -v /mnt/guardian/secrets:/app/secrets:ro \
  guardian-mcp-jenkins:v2.12.0
```

> [!NOTE]
> A v2.12.0 prioriza env vars sobre Vault para evitar timeouts.

### Jenkinsfile com Self-Healing

```groovy
pipeline {
    agent any
    
    stages {
        stage('Build') {
            steps {
                echo 'Building...'
            }
        }
        stage('Test') {
            steps {
                sh 'pytest tests/'
            }
        }
    }
    
    post {
        failure {
            echo 'Build failed! Triggering self-healing...'
            sh '''
                curl -X POST http://192.168.1.11:3001/analyze \
                    -H "Content-Type: application/json" \
                    -d '{"job_name": "'$JOB_NAME'"}' || true
            '''
        }
    }
}
```

### Severidade e Thresholds

| Severidade | Auto-Fix | Dry-Run | Notify | Exemplos |
|------------|----------|---------|--------|----------|
| CRITICAL | ✅ | ❌ | ✅ | security, authentication failed |
| HIGH | ✅ | ❌ | ✅ | out of memory, connection refused |
| MEDIUM | ✅ | ❌ | ✅ | ModuleNotFoundError, SyntaxError, exit 1 |
| LOW | ❌ | ✅ | ❌ | FileNotFoundError, DeprecationWarning |

### Exemplo de Commits Automáticos (Verificado)

O Vertex AI gera commits automaticamente com mensagens descritivas:

```text
25a31a9c1 fix(auto-healing): Corrigir a sintaxe do comando 'sh'.  ✅ BUILD #22 SUCCESS
e422342de fix(auto-healing): Corrigir erro de sintaxe na linha 19 do Jenkinsfile  ✅ BUILD #14 SUCCESS
6ae704023 fix(auto-healing): Investigar o código Groovy no Jenkinsfile
```

**Correção aplicada automaticamente:**

```diff
-                sh 'echo 'All tests passed!''
+                sh "echo 'All tests passed!'"
```

### Histórico de Verificação E2E (Feb 3, 2026)

| Timestamp | Evento | Resultado |
|-----------|--------|----------|
| 17:25:36 | Erro injetado: `sh 'echo 'text''` | Commit `c490ae2ec` pushed |
| 17:26:00 | Jenkins Build #19-21 | FAILURE (aspas aninhadas) |
| 17:31:04 | `/analyze` chamado | Self-Healing iniciado |
| 17:31:59 | Vertex AI análise | **95% confiança**, causa identificada |
| 17:28:04 | Fix auto-commit | Commit `25a31a9c1` via GitHub API |
| 17:32:00 | Jenkins Build #22 | **✅ SUCCESS** |

**Cadeia Completa Verificada:**

```text
Erro → Jenkins FAILURE → /analyze → Vertex AI (95%) → GitHub commit → Rebuild → ✅ SUCCESS → 📢 Telegram
```

---

## � Telegram Integration

> [!NOTE]
> **Status: ✅ VERIFICADO (Feb 3, 2026 @ 17:45)**  
> Bot: [@aws_villeneuve_bot](https://t.me/aws_villeneuve_bot)  
> Teste recebido com sucesso!

### Configuração

| Parâmetro | Valor |
|-----------|-------|
| **Bot Username** | @aws_villeneuve_bot |
| **Bot ID** | `8418429414` |
| **Chat ID** | `8413325330` |
| **Token** | Via env `TELEGRAM_BOT_TOKEN` |

### Container MCP com Telegram

```bash
podman run -d --name guardian-mcp-bridge \
  -p 3002:3001 \
  -e TELEGRAM_BOT_TOKEN=$TELEGRAM_TOKEN \
  -e TELEGRAM_CHAT_ID=8413325330 \
  -e JENKINS_URL=http://192.168.1.11:8082 \
  -e GITHUB_TOKEN=$GITHUB_TOKEN \
  guardian-mcp-jenkins:v2.12.0
```

### Notificações Enviadas

| Evento | Template |
|--------|----------|
| **Self-Healing SUCCESS** | 🎉 Guardian Self-Healing: Build #N SUCCESS |
| **Self-Healing FAILED** | ⚠️ Guardian Self-Healing: Max retries exceeded |
| **Manual Test** | ✅ Guardian Telegram Test @ HH:MM:SS |

### Histórico de Verificação

| Timestamp | Evento | Resultado |
|-----------|--------|----------|
| 11:42 | `/heal test-job mcp` | ❌ not_available (token antigo) |
| 17:45:58 | Teste após reconfig | ✅ **Mensagem recebida!** |

## �🔗 Related Documentation

- [MCP_JENKINS_API.md](MCP_JENKINS_API.md) - **100% API Coverage (64 endpoints)**
- [SELF_HEALING_LOOP.md](SELF_HEALING_LOOP.md) - Self-Healing Loop documentation
- [SEMVER_GUIDE.md](SEMVER_GUIDE.md) - Quick reference guide
- [CICD_DASHBOARD_FUTURE.md](CICD_DASHBOARD_FUTURE.md) - Next.js & TUI roadmap
- [JENKINS_SOBERANO.md](JENKINS_SOBERANO.md) - Jenkins Sovereign setup
- [guardian-pod-sovereign.yaml](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/infrastructure/podman/guardian-pod-sovereign.yaml) - Podman deployment

---

## 📅 Implementation Date

**February 3, 2026** | Guardian Agent Enterprise v3.7.0 | Sovereign Codex v5.9

### Changelog

| Date | Version | Change |
|------|---------|--------|
| Feb 2, 2026 | v5.3 | SemVer CI/CD Pipeline implementation |
| Feb 3, 2026 | v5.4 | Self-Healing Loop with Vault + Gemini AI + GitHub API |
| Feb 3, 2026 | v2.9.0 | MCP Bridge 100% Jenkins API Coverage (64 endpoints) |
| Feb 3, 2026 | v2.12.0 | ✅ **E2E Verified**: Build #24 SUCCESS, Telegram @aws_villeneuve_bot |

---

## 📊 Ganhos no Ciclo de Deploy

> **Diagrama DrawIO**: [cicd_self_healing_architecture.drawio](images/cicd_self_healing_architecture.drawio) (Aba 4: Deploy Gains)

| Métrica | Antes (Manual) | Agora (Self-Healing) | Ganho |
|---------|----------------|----------------------|-------|
| **MTTR** | 20 min - 2 horas | 1-2 minutos | **98% redução** |
| **Interrupção Dev** | Sempre | Nunca | **100%** |
| **Operação** | Business hours | 24/7 autônoma | **Contínua** |
| **Confiança Fix** | Humano | AI 95% | **Consistente** |
| **Audit Trail** | Manual | Automático | **Completo** |
