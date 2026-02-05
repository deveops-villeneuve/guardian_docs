# K3s Migration - Jenkins Soberano

> **Sprint 53** | Guardian Agent Enterprise v2.6 | Issue #440

## 📋 Visão Geral

Manifestos Kubernetes para migração do Jenkins Soberano de Podman para K3s, com suporte a HPA FinOps-aware e networking zero trust.

---

## 📁 Manifestos

### 1. Guardian Jenkins Deployment

**Arquivo:** `jenkins/infra/k3s/guardian-jenkins-deployment.yaml`

Inclui:

- `PersistentVolumeClaim` - 50Gi para jenkins_home
- `ConfigMap` - JCasC configuration
- `Deployment` - Jenkins Master (1 replica)
- `Service` - ClusterIP + NodePort
- `ServiceAccount` + `ClusterRole` + `ClusterRoleBinding`

### 2. HPA FinOps-Aware

**Arquivo:** `jenkins/infra/k3s/hpa-finops.yaml`

```yaml
metrics:
- type: Resource
  resource:
    name: cpu
    target:
      type: Utilization
      averageUtilization: 70
- type: External
  external:
    metric:
      name: jenkins_queue_length
    target:
      type: AverageValue
      averageValue: "5"
```

### 3. Ingress + NetworkPolicy

**Arquivo:** `jenkins/infra/k3s/ingress-network.yaml`

- Traefik Ingress para `jenkins.guardian.local`
- NetworkPolicy para isolamento namespace

---

## 🚀 Deployment

```bash
# Aplicar manifestos
kubectl apply -f jenkins/infra/k3s/guardian-jenkins-deployment.yaml
kubectl apply -f jenkins/infra/k3s/hpa-finops.yaml
kubectl apply -f jenkins/infra/k3s/ingress-network.yaml

# Verificar status
kubectl get pods -n guardian-jenkins
kubectl get hpa -n guardian-jenkins
```

---

## 🔗 Referências

- [guardian-jenkins-deployment.yaml](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/infra/k3s/guardian-jenkins-deployment.yaml)
- [hpa-finops.yaml](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/infra/k3s/hpa-finops.yaml)
- [ingress-network.yaml](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/infra/k3s/ingress-network.yaml)
