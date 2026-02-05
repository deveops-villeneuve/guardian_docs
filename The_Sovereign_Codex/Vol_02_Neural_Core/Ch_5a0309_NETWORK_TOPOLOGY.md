---
codex: Guardian Agent Enterprise
volume: "Vol_02_Neural_Core"
volume_title: "A Mente da Máquina"
chapter_id: "Ch_5a0309_NETWORK_TOPOLOGY"
original_path: "infrastructure/kubernetes/helm/guardian/NETWORK_TOPOLOGY.md"
migration_date: "2026-01-31"
---

# Network Topology

> *From 📗 A Mente da Máquina | Source: `infrastructure/kubernetes/helm/guardian/NETWORK_TOPOLOGY.md`*

---

# Guardian K8s Cluster - Network Topology

## Arquitetura Híbrida: MikroTik + SFP+ 10G

### Componentes

- **5x MikroTik RB750r2** (Edge, LB, Switches, HA)
- **1x Switch SFP+ 10G** (8 portas - Backbone)
- **1x Master Node** + **9x Worker Nodes**

---

## Diagrama Principal

```mermaid
flowchart TB
    subgraph INTERNET["🌐 Internet"]
        ISP["ISP Router"]
    end

    subgraph EDGE["🛡️ Edge Layer (MikroTik)"]
        MK1["MK1 - Edge/Firewall<br/>192.168.1.1<br/>NAT, Firewall, VRRP"]
        MK5["MK5 - HA Backup<br/>192.168.1.4<br/>VRRP Slave"]
    end

    subgraph LB["⚖️ Load Balancer"]
        MK4["MK4 - L4 LB<br/>VIP: 192.168.1.100<br/>PCC Load Balance"]
    end

    subgraph BACKBONE["🔷 10G Backbone (SFP+ Switch)"]
        SFP["Switch SFP+ 10G<br/>8 portas"]
    end

    subgraph CLUSTER["☸️ Kubernetes Cluster"]
        MASTER["k8s-master-01<br/>10G: SFP+ Port 1<br/>1G: 192.168.1.10"]
        
        subgraph WORKERS["Workers"]
            W1["worker-01<br/>SFP+ Port 2"]
            W2["worker-02<br/>SFP+ Port 3"]
            W3["worker-03<br/>SFP+ Port 4"]
            W4["worker-04<br/>SFP+ Port 5"]
            W5["worker-05<br/>SFP+ Port 6"]
            W6["worker-06"]
            W7["worker-07"]
            W8["worker-08"]
            W9["worker-09"]
        end
    end

    subgraph MGMT["📡 Management (MikroTik)"]
        MK2["MK2 - MGMT Switch<br/>VLAN 10<br/>192.168.1.0/24"]
    end

    ISP --> MK1
    MK1 <-.-> MK5
    MK1 --> MK4
    MK5 -.-> MK4
    MK4 --> SFP
    MK4 --> MK2
    
    SFP --> MASTER
    SFP --> W1
    SFP --> W2
    SFP --> W3
    SFP --> W4
    SFP --> W5
    
    MK2 --> MASTER
    MK2 --> W6
    MK2 --> W7
    MK2 --> W8
    MK2 --> W9
```

---

## Alocação de Portas SFP+ 10G

| Porta | Conecta a | IP Data | Velocidade |
|-------|-----------|---------|------------|
| **1** | k8s-master-01 | 10.0.0.10 | 10 Gbps |
| **2** | k8s-worker-01 | 10.0.0.11 | 10 Gbps |
| **3** | k8s-worker-02 | 10.0.0.12 | 10 Gbps |
| **4** | k8s-worker-03 | 10.0.0.13 | 10 Gbps |
| **5** | k8s-worker-04 | 10.0.0.14 | 10 Gbps |
| **6** | k8s-worker-05 | 10.0.0.15 | 10 Gbps |
| **7** | MK4 Uplink | - | 1G SFP |
| **8** | Storage/NAS | 10.0.0.100 | 10 Gbps |

---

## MikroTik Network (100M Management)

| Device | IP | Função |
|--------|-----|--------|
| MK1 | 192.168.1.1 | Edge Router/Firewall |
| MK2 | 192.168.1.2 | MGMT Switch VLAN 10 |
| MK4 | 192.168.1.3 | Load Balancer |
| MK5 | 192.168.1.4 | HA/Failover |

---

## IPs dos Nodes

### Management Network (192.168.1.0/24)

| Node | IP | NIC |
|------|-----|-----|
| k8s-master-01 | 192.168.1.10 | eth0 (1G) |
| k8s-worker-01 | 192.168.1.11 | eth0 (1G) |
| k8s-worker-02 | 192.168.1.12 | eth0 (1G) |
| k8s-worker-03 | 192.168.1.13 | eth0 (1G) |
| k8s-worker-04 | 192.168.1.14 | eth0 (1G) |
| k8s-worker-05 | 192.168.1.15 | eth0 (1G) |
| k8s-worker-06 | 192.168.1.16 | eth0 (1G) |
| k8s-worker-07 | 192.168.1.17 | eth0 (1G) |
| k8s-worker-08 | 192.168.1.18 | eth0 (1G) |
| k8s-worker-09 | 192.168.1.19 | eth0 (1G) |

### Data Network (10.0.0.0/24) - 10G SFP+

| Node | IP | NIC |
|------|-----|-----|
| k8s-master-01 | 10.0.0.10 | SFP+ (10G) |
| k8s-worker-01 | 10.0.0.11 | SFP+ (10G) |
| k8s-worker-02 | 10.0.0.12 | SFP+ (10G) |
| k8s-worker-03 | 10.0.0.13 | SFP+ (10G) |
| k8s-worker-04 | 10.0.0.14 | SFP+ (10G) |
| k8s-worker-05 | 10.0.0.15 | SFP+ (10G) |
| Storage/NAS | 10.0.0.100 | SFP+ (10G) |

---

## Traffic Flow

```mermaid
flowchart LR
    subgraph EXTERNAL["External"]
        USER["👤 User"]
    end

    subgraph EDGE["Edge (100M)"]
        FW["MK1 Firewall"]
        LB["MK4 LB"]
    end

    subgraph BACKBONE["Backbone (10G)"]
        SFP["SFP+ Switch"]
    end

    subgraph K8S["K8s (10G)"]
        POD1["Pod A"]
        POD2["Pod B"]
        STORAGE["Ceph/NFS"]
    end

    USER -->|"HTTPS"| FW
    FW -->|"NAT"| LB
    LB -->|"PCC"| SFP
    SFP -->|"10G"| POD1
    POD1 <-->|"10G"| POD2
    POD1 <-->|"10G"| STORAGE
```

---

## Custo Total

| Item | Qtd | Preço | Total |
|------|-----|-------|-------|
| MikroTik RB750r2 | 5 | R$150 | R$750 |
| Switch SFP+ 10G | 1 | R$800 | R$800 |
| SFP+ DAC 10G 1m | 8 | R$50 | R$400 |
| **TOTAL** | | | **R$1.950** |

---

## Netplan Config (Nodes)

```yaml
# /etc/netplan/00-installer-config.yaml
network:
  version: 2
  ethernets:
    # Management (1G RJ45)
    eth0:
      addresses: [192.168.1.1X/24]
      routes:
        - to: default
          via: 192.168.1.1
      nameservers:
        addresses: [8.8.8.8, 1.1.1.1]
    
    # Data (10G SFP+)
    enp3s0f0:  # Nome pode variar
      addresses: [10.0.0.1X/24]
      mtu: 9000  # Jumbo frames
```
