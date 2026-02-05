---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_365773_K8S_LAB_SETUP"
original_path: "Project_Documentations/05_infrastructure/K8S_LAB_SETUP.md"
migration_date: "2026-01-31"
---

# K8S Lab Setup

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/K8S_LAB_SETUP.md`*

---

# Guardian Agent - Kubernetes Lab Setup (High Performance / Low Resources)

> **Hardware Target**: Core i5/i7, 16GB RAM, 250GB SSD.
> **Goal**: Run Guardian Agent Enterprise efficiently without OOM (Out Of Memory).

## 1. The Strategy: "The Lean Monolith"

With **16GB RAM**, memory is your most precious resource. Running a standard multi-node Kubernetes cluster (setup via kubeadm) will consume 2-4GB just for control plane overhead.

**Our Choice: K3s (Lightweight Kubernetes)**

- **Overhead**: < 512MB RAM.
- **Architecture**: Single-Node Cluster (Master + Worker merged).
- **Container Runtime**: Containerd (native).

---

## 2. Recommended Configuration

### Operating System

- **Distro**: Ubuntu 22.04 LTS or Fedora Server.
- **Swap**: **ENABLED**.
  - *Standard K8s demands Swap OFF. K3s tolerates it.*
  - *Recommendation*: 8GB Swap File (Safety net for OOM spikes).

```bash
# Verify Swap
sudo swapon --show
# Set swappiness to 10 (prefer RAM, but use disk if desperate)
echo "vm.swappiness=10" | sudo tee -a /etc/sysctl.conf
sudo sysctl -p
```

### Installation (K3s)

Install K3s disabling unnecessary active components to save RAM (we replace generic ingress/lb if needed, but Traefik default is fine for dev).

```bash
curl -sfL https://get.k3s.io | sh -s - \
  --write-kubeconfig-mode 644 \
  --disable-cloud-controller \
  --kubelet-arg="eviction-hard=memory.available<500Mi" \
  --kubelet-arg="eviction-soft=memory.available<1Gi" \
  --kubelet-arg="eviction-soft-grace-period=memory.available=2m"
