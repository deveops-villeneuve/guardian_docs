---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_d96a1b_MIKROTIK_CONFIG"
original_path: "infrastructure/kubernetes/helm/guardian/MIKROTIK_CONFIG.md"
migration_date: "2026-01-31"
---

# Mikrotik Config

> *From 📙 O Território Físico | Source: `infrastructure/kubernetes/helm/guardian/MIKROTIK_CONFIG.md`*

---

# MikroTik RouterOS Configuration - Guardian K8s Cluster

## Overview

5x MikroTik RouterBOARD 750 r2 configurados para:

- Edge Router/Firewall
- VLAN Switching
- Load Balancing  
- HA/Failover

---

## MK1 - Edge Router/Firewall

```routeros
# ============================================
# MK1 - EDGE ROUTER / FIREWALL
# ============================================

# Identity
/system identity set name=MK1-EDGE

# Reset interfaces
/interface ethernet
set [ find default-name=ether1 ] name=ether1-wan
set [ find default-name=ether2 ] name=ether2-lb
set [ find default-name=ether3 ] name=ether3-ha
set [ find default-name=ether4 ] name=ether4-admin
set [ find default-name=ether5 ] name=ether5-spare

# WAN IP (DHCP or Static)
/ip address
add address=192.168.0.2/24 interface=ether1-wan comment="WAN"

# LAN IPs
/ip address
add address=192.168.1.1/24 interface=ether2-lb comment="LB Link"
add address=192.168.2.1/24 interface=ether3-ha comment="HA Link"
add address=192.168.100.1/24 interface=ether4-admin comment="Admin"

# NAT Masquerade
/ip firewall nat
add chain=srcnat out-interface=ether1-wan action=masquerade

# DNS
/ip dns set servers=8.8.8.8,8.8.4.4 allow-remote-requests=yes

# Firewall - Basic Protection
/ip firewall filter
add chain=input action=accept connection-state=established,related
add chain=input action=accept protocol=icmp
add chain=input action=accept in-interface=ether4-admin
add chain=input action=drop in-interface=ether1-wan
add chain=forward action=accept connection-state=established,related
add chain=forward action=drop connection-state=invalid

# Port Forward - K8s API (6443)
/ip firewall nat
add chain=dstnat dst-port=6443 protocol=tcp in-interface=ether1-wan \
    action=dst-nat to-addresses=192.168.1.10 to-ports=6443 comment="K8s API"

# Port Forward - Ingress HTTP/HTTPS
/ip firewall nat
add chain=dstnat dst-port=80 protocol=tcp in-interface=ether1-wan \
    action=dst-nat to-addresses=192.168.1.100 to-ports=80 comment="Ingress HTTP"
add chain=dstnat dst-port=443 protocol=tcp in-interface=ether1-wan \
    action=dst-nat to-addresses=192.168.1.100 to-ports=443 comment="Ingress HTTPS"

# VRRP (Master Priority 100)
/interface vrrp
add interface=ether2-lb name=vrrp-mgmt vrid=10 priority=100 \
    authentication=ah password=guardian2024

# Default Route
/ip route
add dst-address=0.0.0.0/0 gateway=192.168.0.1
```

---

## MK2 - VLAN Switch Management

