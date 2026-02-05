---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_43ae1e_17_FINOPS_DASHBOARD"
original_path: "Project_Documentations/05_Design/17_FINOPS_DASHBOARD.md"
migration_date: "2026-01-31"
---

# 17 Finops Dashboard

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/05_Design/17_FINOPS_DASHBOARD.md`*

---

# 📉 FinOps Dashboard & Interaction Design

> **Ref**: Materialização da Arquitetura `03_Architecture/infrastructure/K3S_HYBRID_ARCHITECTURE.md`
> **Status**: Ativo (Release 05)

## 🎯 Objetivo

Prover controle executivo imediato sobre os custos da AWS através de interfaces de "ChatOps" (Telegram) e painéis passivos (CloudWatch), eliminando a necessidade de login no console AWS para ações de emergência.

---

## 📱 Telegram Bot UI (`src/bot`)

O "Bot" não é apenas um notificador, é um **Controlador de Feature Flags**.

### Comandos de Interação

| Comando | Parâmetro | Descrição | Exemplo |
|---------|-----------|-----------|---------|
| `/status` | N/A | Mostra o estado atual das flags e custo estimado. | `/status` |
| `/feature` | `<flag>` `on\|off` | Liga/Desliga um recurso caro imediatamente. | `/feature FINOPS_ALARMS off` |
| `/help` | N/A | Lista comandos disponíveis. | `/help` |

### Fluxo de Diálogo (Mock)

```text
User: /status
Bot:  📊 Guardian Agent FinOps
      ------------------------
      🔥 Burn Rate: $12.50/h (Proj: $9,000/mo)
      ✅ Alarms: ACTIVE
      ✅ Auto-Remediation: ACTIVE

User: /feature FINOPS_ALARMS off
Bot:  ⚠️ CONFIRM: Disable FINOPS_ALARMS?
      This will stop cost alerts.
      Reply /confirm to proceed.

User: /confirm
Bot:  🛑 FINOPS_ALARMS set to OFF.
      Redis Key `guardian:feature:FINOPS_ALARMS` updated.
```

---

## 🚨 Sistema de Alertas (Visual)

O `NotificationHandler` (`src/api/services`) processa JSONs do SNS e os formata para leitura humana.

### Layout da Mensagem de Alerta

> **🚨 CRITICAL ALERT: AWS Cost Spike**
>
> **Service**: EC2 Instances
> **Region**: us-east-1
> **Value**: $500.00 (Threshold: $100.00)
> **Time**: 2025-12-30 04:30 UTC
>
> [🔴 STOP INSTANCES] (/stop_ec2_emergency)  [🔇 MUTE ALARM] (/mute_alarm_1h)

---

## 🎨 Material design & Cores

* **Critical (Burn Rate > 100%)**: 🔴 Red (`#FF0000`)
* **Warning (Burn Rate > 80%)**: 🟡 Yellow (`#FFCC00`)
* **Normal**: 🟢 SC Green (`#00FF00`)

---

## 🔗 Rastreabilidade

* **Implementação**: `src/bot/feature_flags.go`
* **API Handler**: `src/api/services/notification_handler.go`
* **Testes**: `tests/unit/src/bot/`
