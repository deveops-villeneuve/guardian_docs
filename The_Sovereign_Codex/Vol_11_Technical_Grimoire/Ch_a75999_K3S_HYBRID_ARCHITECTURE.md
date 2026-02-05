---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_a75999_K3S_HYBRID_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/03_technology/K3S_HYBRID_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# K3S Hybrid Architecture

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/K3S_HYBRID_ARCHITECTURE.md`*

---

# 🏗️ K3s Hybrid Architecture (Release 05)

> **Context**: Column 03 (Architecture) -> Infrastructure
> **Status**: Active (Production/Remote)

## 🗺️ Visão Geral

A arquitetura híbrida do Guardian Agent Enterprise (Release 05) combina a robustez do **K3s** (Kubernetes leve) para serviços core com a flexibilidade do **Podman** para builds e tarefas legadas. Todo o ambiente opera em um nó remoto dedicado.

| Componente | Detalhe |
|------------|---------|
| **Node IP** | `192.168.1.5` (Remote) |
| **Orquestrador** | K3s (k3s.io) |
| **Container Engine** | Containerd (K3s) + Podman (Builds) |
| **Ingress** | API Gateway (NodePort: 31306) |

---

## 🏛️ Topologia de Serviços

```mermaid
graph TD
    User((User/CLI)) -->|HTTP/31306| GLB[K3s LoadBalancer]
    GLB --> API[API Gateway]

    subgraph "K3s Cluster (guardian-agent)"
        API -->|Task| Redis[(Redis)]
        API -->|Data| Mongo[(MongoDB)]
        API -->|LLM| MCP[MCP Server]

        Worker[Celery Worker] -->|Consume| Redis
        Worker -->|Audit| Mongo
    end

    subgraph "FinOps Layer"
        CloudWatch[AWS CloudWatch] -->|Alarm| SNS[SNS Topic]
        SNS -->|Webhook| API
        API -->|Alert| Bot[Telegram Bot]
    end
```

## 🔌 Conectividade Híbrida

A comunicação entre o ambiente de desenvolvimento (Local) e o nó de produção (Remote) é transparente:

1. **Deploy**: Scripts `sshpass` executam comandos remotos.
2. **Imagens**: Builds locais (`podman build`) são exportados e importados no `k3s ctr` remoto.
3. **Acesso**:
    * API: `http://192.168.1.5:31306`
    * Redis: `192.168.1.5:31379` (NodePort)
    * Mongo: `192.168.1.5:31017` (NodePort)

## 💰 Componentes FinOps

Integrados à arquitetura para garantir sustentabilidade financeira:

* **Burn Rate Monitor**: Alarmes no CloudWatch disparam se o custo projetado exceder o budget.
* **Telegram Controller**: Bot (`src/bot`) que recebe comandos `/feature` para desligar recursos caros em tempo real via Feature Flag no Redis.
* **Notification Handler**: Endpoint `/webhook/aws` na API que processa alertas SNS e notifica via Telegram.

---

## 🔄 Ciclo de Vida (Release 05)

1. **Build**: `podman build -t localhost/api:local .`
2. **Transfer**: `podman save ... | ssh ... k3s ctr images import -`
3. **Deploy**: `kubectl rollout restart deployment/api-gateway`
4. **Monitor**: `kubectl get pods -w`

---

> Ver também: [WORKFLOW_CI_CD.md](./WORKFLOW_CI_CD.md) | [CONTAINER_ARCHITECTURE.md](./CONTAINER_ARCHITECTURE.md)
