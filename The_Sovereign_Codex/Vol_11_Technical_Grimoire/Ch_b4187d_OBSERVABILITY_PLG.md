---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_b4187d_OBSERVABILITY_PLG"
original_path: "Project_Documentations/04_Architecture/03_technology/OBSERVABILITY_PLG.md"
migration_date: "2026-01-31"
---

# Observability Plg

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/OBSERVABILITY_PLG.md`*

---

# 📊 Observability Stack (PLG)

> **Prometheus + Loki + Grafana para Visibilidade Total**

O Guardian Agent expõe métricas e logs estruturados para detecção proativa de problemas e bloqueios de rede.

---

## 🎯 Estratégia de Detecção

```
┌─────────────────────────────────────────────────────────────┐
│                    DETECÇÃO POR INFERÊNCIA                   │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Cliente (Frontend/CLI): Prometheus reporta erro 504        │
│  Servidor (Agent):       Prometheus mostra zero requisições │
│                                                              │
│  Veredito: Se cliente grita e servidor nem ouviu            │
│            → Bloqueio de NetworkPolicy                      │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔧 Instalação via Helm

```bash
# Repositórios oficiais
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

# Prometheus + Grafana
helm install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace

# Loki + Promtail (Logs)
helm install logging grafana/loki-stack \
  --namespace monitoring \
  --set promtail.enabled=true
```

---

## 📈 Expondo Métricas (Go)

```go
import (
    "github.com/prometheus/client_golang/prometheus/promhttp"
    "net/http"
)

func main() {
    // Endpoint de métricas
    http.Handle("/metrics", promhttp.Handler())
    go http.ListenAndServe(":2112", nil)

    // Resto da aplicação...
}
```

---

## 📈 Expondo Métricas (Python)

```python
from prometheus_client import start_http_server, Counter

# Métricas customizadas
REQUESTS = Counter('guardian_requests_total', 'Total requests')

def main():
    # Inicia servidor de métricas na porta 8000
    start_http_server(8000)

    # Resto da aplicação...
```

---

## 📄 ServiceMonitor (Prometheus Operator)

```yaml
apiVersion: monitoring.coreos.com/v1
kind: ServiceMonitor
metadata:
  name: guardian-agent-monitor
  namespace: monitoring
  labels:
    release: monitoring
spec:
  selector:
    matchLabels:
      app: guardian-agent
  namespaceSelector:
    matchNames:
      - security-tools
  endpoints:
    - port: http-metrics
      path: /metrics
      interval: 15s
```

---

## 📝 Logs Estruturados (JSON)

```json
{
  "level": "error",
  "time": "2026-01-02T15:00:00Z",
  "msg": "connection failed",
  "remote_ip": "10.0.1.50",
  "error": "dial tcp 10.0.1.20:5432: i/o timeout"
}
```

**Regra**: Sempre logs em JSON para stdout. Nunca arquivos!

---

## 📊 Dashboard Grafana

### Painel A: Taxa de Erros (Bloqueios)

**Query LogQL (Loki):**

```
{app="guardian-agent"} |= "i/o timeout" or "connection refused"
```

### Painel B: Tráfego de Entrada

**Query PromQL (Prometheus):**

```
sum(rate(http_requests_total{app="guardian-agent"}[5m]))
```

### Painel C: Restarts (OOMKill)

**Query PromQL:**

```
kube_pod_container_status_restarts_total{container="guardian-agent"}
```

---

## 🔔 Alertas

```yaml
# PrometheusRule
apiVersion: monitoring.coreos.com/v1
kind: PrometheusRule
metadata:
  name: guardian-alerts
spec:
  groups:
    - name: guardian
      rules:
        - alert: HighErrorRate
          expr: rate(http_requests_total{status="500"}[5m]) > 0.1
          for: 5m
          labels:
            severity: critical
          annotations:
            summary: "Alto taxa de erros no Guardian Agent"
```

---

## 🔗 Referências

- [K8S_SECURITY_DEPLOYMENT.md](./K8S_SECURITY_DEPLOYMENT.md)
- [NETWORK_POLICIES.md](./NETWORK_POLICIES.md)

---

*Atualizado: 2026-01-02 | Release 06*
