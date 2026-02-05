---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_c344e4_QUICK_START"
original_path: "infrastructure/kubernetes/docs/QUICK_START.md"
migration_date: "2026-01-31"
---

# Quick Start

> *From 📙 O Território Físico | Source: `infrastructure/kubernetes/docs/QUICK_START.md`*

---

# Kubernetes - Quick Start

## 5 Minutos para Rodar

```bash
# 1. Verificar cluster
kubectl cluster-info

# 2. Deploy
cd infrastructure/kubernetes
./scripts/deploy.sh

# 3. Verificar pods
kubectl get pods -n guardian-agent

# 4. Port-forward para testar
kubectl port-forward svc/api-gateway 8000:8000 -n guardian-agent

# 5. Testar (em outro terminal)
curl http://localhost:8000/health
```

## Verificar Status

```bash
# Pods
kubectl get pods -n guardian-agent

# Services
kubectl get svc -n guardian-agent

# Todos os recursos
kubectl get all -n guardian-agent
```

## Remover

```bash
./scripts/undeploy.sh
```

## Próximos Passos

- Leia o [README.md](./README.md) completo
- Configure secrets em produção
- Configure Ingress com TLS
- Considere Horizontal Pod Autoscaler
