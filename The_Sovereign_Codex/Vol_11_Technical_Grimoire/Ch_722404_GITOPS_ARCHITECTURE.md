---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_722404_GITOPS_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/04_alm/GITOPS_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Gitops Architecture

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/04_alm/GITOPS_ARCHITECTURE.md`*

---

# 🔄 GitOps Architecture

> **Git como Fonte Única da Verdade**

O Guardian Agent Enterprise adota progressivamente o modelo **GitOps** para sincronização de estado entre Git e ambientes de deploy.

---

## 🎯 Conceito GitOps

```
┌─────────────────────────────────────────────────────────────┐
│                      GITOPS PRINCIPLE                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│        GIT REPOSITORY                ENVIRONMENT             │
│    ┌─────────────────┐           ┌─────────────────┐        │
│    │ Estado Desejado │    ═══>   │ Estado Atual    │        │
│    │ (Declarativo)   │   sync    │ (Runtime)       │        │
│    └─────────────────┘           └─────────────────┘        │
│                                                              │
│    O Agente GitOps garante: Atual == Desejado              │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🏗️ Arquitetura GitOps

```mermaid
flowchart TB
    subgraph GIT["📁 Git Repository"]
        INFRA[terraform/]
        K8S[k8s-manifests/]
        HELM[helm-charts/]
        CONFIG[config/]
    end

    subgraph CONTROLLER["🔄 GitOps Controller"]
        ARGO[ArgoCD]
        FLUX[Flux]
    end

    subgraph RUNTIME["🚀 Runtime"]
        K3S[K3s Cluster]
        PODS[Pods]
        SVC[Services]
    end

    GIT --> CONTROLLER
    CONTROLLER --> RUNTIME
    CONTROLLER -.-> |"Sync Status"| GIT
```

---

## 📋 Componentes GitOps

| Componente | Propósito | Status |
|------------|-----------|--------|
| **Git Repo** | Fonte da verdade | ✅ Ativo |
| **Terraform** | IaC para infraestrutura | ✅ Ativo |
| **K8s Manifests** | Definição de pods/services | ✅ Ativo |
| **ArgoCD** | Sincronização contínua | 🔜 Planejado |
| **Sealed Secrets** | Secrets criptografados | 🔜 Planejado |

---

## 🔄 Fluxo GitOps

### Sem GitOps (Push Model)

```
Developer → CI → Build → Push → Deploy
               (CI controla deploy)
```

### Com GitOps (Pull Model)

```
Developer → PR → Merge → Git
                            ↓
            ArgoCD detecta mudança
                            ↓
            ArgoCD aplica no cluster
                            ↓
            Slack/Telegram notifica
```

---

## 📂 Estrutura de Repositório

```
guardian_agent_enterprise/
├── src/                      # Código fonte
├── tests/                    # Testes
├── terraform/                # IaC (Infra)
│   ├── modules/
│   ├── environments/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── production/
│   └── main.tf
├── k8s/                      # Kubernetes Manifests
│   ├── base/                 # Kustomize base
│   ├── overlays/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── production/
│   └── argocd/
│       └── application.yaml
└── helm/                     # Helm Charts
    └── guardian-agent/
        ├── Chart.yaml
        ├── values.yaml
        └── templates/
```

---

## 🎯 ArgoCD Application

```yaml
# k8s/argocd/application.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: guardian-agent
  namespace: argocd
spec:
  project: default

  source:
    repoURL: https://github.com/deveops-villeneuve/guardian_agent_enterprise
    targetRevision: HEAD
    path: k8s/overlays/production

  destination:
    server: https://kubernetes.default.svc
    namespace: guardian

  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
```

---

## 🔐 Secrets Management (Sealed Secrets)

```bash
# Criar secret normal
kubectl create secret generic db-password \
  --from-literal=password=mypassword \
  --dry-run=client -o yaml > secret.yaml

# Selar com Sealed Secrets
kubeseal --format yaml < secret.yaml > sealed-secret.yaml

# Commitar sealed-secret.yaml (seguro!)
git add sealed-secret.yaml
git commit -m "chore: add sealed db password"
```

---

## 📊 Sync Status

| Ambiente | Repositório Path | Sync Status |
|----------|------------------|-------------|
| **Dev** | `k8s/overlays/dev` | Auto-sync |
| **Staging** | `k8s/overlays/staging` | Auto-sync |
| **Production** | `k8s/overlays/production` | Manual approve |

---

## 🔄 Rollback com GitOps

```bash
# Reverter deploy é reverter commit
git revert HEAD
git push

# ArgoCD detecta e sincroniza automaticamente
# Cluster volta ao estado anterior
```

---

## 📋 Benefícios GitOps

| Benefício | Descrição |
|-----------|-----------|
| **Auditoria** | Todo deploy é um commit |
| **Rollback** | `git revert` reverte deploy |
| **Consistência** | Estado declarativo |
| **Self-Healing** | Auto-correção de drift |
| **DR** | Reconstruir cluster do Git |

---

## 🔗 Referências

- [ALM_DEVSECOPS_STRATEGY.md](./ALM_DEVSECOPS_STRATEGY.md)
- `K3S_HYBRID_ARCHITECTURE.md`
- `CONTAINER_ARCHITECTURE.md`

---

*Atualizado: 2026-01-02 | Release 06*
