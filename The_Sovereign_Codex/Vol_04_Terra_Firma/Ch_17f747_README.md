---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_17f747_README"
original_path: "infrastructure/kubernetes/manifests/devsecops/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/kubernetes/manifests/devsecops/README.md`*

---

# DevSecOps Kubernetes Manifests

> Manifests organizados por componente para deploy modular

## Estrutura

```
devsecops/
├── 00-namespace/     # Namespace (aplicar primeiro)
├── 01-jenkins/       # CI/CD Master + Slaves
├── 02-sonarqube/     # Code Quality + PostgreSQL
├── 03-nexus/         # Artifact Repository
├── 04-registry/      # Container Registry
├── 05-prometheus/    # Metrics Collection
├── 06-grafana/       # Dashboards
├── 07-devlake/       # DORA Metrics
├── 08-argocd/        # GitOps
└── 09-ingress/       # External Access
```

## Deploy

### Deploy Completo (ordem correta)

```bash
kubectl apply -f 00-namespace/
kubectl apply -f 01-jenkins/
kubectl apply -f 02-sonarqube/
kubectl apply -f 03-nexus/
kubectl apply -f 04-registry/
kubectl apply -f 05-prometheus/
kubectl apply -f 06-grafana/
kubectl apply -f 07-devlake/
kubectl apply -f 08-argocd/
kubectl apply -f 09-ingress/
```

### Deploy por Script

```bash
for dir in */; do kubectl apply -f "$dir"; done
```

## Serviços

| Serviço | Porta | Host (Ingress) |
|---------|-------|----------------|
| Jenkins | 8080 | jenkins.local |
| SonarQube | 9000 | sonar.local |
| Nexus | 8081 | nexus.local |
| Registry | 5000 | - |
| Prometheus | 9090 | prometheus.local |
| Grafana | 3000 | grafana.local |
| DevLake | 4000 | devlake.local |
| ArgoCD | 8080 | argocd.local |

## Verificação

```bash
kubectl get pods -n devsecops
kubectl get svc -n devsecops
kubectl get ingress -n devsecops
```
