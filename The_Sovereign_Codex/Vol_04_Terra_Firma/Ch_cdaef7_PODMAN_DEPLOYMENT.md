---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_cdaef7_PODMAN_DEPLOYMENT"
original_path: "infrastructure/podman/docs/PODMAN_DEPLOYMENT.md"
migration_date: "2026-01-31"
---

# Podman Deployment

> *From 📙 O Território Físico | Source: `infrastructure/podman/docs/PODMAN_DEPLOYMENT.md`*

---

# Guardian Agent Enterprise - Podman Deployment (Sovereign)

> Deployment documentation for 192.168.1.11 sovereign server

## Infrastructure Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                    guardian-sovereign                           │
│                      (192.168.1.11)                             │
│                                                                 │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────────┐   │
│  │    Redis     │  │   MongoDB    │  │    API Gateway       │   │
│  │   :6379      │  │   :27017     │  │   :8000 (Uvicorn)    │   │
│  └──────────────┘  └──────────────┘  └──────────────────────┘   │
│                                                                 │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │                Hyperledger Fabric (Sentinel)             │   │
│  │  Orderer :7050  |  Peer0 :7051                           │   │
│  └──────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

## Service Status

| Container | Image | Port | Purpose |
|-----------|-------|------|---------|
| redis | redis:7-alpine | 6379 | Message Broker, Queue |
| mongodb | mongo:4.4 | 27017 | Core Persistence |
| api-gateway | guardian-api:v4.0 | 8000 | Main REST Endpoint |
| ledger-orderer | fabric-orderer:2.5 | 7050 | Blockchain Ordering |
| ledger-peer | fabric-peer:2.5 | 7051 | Blockchain Peer |
| sentinel-agent | guardian-agent:v4.0 | - | Autonomous Logic |

## Endpoints

| Service | URL | Status |
|---------|-----|--------|
| API Gateway | <http://192.168.1.11:8000> | ✅ Active |
| MongoDB | mongodb://192.168.1.11:27017 | ✅ Active |
| Redis | redis://192.168.1.11:6379 | ✅ Active |

## Deployment Commands

### Primary Deployment

All execution happens from `infrastructure/podman`:

```bash
cd ~/guardian_agent_enterprise/infrastructure/podman
./deploy_sovereign.sh
```

### Addons (AI Stack)

```bash
./deploy_addons_v2.sh
```

### Rebuild

Using local Podman on `.11`:

```bash
podman build -t 192.168.1.11:5000/guardian-api:v4.0 -f Dockerfile .
podman push 192.168.1.11:5000/guardian-api:v4.0
```

## Logs

```bash
podman logs -f guardian-sovereign-api-gateway
podman logs -f guardian-sovereign-sentinel-agent
```

---

Last updated: January 2026 (Migration to 192.168.1.11)

## Remote Management

A utility script is available to manage the remote pod via the `sovereign` SSH connection:

```bash
# Location
cd infrastructure/podman/scripts
chmod +x remote_control.sh

# Start/Stop/Restart
./remote_control.sh start
./remote_control.sh stop
./remote_control.sh restart

# Check Status
./remote_control.sh status

# Live Logs (All Containers)
./remote_control.sh logs

# Specific Container Logs
./remote_control.sh logs api-gateway

# Interactive Shell
./remote_control.sh exec api-gateway
```
