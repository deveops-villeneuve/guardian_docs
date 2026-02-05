---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_afcc44_README"
original_path: "infrastructure/kubernetes/docs/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/kubernetes/docs/README.md`*

---

# Guardian Agent Enterprise - Kubernetes Infrastructure

Documentação para deploy e operação em clusters Kubernetes (EKS, GKE, AKS, Minikube).

## Pré-requisitos

- kubectl 1.28+
- Acesso a um cluster Kubernetes
- Imagens buildadas e disponíveis (registry ou local)

## Quick Start

```bash
# 1. Build das imagens (se local)
cd ../docker && ./scripts/build.sh

# 2. Deploy no cluster
./scripts/deploy.sh

# 3. Verificar pods
kubectl get pods -n guardian-agent

# 4. Acesso local
kubectl port-forward svc/api-gateway 8000:8000 -n guardian-agent

# 5. Remover
./scripts/undeploy.sh
```

## Arquitetura

```
┌────────────────────────────────────────────────────────────────┐
│                    Kubernetes Cluster                          │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │                   Namespace: guardian-agent               │  │
│  │                                                           │  │
│  │  ┌─────────┐  ┌─────────┐                                │  │
│  │  │  Redis  │  │ MongoDB │  (StatefulSets)                │  │
│  │  │   svc   │  │   svc   │                                │  │
│  │  └────┬────┘  └────┬────┘                                │  │
│  │       │            │                                      │  │
│  │  ┌────┴────────────┴─────────────────────────┐           │  │
│  │  │         Internal Network                   │           │  │
│  │  └──┬───────────────┬───────────────┬────────┘           │  │
│  │     │               │               │                     │  │
│  │  ┌──┴──┐        ┌───┴───┐       ┌───┴───┐                │  │
│  │  │ API │        │Celery │       │  MCP  │                │  │
│  │  │Gate │        │Worker │       │Server │                │  │
│  │  │(2x) │        │ (2x)  │       │ (1x)  │                │  │
│  │  └──┬──┘        └───────┘       └───┬───┘                │  │
│  │     │                               │                     │  │
│  └─────┼───────────────────────────────┼─────────────────────┘  │
│        │                               │                        │
│  ┌─────┴─────┐                   ┌─────┴─────┐                 │
│  │ LoadBal.  │                   │  ClusterIP │                 │
│  │ :80→8000  │                   │   :9000    │                 │
│  └───────────┘                   └────────────┘                 │
└────────────────────────────────────────────────────────────────┘
```

## Estrutura de Manifests

```
manifests/
├── namespace.yaml       # Namespace guardian-agent
├── configmap.yaml       # Configurações
├── secrets.yaml         # Credenciais
├── deployments/
│   ├── api-gateway.yaml # API REST (2 replicas)
│   ├── celery-worker.yaml # Workers (2 replicas)
│   ├── mcp-server.yaml  # MCP Server
│   ├── mongodb.yaml     # Database
│   └── redis.yaml       # Cache/Broker
└── services/
    ├── api-gateway-svc.yaml  # + LoadBalancer
    ├── mcp-server-svc.yaml
    ├── mongodb-svc.yaml
    └── redis-svc.yaml
```

## Comandos Úteis

```bash
# Status geral
kubectl get all -n guardian-agent

# Logs de um pod
kubectl logs -f deploy/api-gateway -n guardian-agent

# Shell em um pod
kubectl exec -it deploy/api-gateway -n guardian-agent -- /bin/bash

# Port-forward para debug local
kubectl port-forward svc/api-gateway 8000:8000 -n guardian-agent

# Escalar deployment
kubectl scale deploy/celery-worker --replicas=4 -n guardian-agent

# Aplicar mudanças
kubectl apply -f manifests/ -n guardian-agent --recursive
```

## Configuração de Produção

### 1. Secrets via External Secrets Operator

```yaml
apiVersion: external-secrets.io/v1beta1
kind: ExternalSecret
metadata:
  name: guardian-aws-secrets
spec:
  secretStoreRef:
    name: aws-secrets-manager
    kind: ClusterSecretStore
  target:
    name: guardian-agent-secrets
  data:
    - secretKey: AWS_ACCESS_KEY_ID
      remoteRef:
        key: guardian-agent/aws
        property: access_key_id
```

### 2. Ingress com TLS

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: guardian-ingress
  annotations:
    cert-manager.io/cluster-issuer: letsencrypt-prod
spec:
  tls:
    - hosts:
        - api.guardian.example.com
      secretName: guardian-tls
  rules:
    - host: api.guardian.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: api-gateway
                port:
                  number: 8000
```

## EKS Deployment

Para deploy no AWS EKS, veja [EKS_DEPLOYMENT.md](./EKS_DEPLOYMENT.md)

## Troubleshooting

### Pod em CrashLoopBackOff
```bash
kubectl describe pod <pod-name> -n guardian-agent
kubectl logs <pod-name> -n guardian-agent --previous
```

### Problemas de conectividade
```bash
kubectl run debug --rm -it --image=busybox -n guardian-agent -- sh
# Dentro do pod:
wget -qO- http://api-gateway:8000/health
```
