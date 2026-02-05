---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_3f3236_K8S_TO_PODMAN_MIGRATION_11"
original_path: "Project_Documentations/05_infrastructure/K8S_TO_PODMAN_MIGRATION_11.md"
migration_date: "2026-01-31"
---

# K8S To Podman Migration 11

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/K8S_TO_PODMAN_MIGRATION_11.md`*

---

# Guardian Agent Enterprise - K8s to Podman Migration Guide (192.168.1.11)

## Overview

This document details the successful migration of the Guardian Agent Enterprise infrastructure from a Kubernetes-based deployment (legacy `192.168.1.83`) to a modular Podman-based stack on the new sovereign node `192.168.1.11`.

**Migration Date**: January 2026
**Target Architecture**: Podman (Rootless), Python 3.12+, Redis, MongoDB, Hyperledger Fabric.

## Directory Structure

The core deployment logic is centralized in `infrastructure/podman` and `scripts`.

### 1. Infrastructure (`infrastructure/podman/`)

This directory contains the Podman definitions, container build files, and orchestration scripts.

* **`deploy_sovereign.sh`**: **[CRITICAL]** The main entry point script.
  * **Function**: Builds core images, creates the pod `guardian-pod-sovereign`, and launches the stack.
  * **Target**: `192.168.1.11`
  * **Key Operations**: Injects secrets (`MONGO_URI`, `MONGO_PASS`), maps ports (8000, 6379, 27017, 7050-7054), and handles volume creation.
* **`deploy_addons_v2.sh`**: Deploys auxiliary services (MCP, Celery, Flower) utilizing the "God Image" strategy (reusing the main API image).
* **`guardian-pod-sovereign.yaml`**: The imperative Kubernetes-style YAML definition used by `podman play kube`. Defines the composite pod with containers: `redis`, `mongo`, `orderer`, `peer0`, `couchdb`, `sentinel-agent`, `api-gateway`.
* **`Containerfile.*`**: Specialized Dockerfiles for microservices (e.g., `Containerfile.mcp`, `Containerfile.celery`).
* **`upload_crypto.sh`**: Automates the transfer of Hyperledger Fabric cryptographic artifacts from the local machine to the remote node's `/opt/guardian/ledger`.
* **`generate_crypto.sh`**: Generates local MSP certificates and genesis blocks using `cryptogen` and `configtxgen`.

### 2. Operational Scripts (`scripts/`)

Helper scripts for building, verifying, and interacting with the remote environment.

* **`remote_build_v4.sh`**: Triggers a remote build and deployment sequence.
* **`verify_remote_infra.sh`**: Checks connectivity to the remote API and database.
* **`start-remote-api.sh`**: Specific logic to start the API Gateway on the remote host if not running.

## Deployment Process

The migration established the following verifiable workflow:

1. **Environment Sync**:
    * Configuration files updated via mass `sed` to point to `192.168.1.11` (Codebase-wide).
    * Verify `test_config.py` uses `192.168.1.11`.

2. **Infrastructure Launch**:

    ```bash
    cd infrastructure/podman
    ./deploy_sovereign.sh
    ./deploy_addons_v2.sh
    ```

3. **Cryptographic Bootstrap**:
    * If Fabric fails to start, regenerate and upload crypto materials:

        ```bash
        ./generate_crypto.sh
        ./upload_crypto.sh
        ```

4. **Verification**:
    * Check Service Status: `podman pod ps` (Should show `Running`).
    * API Health: `curl http://192.168.1.11:8000/health`.

## Key Configuration Changes

* **IP Address**: All hardcoded references to `192.168.1.83` replaced with `192.168.1.11`.
* **Registry**: Images are pulled from the insecure local registry `localhost:5000` (tunneled or direct).
* **Volumes**: Persistent storage mapped to `/media/villeneuve/Villeneuve/guardian/` on the host.

## Troubleshooting

* **MongoDB Crash Loop**: Often caused by permission issues on mapped volumes. Resolution: `chown -R 1001:1001` on host directory.
* **Service Unreachable**: Check `test_config.py` for valid IP and ensure `.env` files are synced.