```routeros
# ============================================
# MK2 - MANAGEMENT SWITCH (VLAN 10)
# ============================================

# Identity
/system identity set name=MK2-MGMT

# Reset interfaces
/interface ethernet
set [ find default-name=ether1 ] name=ether1-uplink
set [ find default-name=ether2 ] name=ether2-master
set [ find default-name=ether3 ] name=ether3-workers-a
set [ find default-name=ether4 ] name=ether4-workers-b
set [ find default-name=ether5 ] name=ether5-workers-c

# Bridge
/interface bridge
add name=br-mgmt vlan-filtering=yes

# Bridge Ports
/interface bridge port
add bridge=br-mgmt interface=ether1-uplink pvid=10
add bridge=br-mgmt interface=ether2-master pvid=10
add bridge=br-mgmt interface=ether3-workers-a pvid=10
add bridge=br-mgmt interface=ether4-workers-b pvid=10
add bridge=br-mgmt interface=ether5-workers-c pvid=10

# VLAN Configuration
/interface bridge vlan
add bridge=br-mgmt tagged=ether1-uplink vlan-ids=10
add bridge=br-mgmt untagged=ether2-master,ether3-workers-a,ether4-workers-b,ether5-workers-c vlan-ids=10

# Management IP
/ip address
add address=192.168.1.2/24 interface=br-mgmt comment="MGMT Switch IP"

# Default Gateway
/ip route
add dst-address=0.0.0.0/0 gateway=192.168.1.1
```

---

## MK3 - VLAN Switch Data/CNI

```routeros
# ============================================
# MK3 - DATA SWITCH (VLAN 20)
# ============================================

# Identity
/system identity set name=MK3-DATA

# Reset interfaces
/interface ethernet
set [ find default-name=ether1 ] name=ether1-uplink
set [ find default-name=ether2 ] name=ether2-master
set [ find default-name=ether3 ] name=ether3-workers-a
set [ find default-name=ether4 ] name=ether4-workers-b
set [ find default-name=ether5 ] name=ether5-workers-c

# Bridge
/interface bridge
add name=br-data vlan-filtering=yes

# Bridge Ports
/interface bridge port
add bridge=br-data interface=ether1-uplink pvid=20
add bridge=br-data interface=ether2-master pvid=20
add bridge=br-data interface=ether3-workers-a pvid=20
add bridge=br-data interface=ether4-workers-b pvid=20
add bridge=br-data interface=ether5-workers-c pvid=20

# VLAN Configuration
/interface bridge vlan
add bridge=br-data tagged=ether1-uplink vlan-ids=20
add bridge=br-data untagged=ether2-master,ether3-workers-a,ether4-workers-b,ether5-workers-c vlan-ids=20

# Data Network IP (for management only)
/ip address
add address=10.0.0.2/24 interface=br-data comment="DATA Switch IP"
```

---

## MK4 - Load Balancer

```routeros
# ============================================
# MK4 - LOAD BALANCER (PCC)
# ============================================

# Identity
/system identity set name=MK4-LB

# Reset interfaces
/interface ethernet
set [ find default-name=ether1 ] name=ether1-edge
set [ find default-name=ether2 ] name=ether2-mgmt
set [ find default-name=ether3 ] name=ether3-data
set [ find default-name=ether4 ] name=ether4-spare
set [ find default-name=ether5 ] name=ether5-spare

# IP Addresses
/ip address
add address=192.168.1.3/24 interface=ether2-mgmt comment="MGMT"
add address=10.0.0.3/24 interface=ether3-data comment="DATA"

# Virtual IP for Ingress LB
/ip address
add address=192.168.1.100/24 interface=ether2-mgmt comment="Ingress VIP"

# Load Balancing with PCC (Per Connection Classifier)
# Distributes traffic to 3 ingress controller replicas

/ip firewall mangle
# Mark connections to distribute
add chain=prerouting dst-address=192.168.1.100 protocol=tcp dst-port=80,443 \
    action=mark-connection new-connection-mark=lb-conn passthrough=yes \
    per-connection-classifier=src-address-and-port:3/0

add chain=prerouting connection-mark=lb-conn action=mark-routing \
    new-routing-mark=to-worker-1

add chain=prerouting dst-address=192.168.1.100 protocol=tcp dst-port=80,443 \
    action=mark-connection new-connection-mark=lb-conn2 passthrough=yes \
    per-connection-classifier=src-address-and-port:3/1

add chain=prerouting connection-mark=lb-conn2 action=mark-routing \
    new-routing-mark=to-worker-2

add chain=prerouting dst-address=192.168.1.100 protocol=tcp dst-port=80,443 \
    action=mark-connection new-connection-mark=lb-conn3 passthrough=yes \
    per-connection-classifier=src-address-and-port:3/2

add chain=prerouting connection-mark=lb-conn3 action=mark-routing \
    new-routing-mark=to-worker-3

# NAT for Load Balancing
/ip firewall nat
add chain=dstnat dst-address=192.168.1.100 dst-port=80,443 protocol=tcp \
    routing-mark=to-worker-1 action=dst-nat to-addresses=192.168.1.11

add chain=dstnat dst-address=192.168.1.100 dst-port=80,443 protocol=tcp \
    routing-mark=to-worker-2 action=dst-nat to-addresses=192.168.1.12

add chain=dstnat dst-address=192.168.1.100 dst-port=80,443 protocol=tcp \
    routing-mark=to-worker-3 action=dst-nat to-addresses=192.168.1.13

# Masquerade
/ip firewall nat
add chain=srcnat action=masquerade

# Default Gateway
/ip route
add dst-address=0.0.0.0/0 gateway=192.168.1.1
```

