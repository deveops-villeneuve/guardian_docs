---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_7d2a10_PREMIUM_JOURNEY"
original_path: "Project_Documentations/14_Genesis/Canvas/journeys/PREMIUM_JOURNEY.md"
migration_date: "2026-01-31"
---

# Premium Journey

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Canvas/journeys/PREMIUM_JOURNEY.md`*

---

# 👥 Premium Tier Journey

> Jornada do usuário Premium - O Team Lead

---

## Overview

| Aspecto | Valor |
|---------|-------|
| **Custo** | $149/mês |
| **Uso típico** | Diário (equipe) |
| **Objetivo** | Gerenciar segurança do time |
| **Features** | Multi-user, Scheduled, Dashboard |

---

## 🗺️ Journey Map

```mermaid
journey
    title Jornada Premium Tier
    section Setup Equipe
      Upgrade para Premium: 5: Admin
      Configura workspace: 4: Admin
      Convida membros: 5: Admin
      Membros aceitam: 5: Membros
    section Operação Diária
      Configura scans agendados: 5: Admin
      Equipe recebe alertas: 5: Sistema
      Membros remediam findings: 5: Membros
      Admin revisa dashboard: 5: Admin
    section Reporting
      Gera report semanal: 5: Sistema
      Admin apresenta status: 5: Admin
      Stakeholders aprovam: 4: Stakeholders
```

---

## 📱 Telas da Jornada

### 1. Team Workspace Setup
```
╔═══════════════════════════════════════════════════════╗
║  👥 TEAM WORKSPACE                                     ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Workspace: Acme Security Team                         ║
║  Plan: Premium (5 seats)                               ║
║                                                        ║
║  ┌─ Team Members ────────────────────────────────┐    ║
║  │                                               │    ║
║  │  👤 Mike Manager (Admin)     [You]            │    ║
║  │  👤 Sarah Security          Active            │    ║
║  │  👤 John Devops            Active             │    ║
║  │  👤 Lisa Analyst           Pending invite     │    ║
║  │  ➕ Add member (1 seat available)             │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ Invite by email:                                │  ║
║  │ ┌──────────────────────────┐  ┌──────────────┐ │  ║
║  │ │ newmember@company.com    │  │ SEND INVITE  │ │  ║
║  │ └──────────────────────────┘  └──────────────┘ │  ║
║  └─────────────────────────────────────────────────┘  ║
╚═══════════════════════════════════════════════════════╝
```

### 2. Scheduled Scans
```
╔═══════════════════════════════════════════════════════╗
║  📅 SCHEDULED SCANS                                    ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  ┌─ Active Schedules ────────────────────────────┐    ║
║  │                                               │    ║
║  │  📊 Daily Quick Scan                         │    ║
║  │     Every day at 06:00 UTC                    │    ║
║  │     Services: EC2, S3, IAM                    │    ║
║  │     Next: Tomorrow 06:00  [Edit] [Disable]    │    ║
║  │                                               │    ║
║  │  📊 Weekly Full Scan                         │    ║
║  │     Every Monday at 02:00 UTC                 │    ║
║  │     Services: ALL                             │    ║
║  │     Next: Monday 02:00    [Edit] [Disable]    │    ║
║  │                                               │    ║
║  │  📊 Monthly Compliance                        │    ║
║  │     1st of month at 00:00 UTC                │    ║
║  │     Framework: CIS Benchmark                  │    ║
║  │     Next: Jan 1st         [Edit] [Disable]    │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║              ┌─────────────────────┐                   ║
║              │  + CREATE SCHEDULE  │                   ║
║              └─────────────────────┘                   ║
╚═══════════════════════════════════════════════════════╝
```

### 3. Team Dashboard
```
╔═══════════════════════════════════════════════════════╗
║  📊 TEAM DASHBOARD                                     ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  ┌─ Security Score ──────┐  ┌─ Trend (30d) ────────┐  ║
║  │                       │  │                      │  ║
║  │       ████████        │  │   ___/\              │  ║
║  │      ██ 78% ██        │  │  /    \_/\           │  ║
║  │       ████████        │  │ /        \──────     │  ║
║  │                       │  │                      │  ║
║  │   ▲ +5% from last wk  │  │  ↑ Improving         │  ║
║  └───────────────────────┘  └──────────────────────┘  ║
║                                                        ║
║  ┌─ Findings by Assignee ────────────────────────┐    ║
║  │                                               │    ║
║  │  Sarah Security   ████████████ 12 open        │    ║
║  │  John Devops     ██████ 6 open                │    ║
║  │  Lisa Analyst    ████ 4 open                  │    ║
║  │  Unassigned      ██████████████████ 18 open   │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  ┌─ Recent Activity ─────────────────────────────┐    ║
║  │ 5min ago  Sarah resolved CVE-2024-1234        │    ║
║  │ 1hr ago   Scheduled scan completed (3 new)    │    ║
║  │ 3hr ago   John assigned to IAM findings       │    ║
║  └───────────────────────────────────────────────┘    ║
╚═══════════════════════════════════════════════════════╝
```

### 4. Weekly Report Auto-generated
```
╔═══════════════════════════════════════════════════════╗
║  📧 WEEKLY SECURITY DIGEST                             ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Week of Dec 20-27, 2024                               ║
║                                                        ║
║  ┌─ Executive Summary ───────────────────────────┐    ║
║  │                                               │    ║
║  │  Security Score: 78% (↑5%)                    │    ║
║  │  New Findings: 12                             │    ║
║  │  Resolved: 18                                 │    ║
║  │  Net Change: -6 (improving!)                  │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  Top Contributors:                                     ║
║  🥇 Sarah Security - 8 findings resolved               ║
║  🥈 John Devops - 6 findings resolved                  ║
║  🥉 Lisa Analyst - 4 findings resolved                 ║
║                                                        ║
║  Sent to: team@company.com, ciso@company.com          ║
║                                                        ║
║  [View Full Report] [Customize Recipients]             ║
╚═══════════════════════════════════════════════════════╝
```

---

## 🎯 Métricas de Sucesso

| Métrica | Target |
|---------|--------|
| Team adoption | > 80% |
| Scans per week | 7+ |
| Resolution time | < 48h |
| Report opens | > 60% |

---

## ✅ Features Desbloqueadas

| Feature | Status |
|---------|--------|
| Tudo do Pro | ✅ |
| Multi-user (5 seats) | ✅ |
| Scheduled scans | ✅ |
| Team dashboard | ✅ |
| Auto reports | ✅ |
| Finding assignment | ✅ |
| Activity feed | ✅ |
