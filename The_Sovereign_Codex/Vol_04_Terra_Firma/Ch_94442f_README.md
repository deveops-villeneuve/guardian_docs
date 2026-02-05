---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_94442f_README"
original_path: "infrastructure/podman/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/README.md`*

---

# Guardian Agent - Infrastructure Podman

## 🚀 Quick Start

### Build All Microservices

```bash
./scripts/build_microservices.sh
```

### Deploy to Remote Server

```bash
# 1. Sync files
sshpass -p 'a' rsync -av . villeneuve@192.168.1.5:~/guardian_agent_enterprise/infrastructure/podman/

# 2. Build remotely
sshpass -p 'a' ssh villeneuve@192.168.1.5 \
  'cd ~/guardian_agent_enterprise && ./infrastructure/podman/scripts/build_microservices.sh'
```

## 📦 Container Structure

### Base Images (2)

- `guardian-base-python:local` - Python 3.11 + CPU-only ML deps
- `guardian-base-scanner:local` - Base + Scanner framework

### Services (15)

| Container | Port | Size | Description |
|-----------|------|------|-------------|
| guardian-api | 8000 | 400MB | API Gateway |
| guardian-bot | - | 350MB | Bot Service |
| guardian-finance | - | 450MB | FinOps |
| guardian-mcp | - | 350MB | MCP Protocol |
| guardian-remediation | - | 500MB | Auto-Remediation |
| guardian-core | - | 400MB | Core Orchestrator |
| guardian-ai-anomaly | - | 600MB | AI Anomaly Detector |
| guardian-ai-compliance | - | 700MB | AI Compliance |
| guardian-ai-cost | - | 550MB | AI Cost Predictor |
| guardian-ai-orchestrator | - | 300MB | AI Orchestrator |
| guardian-scanner-infrastructure | - | 1.2GB | Infra Scanner |
| guardian-scanner-security | - | 1.0GB | Security Scanner |
| guardian-scanner-specialized | - | 900MB | Specialized Scanners |
| guardian-celery | - | 250MB | Celery Workers |
| guardian-flower | 5555 | 200MB | Flower UI |

**Total**: 15 services (~8.1 GB total)

## 📚 Documentation

👉 **Complete Architecture Guide**: [../../Project_Documentations/03_Architecture/MICROSERVICES_ARCHITECTURE.md](../../Project_Documentations/03_Architecture/MICROSERVICES_ARCHITECTURE.md)

## 🔧 Common Commands

### List Images

```bash
podman images | grep guardian
```

### View Logs

```bash
podman logs guardian-pod-api-gateway --tail 100 -f
```

### Stop All

```bash
podman play kube --down pod/guardian-pod-microservices.yaml
```

### Cleanup

```bash
podman image prune -f
```

## 🏗️ Build Individual Service

```bash
# Example: Rebuild only API
podman build --cgroup-manager=cgroupfs \
  -f Containerfile.api \
  -t localhost:5000/guardian-api:local .

podman push localhost:5000/guardian-api:local --tls-verify=false
```

## 📝 Notes

- All services use CPU-only dependencies (no GPU)
- Average container size: ~600 MB
- Base images shared across all services for layer caching
- cgroupfs manager used to avoid systemd/dbus issues over SSH
