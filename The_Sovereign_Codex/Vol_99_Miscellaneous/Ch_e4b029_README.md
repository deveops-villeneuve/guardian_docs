---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_e4b029_README"
original_path: "examples/kubernetes/01_basic_deployment/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `examples/kubernetes/01_basic_deployment/README.md`*

---

# Guardian Agent - Kubernetes Basic Deployment

Este exemplo demonstra o deployment básico do Guardian Agent em Kubernetes.

## Pré-requisitos

- Kubernetes cluster (v1.28+)
- kubectl configurado
- Helm 3.x (opcional)

## Deploy

```bash
# Criar namespace
kubectl create namespace guardian-system

# Aplicar manifests
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl apply -f configmap.yaml

# Verificar status
kubectl get pods -n guardian-system
```

## Componentes

| Arquivo | Descrição |
|---------|-----------|
| `deployment.yaml` | Deployment do Guardian API |
| `service.yaml` | Service para exposição |
| `configmap.yaml` | Configurações |
