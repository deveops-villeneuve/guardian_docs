---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_a2883d_NETWORK_POLICIES"
original_path: "Project_Documentations/04_Architecture/03_technology/NETWORK_POLICIES.md"
migration_date: "2026-01-31"
---

# Network Policies

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/NETWORK_POLICIES.md`*

---

# 🌐 Network Policies

> **Zero Trust Network - Firewall do Kubernetes**

O Guardian Agent usa Network Policies para bloquear movimentação lateral e permitir apenas comunicações autorizadas.

---

## 🎯 Princípio: Zero Trust

```
┌─────────────────────────────────────────────────────────────┐
│                    ZERO TRUST NETWORK                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Default: DENY ALL                                          │
│                                                              │
│  Liberações explícitas:                                     │
│  ✅ Ingress Controller → Guardian Agent (porta 8080)        │
│  ✅ Guardian Agent → AWS (porta 443)                        │
│  ✅ Guardian Agent → PostgreSQL (porta 5432)                │
│  ✅ Guardian Agent → DNS (porta 53)                         │
│                                                              │
│  ❌ Todo o resto: BLOQUEADO                                 │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 📄 network-policy.yaml

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: guardian-agent-shield
  namespace: security-tools
spec:
  # Aplica ao Guardian Agent
  podSelector:
    matchLabels:
      app: guardian-agent

  # Controla entrada E saída
  policyTypes:
    - Ingress
    - Egress

  # ---------------------------------------------------------
  # INGRESS: Quem pode falar COMIGO?
  # ---------------------------------------------------------
  ingress:
    # Frontend interno pode chamar
    - from:
        - podSelector:
            matchLabels:
              app: guardian-frontend
      ports:
        - protocol: TCP
          port: 8080

    # Ingress Controller (para CLI externo)
    - from:
        - namespaceSelector:
            matchLabels:
              kubernetes.io/metadata.name: ingress-nginx
      ports:
        - protocol: TCP
          port: 8080

  # ---------------------------------------------------------
  # EGRESS: Com quem EU posso falar?
  # ---------------------------------------------------------
  egress:
    # DNS (ESSENCIAL!)
    - to:
        - namespaceSelector:
            matchLabels:
              kubernetes.io/metadata.name: kube-system
        - podSelector:
            matchLabels:
              k8s-app: kube-dns
      ports:
        - protocol: UDP
          port: 53
        - protocol: TCP
          port: 53

    # PostgreSQL (RDS)
    - ports:
        - protocol: TCP
          port: 5432

    # AWS APIs (HTTPS)
    - ports:
        - protocol: TCP
          port: 443
```

---

## 🛡️ Proteção contra Lateral Movement

```
┌─────────────────────────────────────────────────────────────┐
│                    CLUSTER PROTEGIDO                         │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Pod Malicioso         Guardian Agent                       │
│  ┌─────────────┐       ┌─────────────┐                      │
│  │ Wordpress   │──────X│ Guardian    │                      │
│  │ Vulnerável  │ BLOCK │ Agent       │                      │
│  └─────────────┘       └─────────────┘                      │
│                                                              │
│  Se um hacker invadir outro pod no cluster,                 │
│  ele NÃO consegue se conectar ao Guardian Agent.            │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 📋 Regras Explicadas

### Ingress (Entrada)

| Origem | Porta | Motivo |
|--------|-------|--------|
| `guardian-frontend` | 8080 | UI interna |
| `ingress-nginx` | 8080 | CLI externo via LoadBalancer |

### Egress (Saída)

| Destino | Porta | Motivo |
|---------|-------|--------|
| `kube-dns` | 53 | Resolução de nomes |
| Qualquer | 5432 | RDS PostgreSQL |
| Qualquer | 443 | AWS APIs (Secrets Manager, S3) |

---

## 🔧 Aplicando a Política

```bash
kubectl apply -f network-policy.yaml

# Verificar
kubectl get networkpolicy -n security-tools
```

---

## 🧪 Testando o Bloqueio

```bash
# De dentro de um pod NÃO autorizado:
kubectl exec -it outro-pod -- curl http://guardian-agent:8080/health

# Resultado esperado:
# curl: (7) Failed to connect - Connection refused
```

---

## 🔗 Referências

- [K8S_SECURITY_DEPLOYMENT.md](./K8S_SECURITY_DEPLOYMENT.md)
- [OBSERVABILITY_PLG.md](./OBSERVABILITY_PLG.md)

---

*Atualizado: 2026-01-02 | Release 06*
