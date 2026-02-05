---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_06fed6_ARCHITECTURE"
original_path: "Project_Documentations/05_infrastructure/antigravity/ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Architecture

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/antigravity/ARCHITECTURE.md`*

---

# Antigravity K8s Cell - Architecture Documentation

## Overview

The **Antigravity K8s Cell** is the sovereign control plane for Kubernetes clusters within the Guardian Agent Enterprise ecosystem. It implements a biomimetic security model where privileges decay over time and the system operates as a living organism rather than static infrastructure.

---

## Core Principles

| Principle | Description |
|-----------|-------------|
| **Biological Decay** | All RBAC permissions expire over time, requiring conscious renewal |
| **Fail-Closed** | Admission webhooks never fail open - safety over availability |
| **Kernel Truth** | eBPF observes actual kernel behavior, not API abstractions |
| **Planned Succession** | Heritage protocol ensures system continuity beyond operator lifespan |

---

## Architecture Layers

```
┌─────────────────────────────────────────────────────────────────┐
│                        CONTROL PLANE                            │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐              │
│  │  Admission  │  │  RBAC       │  │  Heritage   │              │
│  │  Webhook    │  │  Decay      │  │  Protocol   │              │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘              │
│         │                │                │                      │
│         └────────────────┼────────────────┘                      │
│                          │                                       │
│                   ┌──────┴──────┐                                │
│                   │ Controller  │                                │
│                   │   Main      │                                │
│                   └──────┬──────┘                                │
├──────────────────────────┼──────────────────────────────────────┤
│                    DATA PLANE                                    │
├──────────────────────────┼──────────────────────────────────────┤
│  ┌─────────────┐  ┌──────┴──────┐  ┌─────────────┐              │
│  │  K8s        │  │  Config     │  │  TUI        │              │
│  │  Client     │  │  Loaders    │  │  Interface  │              │
│  └─────────────┘  └─────────────┘  └─────────────┘              │
├─────────────────────────────────────────────────────────────────┤
│                   OBSERVATION LAYER                              │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐              │
│  │  Metrics    │  │  eBPF       │  │  Alerts     │              │
│  │  Prometheus │  │  Probes     │  │  Telegram   │              │
│  └─────────────┘  └─────────────┘  └─────────────┘              │
└─────────────────────────────────────────────────────────────────┘
```

---

## Component Details

### 1. Admission Webhook

**Purpose**: Validate all resource creation/modification before it happens.

**Policies**:

- Block privileged containers
- Require resource limits (CPU/memory)
- Whitelist container registries
- Block host network/PID access

**Files**:

- `internal/k8s/admission/webhook.go`
- `infrastructure/kubernetes/manifests/antigravity/admission_webhook.yaml`

### 2. RBAC Decay Controller

**Purpose**: Implement biological decay of permissions over time.

**Decay Tiers**:

| Tier | Initial TTL | Decay Rate | Min Remaining |
|------|-------------|------------|---------------|
| cluster-admin | 4h | 25%/tick | 10% |
| namespace-admin | 8h | 15%/tick | 20% |
| developer | 24h | 10%/tick | 30% |
| viewer | 7d | 5%/tick | 50% |

**Files**:

- `internal/k8s/tokens/decay/controller.go`
- `configs/profiles/*.yaml`

### 3. Heritage Protocol

**Purpose**: Dead man's switch for system succession.

**Phases**:

1. **NORMAL**: Regular heartbeats every 24h
2. **WARNING**: 50% of max silence (60 days)
3. **CRITICAL**: 75% of max silence (90 days)
4. **SUCCESSION**: 100% - initiates handover

**Files**:

- `internal/heritage/controller.go`
- `configs/sovereign.yaml` (heritage section)

### 4. TUI Interface

**Purpose**: Terminal-based control and monitoring.

**Views**:

1. Dashboard - Cluster overview
2. Admission - Webhook decisions
3. Tokens - RBAC decay status
4. Heritage - Succession status
5. Alerts - Notifications

**Files**:

- `internal/tui/app.go`
- `internal/tui/views/dashboard.go`

---

## Configuration Files

### sovereign.yaml

Main configuration for the organism:

- Identity & hardware DNA binding
- RBAC decay tiers
- Admission policies
- Break-glass triggers
- Heritage settings
- Alert channels

### clusters.yaml

Multi-cluster management:

- Cluster definitions
- Federation settings
- Failover policy
- Secrets sync

---

## Kubernetes Resources

| Resource | Purpose |
|----------|---------|
| `ClusterRole` | Sovereign permissions |
| `ServiceAccount` | Controller identity |
| `ValidatingWebhook` | Admission control |
| `Deployment` | HA controller |
| `Service` | Webhook endpoint |
| `NetworkPolicy` | Network isolation |
| `PodDisruptionBudget` | HA protection |

---

## Security Model

```
                    ┌─────────────────┐
                    │  Hardware DNA   │
                    │  (CPUID Bind)   │
                    └────────┬────────┘
                             │
              ┌──────────────┼──────────────┐
              │              │              │
      ┌───────┴───────┐ ┌────┴────┐ ┌───────┴───────┐
      │  Admission    │ │  RBAC   │ │   Heritage    │
      │  Control      │ │  Decay  │ │   Protocol    │
      └───────────────┘ └─────────┘ └───────────────┘
              │              │              │
              └──────────────┼──────────────┘
                             │
                    ┌────────┴────────┐
                    │  Break-Glass    │
                    │  (XDP Panic)    │
                    └─────────────────┘
```

---

## File Inventory

```
src/antigravity/
├── cmd/controller/main.go          # Entry point
├── configs/
│   ├── sovereign.yaml              # Main config
│   ├── clusters.yaml               # Multi-cluster
│   └── profiles/                   # RBAC profiles
├── internal/
│   ├── k8s/
│   │   ├── admission/webhook.go    # Admission control
│   │   └── tokens/decay/controller.go
│   ├── heritage/controller.go      # Dead man's switch
│   └── tui/
│       ├── app.go                  # TUI main
│       └── views/dashboard.go      # View components
├── pkg/
│   ├── k8sclient/client.go         # K8s singleton
│   └── config/
│       ├── sovereign.go            # Config types
│       ├── sovereign_test.go       # Tests (8)
│       ├── clusters.go             # Cluster config
│       └── clusters_test.go        # Tests (9)
├── go.mod                          # Dependencies
└── go.sum                          # Lock file

infrastructure/kubernetes/manifests/antigravity/
├── rbac_sovereign.yaml
├── admission_webhook.yaml
├── configmap_sovereign.yaml
├── deployment.yaml
└── service.yaml

docs/antigravity/
├── README.md
├── SOVEREIGNTY_MANIFEST.md
├── CHEATSHEET.md
└── ARCHITECTURE.md (this file)
```

---

## Deployment

```bash
# 1. Create namespace
kubectl create namespace antigravity-system

# 2. Apply RBAC
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/rbac_sovereign.yaml

# 3. Deploy config
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/configmap_sovereign.yaml

# 4. Deploy webhook and services
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/admission_webhook.yaml
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/service.yaml

# 5. Deploy controller
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/deployment.yaml
```

---

## Roadmap

- [x] Core controller structure
- [x] Config loaders with tests
- [x] Admission webhook
- [x] RBAC decay controller
- [x] Heritage protocol
- [x] TUI skeleton
- [ ] eBPF probes (kernel monitoring)
- [ ] Telegram integration
- [ ] Multi-cluster federation
- [ ] Vault integration
