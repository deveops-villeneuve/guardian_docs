---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_de0886_15_Knowledge_10_INFRA_DEPLOYMENT"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_10_INFRA_DEPLOYMENT.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 10 Infra Deployment

> *From 📙 O Território Físico | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_10_INFRA_DEPLOYMENT.md`*

---

# 10 - Infrastructure Deployment

> LLM Notebook Context | Release 05 | December 2025

## Purpose

This document details the **Hybrid Infrastructure** for Guardian Agent Enterprise.
Primary Production is on **K3s**.

## Topology (Release 05)

**Node IP**: `192.168.1.5`
**Orchestrator**: K3s (Lightweight Kubernetes)
**Namespace**: `guardian-agent`

### Services

| Service | Type | NodePort | Description |
|---------|------|----------|-------------|
| **API Gateway** | NodePort | `31306` | Main Entrypoint |
| **MongoDB** | NodePort | `31017` | Database Access |
| **Redis** | NodePort | `31379` | Cache/Queue |
| **MCP Server** | NodePort | `30500` | LLM Context |

---

## Deployment Strategy

### K3s (Production)

**Manifests**: `infrastructure/kubernetes/manifests`
**Command**: `kubectl apply -f infrastructure/kubernetes/manifests`

### Podman (Build/Legacy)

**Scripts**: `infrastructure/deployments/remote.sh`
**Role**: Used for building OCI images and pushing to K3s containerd.

### FinOps Integration

The infrastructure is monitored by CloudFormation Burn Rate Alarms.
If `BurnRate > $1000/h`, the Telegram Bot (`src/bot`) receives an alert via SNS.

---

## Verification

### Health Check

```bash
curl http://192.168.1.5:31306/health
```

### Access Points

- **API**: [http://192.168.1.5:31306](http://192.168.1.5:31306)
- **MCP**: [http://192.168.1.5:30500](http://192.168.1.5:30500)
