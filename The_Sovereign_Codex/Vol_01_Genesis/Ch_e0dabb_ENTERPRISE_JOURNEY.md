---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_e0dabb_ENTERPRISE_JOURNEY"
original_path: "Project_Documentations/14_Genesis/Canvas/journeys/ENTERPRISE_JOURNEY.md"
migration_date: "2026-01-31"
---

# Enterprise Journey

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Canvas/journeys/ENTERPRISE_JOURNEY.md`*

---

# 🏢 Enterprise Tier Journey

> Jornada do usuário Enterprise - O CISO

---

## Overview

| Aspecto | Valor |
|---------|-------|
| **Custo** | Custom (contato comercial) |
| **Uso típico** | Organizacional |
| **Objetivo** | Compliance multi-account |
| **Features** | mTLS, Auto-remediation, Audit |

---

## 🗺️ Journey Map

```mermaid
journey
    title Jornada Enterprise Tier
    section Sales
      Contato comercial: 4: CISO
      Demo técnico: 5: Sales
      POC aprovado: 5: CISO
      Contrato assinado: 5: Legal
    section Onboarding Enterprise
      Certificado mTLS gerado: 5: Sistema
      AWS Organizations conectado: 4: DevOps
      Contas mapeadas: 5: Sistema
      Políticas configuradas: 4: DevOps
    section Operação
      Scans multi-account: 5: Sistema
      Auto-remediation ativo: 5: Sistema
      CISO revisa compliance: 5: CISO
      Audit logs exportados: 5: Sistema
    section Compliance
      Report SOC2 gerado: 5: Sistema
      Auditor revisa: 4: Auditor
      Certificação renovada: 5: Auditor
