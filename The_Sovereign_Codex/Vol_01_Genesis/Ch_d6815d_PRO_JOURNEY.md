---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_d6815d_PRO_JOURNEY"
original_path: "Project_Documentations/14_Genesis/Canvas/journeys/PRO_JOURNEY.md"
migration_date: "2026-01-31"
---

# Pro Journey

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Canvas/journeys/PRO_JOURNEY.md`*

---

# 💼 Pro Tier Journey

> Jornada do usuário Pro - O Profissional

---

## Overview

| Aspecto | Valor |
|---------|-------|
| **Custo** | $49/mês |
| **Uso típico** | Semanal |
| **Objetivo** | Automatizar security reviews |
| **Ambiente** | AWS Real |

---

## 🗺️ Journey Map

```mermaid
journey
    title Jornada Pro Tier
    section Upgrade
      Decide upgrade: 5: Usuário
      Pagamento: 4: Usuário
      Tier atualizado: 5: Sistema
    section Setup AWS
      Gera AWS credentials: 4: Usuário
      Configura CLI: 5: Usuário
      Valida conexão: 5: Sistema
    section Uso Semanal
      Executa scan completo: 5: Usuário
      Analisa findings: 5: Usuário
      Usa Oracle insights: 5: Usuário
      Exporta relatório: 5: Usuário
    section Valor Contínuo
      Compara histórico: 4: Usuário
      Demonstra ROI: 5: Usuário
      Renova assinatura: 5: Usuário
```

---

## 📱 Telas da Jornada

### 1. AWS Connection Setup
```
╔═══════════════════════════════════════════════════════╗
║  ⚙️ CONNECT YOUR AWS ACCOUNT                           ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Choose connection method:                             ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ ○ IAM Access Keys (Quick setup)                 │  ║
║  │   └─ Access Key ID: ___________________         │  ║
║  │   └─ Secret Key: ________________________       │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ ○ IAM Role (Recommended for production)         │  ║
║  │   └─ Role ARN: arn:aws:iam::123:role/Guard___  │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  Regions to scan:                                      ║
║  [✓] us-east-1  [✓] eu-west-1  [ ] ap-southeast-1    ║
║                                                        ║
║              ┌─────────────────────┐                   ║
║              │   VALIDATE & SAVE   │                   ║
║              └─────────────────────┘                   ║
╚═══════════════════════════════════════════════════════╝
```

### 2. Full Discovery Scan
```
╔═══════════════════════════════════════════════════════╗
║  🔍 FULL DISCOVERY SCAN                                ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Account: 123456789012 (Production)                    ║
║  Regions: us-east-1, eu-west-1                         ║
║  Services: ALL (412+ scanners)                         ║
║                                                        ║
║  Progress: ████████████████████░░░░ 82%               ║
║                                                        ║
║  ┌─ Compute ─────────────────────────────────────┐    ║
║  │ EC2: 47 instances scanned, 12 findings        │    ║
║  │ Lambda: 23 functions scanned, 3 findings      │    ║
║  │ ECS: 8 clusters scanned, 1 finding            │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  ┌─ Storage ─────────────────────────────────────┐    ║
║  │ S3: 156 buckets scanned, 8 findings           │    ║
║  │ EBS: 234 volumes scanned, 5 findings          │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  ⏱️ Elapsed: 4:32 | Estimated: 5:45                    ║
╚═══════════════════════════════════════════════════════╝
```

### 3. Oracle Cost Insights
```
╔═══════════════════════════════════════════════════════╗
║  💰 ORACLE COST INSIGHTS                               ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Based on 29 findings, here's your risk analysis:      ║
║                                                        ║
║  ┌─ If You Don't Fix (30 days) ──────────────────┐    ║
║  │                                               │    ║
║  │  Estimated breach cost:     $145,000 USD      │    ║
║  │  Compliance fines risk:      $50,000 USD      │    ║
║  │  Downtime cost potential:    $23,000 USD      │    ║
║  │  ─────────────────────────────────────────    │    ║
║  │  TOTAL RISK:                $218,000 USD      │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  ┌─ Cost to Remediate ───────────────────────────┐    ║
║  │                                               │    ║
║  │  Engineering hours:          40h (~$4,000)    │    ║
║  │  Tool costs:                        $0        │    ║
║  │  ─────────────────────────────────────────    │    ║
║  │  TOTAL INVESTMENT:            $4,000 USD      │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  📊 ROI: 54x (Savings: $214,000)                       ║
║                                                        ║
║  [Export Report PDF] [Share with Team]                 ║
╚═══════════════════════════════════════════════════════╝
```

### 4. Export Report
```
╔═══════════════════════════════════════════════════════╗
║  📄 EXPORT SECURITY REPORT                             ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Report Type:                                          ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ ○ Executive Summary (2 pages)                   │  ║
║  │ ● Technical Details (15 pages)                  │  ║
║  │ ○ Compliance Report (CIS Benchmark)             │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  Format:                                               ║
║  [● PDF] [ JSON ] [ CSV ]                             ║
║                                                        ║
║  Include:                                              ║
║  [✓] Findings details                                  ║
║  [✓] Remediation steps                                 ║
║  [✓] Oracle cost analysis                              ║
║  [ ] Resource inventory                                ║
║                                                        ║
║              ┌─────────────────────┐                   ║
║              │   GENERATE REPORT   │                   ║
║              └─────────────────────┘                   ║
╚═══════════════════════════════════════════════════════╝
```

---

## 🎯 Métricas de Sucesso

| Métrica | Target |
|---------|--------|
| Scans por semana | 2+ |
| Findings resolved | > 50% |
| Retention (3 meses) | > 70% |
| NPS | > 40 |

---

## ✅ Features Desbloqueadas

| Feature | Status |
|---------|--------|
| AWS Real Scan | ✅ |
| 412+ Scanners | ✅ |
| Oracle Insights | ✅ |
| PDF Export | ✅ |
| API Access | ✅ |
| MCP Integration | ✅ |
| Histórico 90d | ✅ |
