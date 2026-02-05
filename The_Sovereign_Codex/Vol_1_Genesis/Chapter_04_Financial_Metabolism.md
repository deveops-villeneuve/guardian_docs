---
codex: Guardian Agent Enterprise
volume: "Vol_1_Genesis"
volume_title: "Gênese & Estratégia"
chapter: 4
chapter_title: "Financial Metabolism"
original_source: "07_FINOPS_MODULE.md"
migration_date: "2026-01-31"
semantic_tags:
  - guardian
  - sovereign
  - cloud-security
  - 1-genesis
---

# Chapter 4: Financial Metabolism

> *From 📕 Gênese & Estratégia*

---

# 📊 FinOps Module - Financial Sovereignty

> **Controle Ativo de Custos AWS com Burn Rate Monitoring e Telegram Bot**

---

## 🎯 Conceito Central

O FinOps no Guardian Agent não é apenas **reporting** - é **Controle Ativo**.
O sistema pode se desligar ou degradar features automaticamente para economizar dinheiro.

```
┌─────────────────────────────────────────────────────────────────┐
│                    FINANCIAL SOVEREIGNTY                         │
│                                                                  │
│   "O Guardião respeita o orçamento. Se o custo exceder           │
│    o limite, ele entra em auto-preservação."                     │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🏗️ Arquitetura FinOps

```mermaid
flowchart TB
    subgraph AWS["☁️ AWS"]
        CE[Cost Explorer]
        CW[CloudWatch]
        SNS[SNS Topic]
    end

    subgraph GUARDIAN["🛡️ Guardian Agent"]
        BRA[Burn Rate Alarms<br>CloudFormation]
        NH[Notification Handler<br>Go]
        TB[Telegram Bot<br>Go]
        RD[(Redis<br>Feature Flags)]
    end

    subgraph ACTIONS["⚡ Actions"]
        A1[Notify Admin]
        A2[Degrade Features]
        A3[Stop Resources]
    end

    CE --> CW
    CW --> BRA
    BRA -->|Alarm Triggered| SNS
    SNS -->|JSON Payload| NH
    NH --> TB
    TB --> RD
    TB --> A1
    RD --> A2
    A2 --> A3
```

---

## 🔥 O Tríade de Controle

### 1. 📡 O Sensor (CloudFormation Alarms)

**Arquivo**: `infrastructure/AWS/Cloudformation/Master_HA_Resilience.yaml`

```yaml
BurnRateMetricFilter:
  Type: AWS::Logs::MetricFilter
  Properties:
    FilterPattern: ""
    MetricNamespace: "Guardian/FinOps"

BurnRateCriticalAlarm:
  Type: AWS::CloudWatch::Alarm
  Properties:
    AlarmName: "Guardian-BurnRate-Critical"
    Threshold: 1000  # $1000/month
```

| Alarme | Threshold | Ação |
|--------|-----------|------|
| `BurnRateWarning` | > $500/mês projetado | Notificação amarela |
| `BurnRateCritical` | > $1000/mês projetado | Notificação vermelha + possível shutdown |

---

### 2. 🧠 O Cérebro (Notification Handler)

**Arquivo**: `src/api/services/notification_handler.go`

```go
func handleAWSAlert(payload SNSMessage) {
    // Se for um alerta de Burn Rate Crítico
    if strings.Contains(snsMsg.Subject, "BurnRateCriticalAlarm") {
        // Formatar para Telegram
        message := formatCriticalAlert(payload)

        // Enviar alerta
        telegramBot.Send(adminChatID, message)

        // Opcionalmente, degradar features
        redis.Set("guardian:feature:EXPENSIVE_SCANS", "off")
    }
}
```

**Responsabilidades**:

- Receber JSON payload do SNS
- Parsear "AlarmName" e determinar severidade
- Formatar mensagem para o Telegram Bot
- Atualizar Redis com feature flags

---

### 3. ✋ A Mão (Telegram Bot)

**Arquivo**: `src/bot/feature_flags.go`

```go
// Comandos disponíveis
/status         // Mostra estado atual e custo estimado
/feature FLAG on|off  // Liga/desliga um recurso
/help           // Lista comandos
```

**Fluxo de Diálogo**:

```
User: /status
Bot:  📊 Guardian Agent FinOps
      ------------------------
      🔥 Burn Rate: $12.50/h (Proj: $9,000/mo)
      ✅ Alarms: ACTIVE
      ✅ Auto-Remediation: ACTIVE

User: /feature FINOPS_ALARMS off
Bot:  ⚠️ CONFIRM: Disable FINOPS_ALARMS?
      Reply /confirm to proceed.

User: /confirm
Bot:  🛑 FINOPS_ALARMS set to OFF.
      Redis Key `guardian:feature:FINOPS_ALARMS` updated.