```

---

## 📱 Telas da Jornada

### 1. mTLS Certificate Setup
```
╔═══════════════════════════════════════════════════════╗
║  🔐 ENTERPRISE AUTHENTICATION - mTLS                   ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Step 1: Generate Certificate Signing Request (CSR)    ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ $ openssl req -new -newkey rsa:4096 \           │  ║
║  │     -keyout client.key -out client.csr          │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  Step 2: Upload CSR                                    ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │  [📁 Drop CSR file here or click to upload]     │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  Step 3: Download signed certificate                   ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │  ✅ Certificate generated                       │  ║
║  │  Serial: 7A:8B:9C:...                           │  ║
║  │  Expires: Dec 27, 2025                          │  ║
║  │                                                 │  ║
║  │  [Download Certificate] [Download CA Chain]     │  ║
║  └─────────────────────────────────────────────────┘  ║
╚═══════════════════════════════════════════════════════╝
```

### 2. AWS Organizations Integration
```
╔═══════════════════════════════════════════════════════╗
║  🏢 AWS ORGANIZATIONS                                  ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Organization: o-abc123xyz (Acme Corp)                 ║
║  Master Account: 111111111111                          ║
║                                                        ║
║  ┌─ Discovered Accounts ─────────────────────────┐    ║
║  │                                               │    ║
║  │  ✅ 111111111111 (Master)        Connected    │    ║
║  │  ✅ 222222222222 (Production)    Connected    │    ║
║  │  ✅ 333333333333 (Staging)       Connected    │    ║
║  │  ⏳ 444444444444 (Development)   Pending      │    ║
║  │  ❌ 555555555555 (Sandbox)       No role      │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  ┌─ Cross-Account Role ──────────────────────────┐    ║
║  │                                               │    ║
║  │  Role Name: GuardianAgentReadOnly             │    ║
║  │  Trust: arn:aws:iam::GUARDIAN:root            │    ║
║  │                                               │    ║
║  │  [View CloudFormation Template]               │    ║
║  │  [Deploy to All Accounts]                     │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
╚═══════════════════════════════════════════════════════╝
```

### 3. Auto-Remediation Dashboard
```
╔═══════════════════════════════════════════════════════╗
║  🔧 AUTO-REMEDIATION CENTER                            ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Status: ● ACTIVE                                      ║
║                                                        ║
║  ┌─ Playbooks ───────────────────────────────────┐    ║
║  │                                               │    ║
║  │  ✅ S3 Public Access Block                    │    ║
║  │     Runs: 47 | Success: 100%                  │    ║
║  │                                               │    ║
║  │  ✅ Security Group SSH Restrict               │    ║
║  │     Runs: 23 | Success: 96%                   │    ║
║  │                                               │    ║
║  │  ✅ IAM Password Policy Enforce               │    ║
║  │     Runs: 12 | Success: 100%                  │    ║
║  │                                               │    ║
║  │  ○ EC2 IMDSv2 Enforce (Manual approval)       │    ║
║  │     Pending: 8 instances                      │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  Recent Actions:                                       ║
║  │ 2min ago  S3 public blocked on bucket-prod-123    ║
║  │ 15min ago SG rule removed from sg-abc123          ║
║  │ 1hr ago   Auto-remediation prevented breach       ║
║                                                        ║
║  [View Playbook Library] [Create Custom Playbook]      ║
╚═══════════════════════════════════════════════════════╝
```

### 4. Compliance Dashboard (Multi-account)
```
╔═══════════════════════════════════════════════════════╗
║  📋 COMPLIANCE DASHBOARD - ORGANIZATION VIEW           ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Framework: CIS AWS Foundations Benchmark v1.5         ║
║                                                        ║
║  ┌─ Organization Score ──────────────────────────┐    ║
║  │                                               │    ║
║  │  Overall: ████████████████░░░░ 82%             │    ║
║  │                                               │    ║
║  │  By Account:                                  │    ║
║  │  Production   ██████████████████████ 95%      │    ║
║  │  Staging      ████████████████░░░░ 78%        │    ║
║  │  Development  ████████████░░░░░░░░ 65%        │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  ┌─ Control Status ──────────────────────────────┐    ║
║  │                                               │    ║
║  │  ✅ Passing:  142/168 controls (85%)          │    ║
║  │  ❌ Failing:   26/168 controls (15%)          │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  [Export SOC2 Report] [Export PCI-DSS] [Audit Log]    ║
╚═══════════════════════════════════════════════════════╝
```

### 5. Audit Logs
```
╔═══════════════════════════════════════════════════════╗
║  📝 AUDIT LOGS                                         ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Filter: [All Actions ▼] [All Users ▼] [Last 7d ▼]    ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ 2024-12-27 06:45:23 UTC                         │  ║
║  │ User: sarah@acme.com                            │  ║
║  │ Action: REMEDIATION_EXECUTED                    │  ║
║  │ Resource: arn:aws:s3:::prod-data-bucket         │  ║
║  │ Details: Public access blocked via playbook     │  ║
║  │ IP: 192.168.1.100                               │  ║
║  │ [View Full Details]                             │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ 2024-12-27 06:30:00 UTC                         │  ║
║  │ User: SYSTEM                                    │  ║
║  │ Action: SCHEDULED_SCAN_COMPLETED                │  ║
║  │ Accounts: 111..., 222..., 333...                │  ║
║  │ Findings: 12 new, 8 resolved                    │  ║
║  │ [View Full Details]                             │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  [Export to SIEM] [Download CSV] [Stream to S3]       ║
╚═══════════════════════════════════════════════════════╝
```

---

## 🎯 Métricas de Sucesso

| Métrica | Target |
|---------|--------|
| Accounts covered | 100% |
| Compliance score | > 80% |
| MTTR (remediation) | < 4h |
| Audit readiness | 100% |

---

## ✅ Features Desbloqueadas

| Feature | Status |
|---------|--------|
| Tudo do Premium | ✅ |
| mTLS Authentication | ✅ |
| AWS Organizations | ✅ |
| Multi-account (unlimited) | ✅ |
| Auto-remediation | ✅ |
| Custom playbooks | ✅ |
| Full audit logs | ✅ |
| SIEM integration | ✅ |
| Dedicated support | ✅ |
| SLA 99.9% | ✅ |
