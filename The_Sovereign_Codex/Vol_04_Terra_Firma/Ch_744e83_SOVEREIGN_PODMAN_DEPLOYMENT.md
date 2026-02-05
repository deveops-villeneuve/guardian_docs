---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_744e83_SOVEREIGN_PODMAN_DEPLOYMENT"
original_path: "Project_Documentations/05_infrastructure/SOVEREIGN_PODMAN_DEPLOYMENT.md"
migration_date: "2026-01-31"
---

# Sovereign Podman Deployment

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/SOVEREIGN_PODMAN_DEPLOYMENT.md`*

---

# 🦅 Sovereign Node Deployment Guide (Podman v4.0)

> **Document Status**: APPROVED for v4.0
> **Target Infrastructure**: Bare Metal / VM (Ubuntu 24.04)
> **Orchestrator**: Podman (Rootless/Root Hybrid)

---

## 1. Overview

This document details the technical procedure to deploy the **Guardian Agent Enterprise v4.0 "Sovereign"** stack to a remote node (specifically `192.168.1.83`). Unlike cloud deployments, the Sovereign Node runs an embedded Hyperledger Fabric "Sidecar" alongside the AI Sentinel.

### The Stack ("The Hydra Head")

A single Sovereign Pod contains 7 co-dependent containers:

1. **Infrastrucure**: Redis (Cache), MongoDB (State).
2. **Consensus (The Law)**: Fabric Orderer (Raft), Fabric Peer (LevelDB).
3. **Intelligence**: Sentinel Agent (C++), API Gateway (Python), Celery Workers.

---

## 2. Prerequisites

### Remote Host (`192.168.1.83`)

* **OS**: Ubuntu 24.04 LTS
* **Runtime**: Podman > 4.9
* **Local Registry**: `localhost:5000` (Insecure)
* **Directories**: `/opt/guardian` (Owned by `root` or `1000:1000`)

### Local Workstation (The Architect)

* **SSH Access**: Key-based auth to `villeneuve@192.168.1.83`.
* **Tools**: `podman`, `cryptogen` (via Docker), `configtxgen`.

---

## 3. The "Bootstrap Ceremony" (Fabric Provisioning)

Before the pod can start, the "Immutable Truth" (Fabric Ledger) requires identity certificates. **The Ledger will crash loop without this.**

### Step 3.1: Define Topology

We use a "Pocket Fabric" topology (1 Orderer, 1 Org/Peer) defined in:

* `infrastructure/podman/crypto-config.yaml`
* `infrastructure/podman/configtx.yaml`

### Step 3.2: Generate Artifacts

Run the generation script locally (uses a Docker container to ensure binary compatibility):

```bash
# Generates keys in ./crypto-config and ./channel-artifacts
./infrastructure/podman/generate_crypto.sh
```

### Step 3.3: Upload to Sovereign Node

Transfer the "Scepter" (Keys) to the remote host. Note: This requires `sudo` permissions on the remote to write to `/opt`.

```bash
./infrastructure/podman/upload_crypto.sh
```

**Verify on Remote:**

```bash
ls -R /opt/guardian/ledger/crypto-config
# Must contain: ordererOrganizations, peerOrganizations
```

---

## 4. Deployment Execution

The deployment is orchestrated by `deploy_sovereign.sh`. This script handles build, push, and remote pod creation.

### Key Logic

1. **Build**: Multi-stage build (C++ & Python) tagged for `192.168.1.83:5000`.
2. **Push**: Uploads images to the remote Local Registry.
3. **Secret Injection**: Replaces `__INJECT_MONGO_URI__` with actual credentials using `sed`.
4. **Pod Reset**: Aggressively removes `guardian-sovereign` to clear port bindings.

### Command

```bash
./infrastructure/podman/deploy_sovereign.sh
```

---

## 5. Network & Port Architecture

The Sovereign Pod uses a shared network namespace (`localhost` communication between containers). This caused significant conflicts during development which were resolved as follows:

| Service | Port | Protocol | Notes |
| :--- | :--- | :--- | :--- |
| **API Gateway** | `8000` | HTTP | Public Entrypoint |
| **Redis** | `6379` | TCP | Internal Cache |
| **MongoDB** | `27017` | TCP | Persistent State |
| **Peer (Gossip)** | `7051` | gRPC | Intra-Node Sync |
| **Peer (Admin)** | `9443` | HTTP | Operations (Log/Health) |
| **Orderer (Raft)** | `7050` | mTLS | **Requires TLS Enabled** |
| **Orderer (Admin)** | `9444` | HTTP | Shifted from 9443 to avoid collision |

> **Critical Fixes**:
>
> 1. **TLS for Raft**: Orderer panicked on port 7050 without TLS. We enabled `ORDERER_GENERAL_TLS_ENABLED=true`.
> 2. **Admin Collision**: Orderer panicked on port 9443. We moved it to `9444` via `ORDERER_ADMIN_LISTENADDRESS`.

---

## 6. Persistence Strategy (Hybrid)

We use a mixed volume strategy to balance security and convenience:

1. **Databases (Redis/Mongo)**: Use **Named Volumes (PVC equivalent)**.
    * `redis-data-pvc`
    * `mongodb-data-pvc`
    * *Reason*: Podman manages permissions automatically. No `chown` needed.

2. **Ledger Config (Fabric)**: Use **HostPath**.
    * `/opt/guardian/ledger/crypto-config`
    * *Reason*: Allows the "Architect" (You) to audit and inject keys externally via SSH.

---

## 7. Troubleshooting

### "Panic: no such file or directory ... /msp/signcerts"

* **Cause**: The "Bootstrap Ceremony" was skipped. Directories exist but are empty.
* **Fix**: Run `upload_crypto.sh`.

### "Panic: bind: address already in use" (Port 7050)

* **Cause**: Orderer trying to bind 7050 in non-TLS mode or Zombie process.
* **Fix**: Ensure `ORDERER_GENERAL_TLS_ENABLED=true` in YAML.

### "Panic: bind: address already in use" (Port 9443)

* **Cause**: Peer and Orderer fighting for Admin port.
* **Fix**: Ensure Orderer is set to `9444` in YAML.

### "ModuleNotFoundError: api.gateway"

* **Cause**: Python path incorrect in Dockerfile.
* **Fix**: Verify `PYTHONPATH=/app/src:/app`.
