---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_c4aed7_K8S_SECURITY_DEPLOYMENT"
original_path: "Project_Documentations/04_Architecture/03_technology/K8S_SECURITY_DEPLOYMENT.md"
migration_date: "2026-01-31"
---

# K8S Security Deployment

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/04_Architecture/03_technology/K8S_SECURITY_DEPLOYMENT.md`*

---

# 🛡️ Kubernetes Security Deployment

> **Manifesto de Deploy com Travas de Segurança Hardcore**

Este documento define o Deployment Kubernetes do Guardian Agent com todas as proteções de segurança enterprise.

---

## 🎯 Princípios de Segurança

```
┌─────────────────────────────────────────────────────────────┐
│                    DEFENSE IN DEPTH                          │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  1. Non-Root User:     Não roda como root                   │
│  2. Read-Only FS:      Disco imutável                       │
│  3. Drop Capabilities: Zero permissões de kernel            │
│  4. Resource Limits:   Evita OOMKill dos vizinhos           │
│  5. Health Probes:     Auto-healing                         │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 📄 deployment.yaml Completo

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: guardian-agent
  namespace: security-tools
  labels:
    app: guardian-agent
    tier: backend
spec:
  replicas: 3
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1
      maxUnavailable: 0  # Zero downtime
  selector:
    matchLabels:
      app: guardian-agent
  template:
    metadata:
      labels:
        app: guardian-agent
    spec:
      # ---------------------------------------------------------
      # SEGURANÇA NÍVEL POD
      # ---------------------------------------------------------
      securityContext:
        runAsUser: 65532        # UID 'nonroot' do Distroless
        runAsGroup: 65532
        runAsNonRoot: true      # K8s bloqueia se tentar rodar como root
        fsGroup: 65532

      containers:
        - name: guardian-agent
          image: "registry/guardian-agent:v1.0.0"
          imagePullPolicy: Always

          # -------------------------------------------------------
          # SEGURANÇA NÍVEL CONTAINER
          # -------------------------------------------------------
          securityContext:
            allowPrivilegeEscalation: false  # Bloqueia sudo/setuid
            readOnlyRootFilesystem: true     # Disco imutável
            capabilities:
              drop: ["ALL"]                  # Remove TODAS as capabilities

          # -------------------------------------------------------
          # RECURSOS (QoS Guaranteed)
          # -------------------------------------------------------
          resources:
            requests:
              cpu: "250m"
              memory: "256Mi"
            limits:
              cpu: "1000m"
              memory: "512Mi"

          # -------------------------------------------------------
          # HEALTH PROBES (Auto-Healing)
          # -------------------------------------------------------
          livenessProbe:
            httpGet:
              path: /healthz
              port: 8080
            initialDelaySeconds: 5
            periodSeconds: 10

          readinessProbe:
            httpGet:
              path: /ready
              port: 8080
            initialDelaySeconds: 5
            periodSeconds: 10

          # -------------------------------------------------------
          # ENVIRONMENT (Segredos via ARN)
          # -------------------------------------------------------
          env:
            - name: AWS_REGION
              value: "us-east-1"
            - name: SECRET_ARN
              value: "arn:aws:secretsmanager:us-east-1:123456:secret:prod/db"

          ports:
            - containerPort: 8080
              name: http

          # -------------------------------------------------------
          # VOLUME PARA /tmp (Read-Only FS precisa de escrita)
          # -------------------------------------------------------
          volumeMounts:
            - name: tmp-volume
              mountPath: /tmp

      volumes:
        - name: tmp-volume
          emptyDir: {}
```

---

## 🔐 Explicação das Travas

### 1. `readOnlyRootFilesystem: true`

```
Hacker tenta: wget malware.sh -O /app/malware.sh
Resultado:    ❌ Read-only file system

Hacker tenta: echo "hack" > /etc/passwd
Resultado:    ❌ Read-only file system
```

### 2. `capabilities: drop: ["ALL"]`

Sem capabilities, o container não pode:

- Fazer raw network (ping, packet sniffing)
- Mudar dono de arquivos (chown)
- Montar sistemas de arquivos
- Modificar hora do sistema

### 3. `allowPrivilegeEscalation: false`

Mesmo que exista um binário setuid no container, o kernel ignora.

---

## 📊 Quality of Service (QoS)

| Recurso | Request | Limit |
|---------|---------|-------|
| CPU | 250m | 1000m |
| Memory | 256Mi | 512Mi |

- **Request**: Garante recursos mínimos
- **Limit**: Mata processo se exceder (proteção do cluster)

---

## 🔄 Rolling Update Zero Downtime

```yaml
strategy:
  type: RollingUpdate
  rollingUpdate:
    maxSurge: 1        # Sobe 1 novo antes de matar velho
    maxUnavailable: 0  # Sempre mantém pods rodando
```

---

## 🔗 Referências

- [DISTROLESS_CONTAINERS.md](./DISTROLESS_CONTAINERS.md)
- [NETWORK_POLICIES.md](./NETWORK_POLICIES.md)

---

*Atualizado: 2026-01-02 | Release 06*
