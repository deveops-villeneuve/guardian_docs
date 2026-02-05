---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_c3c57a_DEPLOYMENT_CHECKLIST"
original_path: "infrastructure/kubernetes/helm/guardian/DEPLOYMENT_CHECKLIST.md"
migration_date: "2026-01-31"
---

# Deployment Checklist

> *From 📙 O Território Físico | Source: `infrastructure/kubernetes/helm/guardian/DEPLOYMENT_CHECKLIST.md`*

---

# Guardian Agent Enterprise - K8s Deployment Checklist

## Pre-requisitos

### 1. Cluster Kubernetes

- [ ] K3s ou Seeds cluster instalado
- [ ] `kubectl` configurado e acessível
- [ ] Nodes com mínimo 4GB RAM cada
- [ ] StorageClass configurado (para PVCs)

### 2. Container Registry

- [ ] Registry acessível (escolher uma opção):
  - [ ] **GHCR**: `ghcr.io/deveops-villeneuve`
  - [ ] **Local**: `192.168.1.11:5000`
  - [ ] **DockerHub**: `docker.io/<org>`
- [ ] Images construídas e pushadas:
  - [ ] `guardian-api:v4.0.7`
  - [ ] `guardian-mcp:v4.0.7`
  - [ ] `guardian-bot:v4.0.7`
  - [ ] `guardian-antigravity:v4.0.7`
  - [ ] `guardian-sentinel:v4.0.7`
- [ ] ImagePullSecret criado (se registry privado)

### 3. HashiCorp Vault (Opcional, Recomendado)

- [ ] Vault instalado no cluster ou externo
- [ ] Kubernetes auth method configurado
- [ ] Secrets criados em:
  - [ ] `secret/data/guardian/mongodb`
  - [ ] `secret/data/guardian/redis`
  - [ ] `secret/data/guardian/jwt`
  - [ ] `secret/data/guardian/aws`
  - [ ] `secret/data/guardian/telegram`
- [ ] Policy `guardian` criada
- [ ] ServiceAccount binding configurado

### 4. Networking

- [ ] Ingress Controller instalado (nginx/traefik)
- [ ] Cert-Manager (para TLS automático)
- [ ] DNS configurado para `api.guardian.local`
- [ ] LoadBalancer ou NodePort disponível

### 5. Secrets (se não usar Vault)

```bash
# MongoDB
kubectl create secret generic guardian-mongodb-secret \
  --namespace guardian-system \
  --from-literal=mongodb-root-password=<PASSWORD>

# Redis
kubectl create secret generic guardian-redis-secret \
  --namespace guardian-system \
  --from-literal=redis-password=<PASSWORD>

# App Secrets
kubectl create secret generic guardian-secrets \
  --namespace guardian-system \
  --from-literal=jwt-secret=<JWT_SECRET> \
  --from-literal=telegram-token=<BOT_TOKEN> \
  --from-literal=aws-access-key-id=<AWS_KEY> \
  --from-literal=aws-secret-access-key=<AWS_SECRET>
```

---

## Deploy Commands

```bash
# 1. Criar namespace
kubectl create namespace guardian-system

# 2. Atualizar dependências
helm dependency update ./infrastructure/kubernetes/helm/guardian

# 3. Deploy (dry-run)
helm install guardian ./infrastructure/kubernetes/helm/guardian \
  --namespace guardian-system --dry-run

# 4. Deploy (produção)
helm install guardian ./infrastructure/kubernetes/helm/guardian \
  --namespace guardian-system

# 5. Verificar
kubectl get pods -n guardian-system
kubectl get svc -n guardian-system
```

---

## Validação Pós-Deploy

- [ ] `guardian-api` pods running
- [ ] `guardian-worker` pods running
- [ ] `guardian-mcp` pods running
- [ ] `mongodb` StatefulSet ready
- [ ] `redis` StatefulSet ready
- [ ] Ingress respondendo
- [ ] Health checks passing
