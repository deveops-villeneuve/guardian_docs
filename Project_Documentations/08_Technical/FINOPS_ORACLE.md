# FinOps Oracle - Motor de Predição de Riscos

> **Sprint 53** | Guardian Agent Enterprise v2.6 | Issue #438

## 📋 Visão Geral

O **FinOps Oracle** calcula o **Revenue at Risk (RaR)** para cada componente do sistema, simulando o impacto financeiro de falhas e gerando relatórios semanais de "risco evitado".

---

## 🧮 Componentes

### 1. Risk Engine (`risk_engine.py`)

Calcula o risco financeiro de mudanças.

```python
from jenkins.core.finops.risk_engine import RiskOracleEngine

engine = RiskOracleEngine()
prediction = engine.predict_risk("guardian-api", "minor", context={
    "test_coverage": 0.85,
    "last_incident_days": 30,
    "active_users": 1000
})

print(prediction.revenue_at_risk)  # "R$ 12.450,00"
print(prediction.risk_score)       # 0.45
print(prediction.verdict)          # "APPROVE"
```

### 2. Disaster Simulator (`disaster_simulator.py`)

Simula cenários de falha e calcula impacto em cascata.

```python
from jenkins.core.finops.disaster_simulator import DisasterSimulator

sim = DisasterSimulator()
impact = sim.simulate_failure("guardian-api", duration_hours=2)

print(impact.total_loss)           # "R$ 24.900,00"
print(impact.cascade_components)   # ["mcp", "panopticon"]
```

### 3. Weekly Report (`weekly_report.py`)

Gera relatório consolidado para Telegram.

```python
from jenkins.core.finops.weekly_report import WeeklyReportGenerator

gen = WeeklyReportGenerator()
report = gen.generate_full_report(healing_events)
# Envia para Telegram
```

---

## 📊 Métricas

| Métrica | Descrição | Peso |
|---------|-----------|------|
| `test_coverage` | Cobertura de testes | 0.25 |
| `deployment_frequency` | Frequência de deploys | 0.15 |
| `mttr` | Mean Time To Recovery | 0.20 |
| `change_failure_rate` | Taxa de falhas | 0.25 |
| `lead_time` | Tempo de entrega | 0.15 |

---

## 🔗 Referências

- [risk_engine.py](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/core/finops/risk_engine.py)
- [Jenkinsfile.finops](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/pipelines/Jenkinsfile.finops)