```

---

## 📉 Burn Rate Calculator

**Arquivo**: `src/finance/burn_rate.go`

```go
type BurnRateStats struct {
    RemainingCredits   float64
    ConsumptionPerHour float64
    Tier               string
}

func CalculateBurnRate(stats BurnRateStats) (float64, string) {
    remainingHours := stats.RemainingCredits / stats.ConsumptionPerHour
    remainingDays := remainingHours / 24.0

    status := "NORMAL"
    if remainingDays < 7 {
        status = "CRÍTICO (Reabastecimento Necessário)"
    } else if remainingDays < 30 {
        status = "ALERTA (Planejar Recarga)"
    }

    return remainingDays, status
}
```

**Thresholds**:

| Dias Restantes | Status | Cor |
|----------------|--------|-----|
| < 7 dias | 🔴 CRÍTICO | Red |
| < 30 dias | 🟡 ALERTA | Yellow |
| > 30 dias | 🟢 NORMAL | Green |

---

## 🎚️ Feature Flags (Redis)

O Telegram Bot controla features via Redis:

```
guardian:feature:FINOPS_ALARMS     = on|off
guardian:feature:EXPENSIVE_SCANS   = on|off
guardian:feature:AUTO_REMEDIATION  = on|off
guardian:feature:AI_PREDICTIONS    = on|off
```

**Leitura no código**:

```go
isEnabled := redis.Get("guardian:feature:EXPENSIVE_SCANS") == "on"
if !isEnabled {
    return errors.New("Feature disabled by FinOps control")
}
```

---

## 📱 Dashboard Design

**Ref**: `Project_Documentations/05_Design/17_FINOPS_DASHBOARD.md`

```
┌────────────────────────────────────────────────────────────┐
│  📊 Guardian Agent FinOps Dashboard                        │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  🔥 Burn Rate: $12.50/h    │  Projeção: $9,000/mês        │
│  ██████████░░░░░░░░░░░░░   │  90% do budget                │
│                                                            │
│  📈 Trend (7d)             │  💰 Budget                     │
│  ████▄▃▂▁                  │  $10,000/mês                  │
│                                                            │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ ⚠️ ALERT: EC2 cost spike in us-east-1               │   │
│  │ Value: $500.00 | Threshold: $100.00                 │   │
│  │ [🔴 STOP INSTANCES] [🔇 MUTE 1h]                    │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                            │
│  Feature Flags:                                            │
│  ✅ FINOPS_ALARMS     ✅ AUTO_REMEDIATION                  │
│  ✅ EXPENSIVE_SCANS   ⚪ AI_PREDICTIONS                    │
│                                                            │
└────────────────────────────────────────────────────────────┘
```

---

## 🚀 Como Ativar

### Via CLI

```bash
# Habilitar FinOps durante deploy
guardian deploy --enable-finops

# Isso configura:
# - CloudWatch Alarms
# - SNS Topic
# - Telegram Bot webhook
```

### Via Terraform

```hcl
module "guardian" {
  source = "./infrastructure/terraform/guardian"

  enable_finops        = true
  finops_budget        = 1000  # $1000/month
  telegram_chat_id     = "123456789"
}
```

---

## ⚠️ Limitações Conhecidas

| Limitação | Motivo | Workaround |
|-----------|--------|------------|
| Latência de 6-12h nos alertas | AWS Cost Explorer delay | Use CloudWatch Billing para alertas mais rápidos |
| Sem integração Slack | Não implementado ainda | Use Telegram ou webhooks |
| Sem rollback automático | Safety first | Admin deve confirmar re-enable |

---

## 📚 Arquivos Relacionados

| Arquivo | Propósito |
|---------|-----------|
| `infrastructure/AWS/Cloudformation/Master_HA_Resilience.yaml` | Alarmes CloudFormation |
| `src/finance/burn_rate.go` | Cálculo de burn rate |
| `src/api/services/notification_handler.go` | Handler de alertas SNS |
| `src/bot/feature_flags.go` | Telegram Bot + Redis |
| `infrastructure/kubernetes/manifests/deployments/api-gateway-patch.yaml` | Env vars (BURN_RATE_THRESHOLD) |

---

## 🔗 Referências

- `K3S_HYBRID_ARCHITECTURE.md`
- [14_FINOPS_ARCHITECTURE.md](../15_Knowledge/NotebookLM/14_FINOPS_ARCHITECTURE.md)
- [17_FINOPS_DASHBOARD.md](../05_Design/17_FINOPS_DASHBOARD.md)

---

*Atualizado em 2026-01-02*
*"Financial Sovereignty: Respect the Budget. Use Burn Rate Alarms to trigger self-preservation."*
