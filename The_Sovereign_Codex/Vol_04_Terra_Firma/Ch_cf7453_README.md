---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_cf7453_README"
original_path: "Project_Documentations/05_infrastructure/antigravity/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/antigravity/README.md`*

---

# Antigravity K8s Cell

> **The Sovereign Organism for Kubernetes Control**

Antigravity is the autonomous control plane for Guardian Agent Enterprise's Kubernetes operations. It implements a biomimetic security model where privileges decay over time and the system operates as a living organism rather than static infrastructure.

## 🏗️ Architecture

```
antigravity/
├── cmd/controller/          # Entry point for K8s controller
├── internal/
│   ├── k8s/
│   │   ├── admission/       # Validating Webhook (The Wall)
│   │   ├── tokens/decay/    # RBAC Biological Decay
│   │   └── ebpf/            # Kernel-level monitoring (future)
│   ├── heritage/            # Dead Man's Switch protocol
│   └── logic/               # Python AI processor (future)
├── pkg/
│   ├── k8sclient/           # Kubernetes client singleton
│   ├── config/              # Config loaders
│   └── dna/                 # Hardware DNA binding (future)
└── configs/
    ├── sovereign.yaml       # Global sovereignty rules
    ├── clusters.yaml        # Multi-cluster definitions
    └── profiles/            # RBAC decay profiles
```

## 🚀 Quick Start

### Prerequisites

- Kubernetes 1.28+
- `kubectl` configured with cluster access
- cert-manager (for webhook certificates)

### Deployment

```bash
# Create namespace
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/deployment.yaml

# Apply RBAC
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/rbac_sovereign.yaml

# Deploy ConfigMap
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/configmap_sovereign.yaml

# Deploy webhook and services
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/admission_webhook.yaml
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/service.yaml

# Deploy controller
kubectl apply -f infrastructure/kubernetes/manifests/antigravity/deployment.yaml
```

### Verify Installation

```bash
kubectl get pods -n antigravity-system
kubectl get validatingwebhookconfigurations
```

## ⚙️ Configuration

### Sovereignty Levels

| Level | Description |
|-------|-------------|
| `ABSOLUTE` | Full cluster control, all features enabled |
| `MONITORED` | Observation mode, webhook in warn-only |
| `DELEGATED` | Partial control, deferred to external systems |

### RBAC Decay Tiers

| Tier | Initial TTL | Decay Rate | Min Remaining |
|------|-------------|------------|---------------|
| `cluster-admin` | 4h | 25%/tick | 10% |
| `namespace-admin` | 8h | 15%/tick | 20% |
| `developer` | 24h | 10%/tick | 30% |
| `viewer` | 7d | 5%/tick | 50% |

## 🛡️ Security Features

### Admission Control (The Wall)

- Blocks privileged containers by default
- Requires resource limits on all pods
- Whitelist-based registry enforcement
- Blocks host network/PID namespace access

### Break-Glass Protocol

Automatic panic mode triggers:

- 3 unauthorized exec attempts in 60s
- Any privilege escalation attempt
- 10 suspicious network patterns in 30s

### Heritage Plan (Dead Man's Switch)

- Heartbeat every 24 hours
- Max silence: 120 days
- Multi-phase succession: Warning (50%) → Critical (75%) → Succession (100%)

## 📊 Observability

- **Metrics**: Prometheus endpoint on `:9090/metrics`
- **Logs**: JSON format to stdout
- **Tracing**: OTLP exporter support

## 📚 Related Documents

- [Sovereignty Manifest](./SOVEREIGNTY_MANIFEST.md) - Philosophical foundation
- [TUI Cheatsheet](./CHEATSHEET.md) - Quick reference for terminal UI
- [Seeds K8S](../../Project_Documentations/03_infrastructure/Seeds%20K8S.md) - Original specification
