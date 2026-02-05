---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_23d490_DEMO_JOURNEY"
original_path: "Project_Documentations/14_Genesis/Canvas/journeys/DEMO_JOURNEY.md"
migration_date: "2026-01-31"
---

# Demo Journey

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Canvas/journeys/DEMO_JOURNEY.md`*

---

# 🆓 Demo Tier Journey

> Jornada do usuário Demo - O Explorador

---

## Overview

| Aspecto | Valor |
|---------|-------|
| **Custo** | Grátis |
| **Duração típica** | 1-2 horas |
| **Objetivo** | Experimentar sem riscos |
| **Ambiente** | LocalStack (sandbox) |

---

## 🗺️ Journey Map

```mermaid
journey
    title Jornada Demo Tier
    section Descoberta
      Encontra Guardian Agent: 5: Usuário
      Lê landing page: 4: Usuário
      Clica em "Try Free": 5: Usuário
    section Onboarding
      Cria conta (email): 4: Usuário
      Recebe confirmação: 5: Sistema
      Primeiro login: 5: Usuário
    section Primeira Experiência
      Vê dashboard vazio: 3: Usuário
      Clica em "Start Scan": 5: Usuário
      Scan LocalStack: 5: Sistema
      Vê findings (simulados): 5: Usuário
    section Exploração
      Explora findings: 4: Usuário
      Tenta feature Pro: 3: Usuário
      Vê upgrade modal: 4: Sistema
    section Decisão
      Compara planos: 4: Usuário
      Decide upgrade ou sai: 3: Usuário
```

---

## 📱 Telas da Jornada

### 1. Landing Page
```
┌─────────────────────────────────────────────────────┐
│           GUARDIAN AGENT ENTERPRISE                  │
│                                                      │
│   🔒 Secure your AWS in minutes, not days           │
│                                                      │
│   ┌──────────────────────────────────────────────┐  │
│   │                                              │  │
│   │     [Illustration: Cloud Security]           │  │
│   │                                              │  │
│   └──────────────────────────────────────────────┘  │
│                                                      │
│          ┌─────────────┐  ┌─────────────┐           │
│          │  TRY FREE   │  │  VIEW DEMO  │           │
│          └─────────────┘  └─────────────┘           │
│                                                      │
│   ✓ No credit card required                         │
│   ✓ 412+ security scanners                          │
│   ✓ Sandbox environment included                    │
└─────────────────────────────────────────────────────┘
```

### 2. Signup
```
┌─────────────────────────────────────────────────────┐
│   CREATE YOUR ACCOUNT                                │
│   ─────────────────                                  │
│                                                      │
│   Email:    ┌────────────────────────────────┐      │
│             │ alex@startup.com               │      │
│             └────────────────────────────────┘      │
│                                                      │
│   Name:     ┌────────────────────────────────┐      │
│             │ Alex Developer                 │      │
│             └────────────────────────────────┘      │
│                                                      │
│             ┌────────────────────────────────┐      │
│             │      CREATE ACCOUNT            │      │
│             └────────────────────────────────┘      │
│                                                      │
│   ──── or continue with ────                        │
│                                                      │
│   [GitHub]  [Google]  [AWS SSO]                     │
└─────────────────────────────────────────────────────┘
```

### 3. Device Flow (CLI)
```
╔═══════════════════════════════════════════════════════╗
║  🖥️  GUARDIAN CLI - DEVICE AUTHORIZATION              ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  To complete login, please visit:                      ║
║                                                        ║
║    🔗 https://guardian.io/activate                     ║
║                                                        ║
║  And enter this code:                                  ║
║                                                        ║
║            ╔═════════════════╗                         ║
║            ║   ALFA-7742     ║                         ║
║            ╚═════════════════╝                         ║
║                                                        ║
║  ⏳ Waiting for authorization...                       ║
║  [████████░░░░░░░░░░░░] 40% (60s remaining)           ║
║                                                        ║
╚═══════════════════════════════════════════════════════╝
```

### 4. First Scan (Sandbox)
```
╔═══════════════════════════════════════════════════════╗
║  🔍 GUARDIAN SCAN - DEMO MODE                          ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Environment: LocalStack (Sandbox) 🧪                  ║
║  Account: demo-123456789012                            ║
║                                                        ║
║  Scanning services...                                  ║
║  ├── EC2 .............. ████████████ DONE (12 finds)  ║
║  ├── S3 ............... ████████░░░░ 67% (3 finds)    ║
║  ├── IAM .............. ░░░░░░░░░░░░ PENDING          ║
║  └── Lambda ........... ░░░░░░░░░░░░ PENDING          ║
║                                                        ║
║  Current: Analyzing S3 buckets...                      ║
║                                                        ║
║  ⚡ TIP: Upgrade to Pro for real AWS scanning         ║
╚═══════════════════════════════════════════════════════╝
```

### 5. Findings View
```
╔═══════════════════════════════════════════════════════╗
║  📋 SCAN RESULTS - DEMO                                ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Summary:  🔴 3 CRITICAL  🟠 5 HIGH  🟡 12 MEDIUM     ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ 🔴 CRITICAL: S3 Bucket Public Access            │  ║
║  │    Resource: arn:aws:s3:::demo-data-bucket      │  ║
║  │    Risk: Data exposure to internet              │  ║
║  │    [View Details] [🔒 Remediate - PRO ONLY]     │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ 🟠 HIGH: EC2 Security Group Open                │  ║
║  │    Resource: sg-0abc123def456                   │  ║
║  │    Risk: SSH open to 0.0.0.0/0                  │  ║
║  │    [View Details] [🔒 Remediate - PRO ONLY]     │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  ┌──────────────────────────────────────────────────┐ ║
║  │  💡 Want to scan your real AWS account?          │ ║
║  │     UPGRADE TO PRO - $49/month                   │ ║
║  └──────────────────────────────────────────────────┘ ║
╚═══════════════════════════════════════════════════════╝
```

---

## 🎯 Métricas de Sucesso

| Métrica | Target |
|---------|--------|
| Time to first scan | < 5 min |
| Completion rate | > 60% |
| Upgrade conversion | > 5% |
| Return rate (7d) | > 20% |

---

## 🚧 Limitações Demo

| Feature | Limitação |
|---------|-----------|
| AWS Real | ❌ Bloqueado |
| Scans/dia | 3 |
| Recursos/scan | 50 max |
| Export | ❌ Bloqueado |
| Oracle | ❌ Bloqueado |
| Histórico | 24h |

---

## 🔄 Upgrade Path

```mermaid
graph LR
    A[Demo] -->|$49/mês| B[Pro]
    A -->|Trial 14d| B

    style A fill:#c8d6e5
    style B fill:#1dd1a1
```