```

### 2.1 Topology Strategy: Why 1 Node?

For your hardware (16GB RAM total), **Single Node is the only performant option.**

| Topology | Resources Used by Overhead | Resources Left for Apps | Verdict |
| :--- | :--- | :--- | :--- |
| **Single Node (Recommended)** | 1x OS + K3s = **~5 GB** | **~11 GB** | ✅ **Viable** for Guardian Agent |
| **2 Nodes (1 Master + 1 Worker)** | 2x OS + K3s = **~9 GB** | **~7 GB** | ⚠️ **Cramped** (Minimal Profile only) |
| **3 Nodes (HA Control Plane)** | 3x OS + K8s = **~14 GB** | **~2 GB** | ❌ **Impossible** (OOM Crash) |

> **Analogy**: You have a small pizza (16 slices). If you invite 3 friends (nodes) to the party, each one eats 4 slices just to show up. You have almost nothing left for the actual meal (the application).

### 2.2 FAQ: "Can I run 1 Master + 3 Workers inside my PC?"

**SHORT ANSWER: NO.**

If you try to create 4 Virtual Machines (1 Master + 3 Workers) on your 16GB RAM PC:

1. **Overhead**: 4 VMs * 2GB (Linux Kernel+System) = **8GB Lost immediately**.
2. **K8s Overhead**: 4 Nodes * 500MB = **2GB Lost**.
3. **Remaining**: ~2GB for your desktop execution.
4. **Result**: Your PC will freeze (swap thrashing) and the cluster will fail.

**The Golden Rule for 16GB RAM**: **Run K3s on Bare Metal (directly on your Linux)**. Do not use VMs (VirtualBox/VMware) unless absolutely necessary, and if you do, use **only ONE VM** with 12GB+ RAM assigned to it.

### 2.3 Concept: Aggregated RAM vs. Single Pod (The "Tetris" Rule)

> **User Question**: *"Does the RAM sum up? If I have 5 machines of 16GB, do I have an 80GB entity?"*

**Answer: No and Yes.**

1. **No (For a Single App)**: A single container/pod CANNOT use more RAM than the node it runs on.
    - *Example*: If you have a massive AI Model needing **24GB RAM**, it **CANNOT** run on your cluster of 16GB nodes. It will stay `Pending` forever. It does not "split" across machines.
2. **Yes (For the Cluster)**: You have **80GB of Total Capacity** to fit *many small apps*.
    - *Example*: You can run 40 apps that use 2GB each. The scheduler plays "Tetris" to fit them onto the available nodes.

### 2.4 Scenario: 5 Physical Machines (16GB each) -> **The Dream Lab** 🚀

If you have 5 physical PCs with 16GB RAM each, you have a **Production-Grade Cluster**.

**Recommended Topology:**

- **Node 1 (Master)**: Control Plane + api-gateway + Redis.
- **Node 2 (Worker)**: Core Services + MongoDB.
- **Node 3 (Worker):** AI Services (Heavy RAM).
- **Node 4 (Worker):** Scanner Infrastructure.
- **Node 5 (Worker):** Extra Capacity / Chaos Testing.

**Verdict**: This setup is **Excellent**. You can run the *entire* Guardian Agent stack (Full Profile) comfortably spread across these nodes.

---

## 3. Resource Partitioning (The "Math")

**Total RAM**: 16 GB
**OS + Desktop Evironment**: -4 GB (Generous estimate for Gnome/KDE)
**K3s Overhead**: -1 GB
**Available for Apps**: **~11 GB**

### Guardian Agent Deployment Profiles

#### A. Minimal Profile (Dev Mode) - ✅ **RECOMMENDED**

- **RAM Usage**: ~2 GB
- **Components**: API Gateway, Core, Redis, MongoDB.
- **Workers**: Run on-demand (Celery) or locally outside k8s.
- **Capacity**: Leaves 9GB for IDEs (VS Code/Cursor), Browser, and Slack.

#### B. Full Stack (Staging Mode) - ⚠️ **CAUTION**

- **RAM Usage**: ~10.5 GB
- **Components**: All 15 microservices.
- **Risk**: Approaching OOM if browsing heavily concurrently.
- **Recommendation**: Close browser tabs or use `Profile A`.

---

## 4. Storage Class (Local Path)

For a single-node lab, specialized CSI drivers (Longhorn/Rook) consume too much CPU/RAM.
Use the default **Local Path Provisioner** (comes with K3s).

- **Performance**: Native SSD speed.
- **Cost**: Near zero overhead.
- **Path**: `/var/lib/rancher/k3s/storage`.

---

## 5. Network (Ingress)

K3s installs **Traefik** by default.

- **Domain**: `guardian.localhost` => `127.0.0.1`
- **Dashboard**: Enables easy visualization of routes.

### /etc/hosts setup

```text
127.0.0.1   api.guardian.localhost
127.0.0.1   dashboard.guardian.localhost
```

---

## 6. Monitoring (The Lightweight Stack)

Do NOT install the full Prometheus/Grafana stack via Operator (takes ~2GB+ RAM).
Use **Metrics Server** (lightweight) + **K9s** (CLI Tool).

1. **Metrics Server**: Included in K3s (or easy addon).
2. **Visualization**: Use `k9s` in your terminal. It consumes negligible resources.

```bash
# Install K9s
brew install k9s  # external
# Run
k9s
```

## 7. Next Steps

1. **Install K3s**: Run the command in section 2.
2. **Copy Config**: `export KUBECONFIG=/etc/rancher/k3s/k3s.yaml`
3. **Deploy Guardian**:

   ```bash
   kubectl apply -f infrastructure/podman/pod/guardian-pod-microservices.yaml
   # Note: You might need to convert Podman YAML to K8s Deployment YAML
   # (Podman generates K8s Pod YAMLs, which work, but Deployments are better).
   ```