---

## MK5 - HA/Failover (VRRP Backup)

```routeros
# ============================================
# MK5 - HA / FAILOVER (VRRP BACKUP)
# ============================================

# Identity
/system identity set name=MK5-HA

# Reset interfaces
/interface ethernet
set [ find default-name=ether1 ] name=ether1-edge
set [ find default-name=ether2 ] name=ether2-mgmt
set [ find default-name=ether3 ] name=ether3-data
set [ find default-name=ether4 ] name=ether4-admin
set [ find default-name=ether5 ] name=ether5-spare

# IP Addresses
/ip address
add address=192.168.1.4/24 interface=ether2-mgmt comment="MGMT"
add address=10.0.0.4/24 interface=ether3-data comment="DATA"
add address=192.168.2.2/24 interface=ether1-edge comment="HA Link"
add address=192.168.100.2/24 interface=ether4-admin comment="Admin"

# VRRP (Backup Priority 50)
/interface vrrp
add interface=ether2-mgmt name=vrrp-mgmt vrid=10 priority=50 \
    authentication=ah password=guardian2024

# Same NAT/Firewall rules as MK1 (activated on failover)
/ip firewall nat
add chain=srcnat out-interface=ether1-edge action=masquerade disabled=yes

# Netwatch - Monitor MK1 and take over
/tool netwatch
add host=192.168.1.1 interval=5s timeout=3s \
    down-script="/ip firewall nat enable [find comment=failover]" \
    up-script="/ip firewall nat disable [find comment=failover]"

# Default Gateway
/ip route
add dst-address=0.0.0.0/0 gateway=192.168.2.1
```

---

## Aplicação das Configurações

```bash
# Via SSH ou Winbox
# 1. Conecte ao MikroTik (padrão 192.168.88.1)
# 2. Copie e cole cada bloco de configuração
# 3. Ou use:
/system reset-configuration no-defaults=yes skip-backup=yes run-after-reset=flash/config.rsc
```

## Diagrama Final

```mermaid
flowchart TB
    ISP["🌐 ISP"] --> MK1["MK1<br/>Edge/FW<br/>192.168.1.1"]
    
    MK1 --> MK4["MK4<br/>Load Balancer<br/>VIP: 192.168.1.100"]
    MK1 <-.-> MK5["MK5<br/>HA Backup"]
    
    MK4 --> MK2["MK2<br/>MGMT Switch<br/>VLAN 10"]
    MK4 --> MK3["MK3<br/>DATA Switch<br/>VLAN 20"]
    
    MK5 -.-> MK2
    MK5 -.-> MK3
    
    MK2 --> MASTER["k8s-master<br/>192.168.1.10"]
    MK2 --> W1["workers<br/>192.168.1.11-19"]
    
    MK3 --> MASTER_D["k8s-master<br/>10.0.0.10"]
    MK3 --> W1_D["workers<br/>10.0.0.11-19"]
```
