---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_f746f7_ADMIN_JOURNEY"
original_path: "Project_Documentations/14_Genesis/Canvas/journeys/ADMIN_JOURNEY.md"
migration_date: "2026-01-31"
---

# Admin Journey

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Canvas/journeys/ADMIN_JOURNEY.md`*

---

# 🔑 Administrator Journey

> Jornada do Administrator - O DevOps Master

---

## Overview

| Aspecto | Valor |
|---------|-------|
| **Acesso** | Internal only |
| **Uso típico** | Sob demanda |
| **Objetivo** | Gerenciar plataforma |
| **Poderes** | Full system access |

---

## 🗺️ Journey Map

```mermaid
journey
    title Jornada Administrator
    section Acesso
      Login mTLS interno: 5: Admin
      Verifica 2FA: 5: Admin
      Acessa supreme CLI: 5: Admin
    section Operações Diárias
      Monitora system health: 5: Admin
      Revisa feature flags: 4: Admin
      Gerencia users: 4: Admin
    section Emergência
      Detecta incidente: 3: Sistema
      Executa revoke-all: 5: Admin
      Aplica decree: 5: Admin
      Restaura operação: 5: Admin
    section Auditoria
      Gera savings report: 5: Sistema
      Revisa audit logs: 4: Admin
      Report para stakeholders: 5: Admin
```

---

## 📱 Telas da Jornada

### 1. Supreme CLI Access
```
╔═══════════════════════════════════════════════════════╗
║  🔑 GUARDIAN CLI - SUPREME MODE                        ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  $ guardian-cli admin supreme                          ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ ⚠️  SUPREME MODE ACTIVATED                      │  ║
║  │                                                 │  ║
║  │ You are now operating with full system access.  │  ║
║  │ All actions will be logged to audit trail.      │  ║
║  │                                                 │  ║
║  │ Available commands:                             │  ║
║  │   decree       - Apply global policy            │  ║
║  │   revoke-all   - Revoke all sessions            │  ║
║  │   create-user  - Create user with tier          │  ║
║  │   set-tier     - Change user tier               │  ║
║  │   audit-savings - View platform savings         │  ║
║  │   feature-flag  - Toggle feature flags          │  ║
║  │                                                 │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  supreme> _                                            ║
╚═══════════════════════════════════════════════════════╝
```

### 2. User Management
```
╔═══════════════════════════════════════════════════════╗
║  👥 USER MANAGEMENT                                    ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  Total Users: 1,247                                    ║
║  ├─ Demo: 1,042 (84%)                                  ║
║  ├─ Pro: 156 (12%)                                     ║
║  ├─ Premium: 38 (3%)                                   ║
║  └─ Enterprise: 11 (1%)                                ║
║                                                        ║
║  ┌─ Recent Users ────────────────────────────────┐    ║
║  │                                               │    ║
║  │  alex@startup.com        Demo    Active       │    ║
║  │  sarah@company.com       Pro     Active       │    ║
║  │  mike@enterprise.io      Ent     Active       │    ║
║  │  john@temp.com           Demo    Suspended    │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  Actions:                                              ║
║  [Create User] [Bulk Import] [Export CSV]              ║
║                                                        ║
║  Search: ┌────────────────────────────────────────┐   ║
║          │ Search by email or ID...              │   ║
║          └────────────────────────────────────────┘   ║
╚═══════════════════════════════════════════════════════╝
```

### 3. Feature Flags Console
```
╔═══════════════════════════════════════════════════════╗
║  🚩 FEATURE FLAGS                                      ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  ┌─ Core Features ───────────────────────────────┐    ║
║  │                                               │    ║
║  │  chaos_injection                              │    ║
║  │  └─ Demo: ON (20%) | Pro: OFF | Ent: OFF     │    ║
║  │  [Edit]                                       │    ║
║  │                                               │    ║
║  │  oracle_predictions                           │    ║
║  │  └─ Demo: OFF | Pro: ON | Ent: ON            │    ║
║  │  [Edit]                                       │    ║
║  │                                               │    ║
║  │  auto_remediation                             │    ║
║  │  └─ Demo: OFF | Pro: OFF | Ent: ON           │    ║
║  │  [Edit]                                       │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
║                                                        ║
║  ┌─ Rollout Controls ────────────────────────────┐    ║
║  │                                               │    ║
║  │  new_scanner_ui                               │    ║
║  │  └─ Rollout: 25% of Pro users                │    ║
║  │  [Increase to 50%] [Rollback]                 │    ║
║  │                                               │    ║
║  └───────────────────────────────────────────────┘    ║
╚═══════════════════════════════════════════════════════╝
```

### 4. Emergency Revoke-All
```
╔═══════════════════════════════════════════════════════╗
║  ⚠️  EMERGENCY: REVOKE ALL SESSIONS                   ║
╠═══════════════════════════════════════════════════════╣
║                                                        ║
║  This action will:                                     ║
║  ├─ Invalidate ALL active sessions (1,247 users)      ║
║  ├─ Force re-authentication for everyone              ║
║  ├─ Log this action to permanent audit trail          ║
║  └─ Notify all enterprise admins                      ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │  ⚠️  THIS ACTION CANNOT BE UNDONE              │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║  Type "REVOKE ALL SESSIONS" to confirm:                ║
║                                                        ║
║  ┌─────────────────────────────────────────────────┐  ║
║  │ REVOKE ALL SESSIONS                             │  ║
║  └─────────────────────────────────────────────────┘  ║
║                                                        ║
║              ┌─────────────────────┐                   ║
║              │   EXECUTE REVOKE    │                   ║
║              └─────────────────────┘                   ║
╚═══════════════════════════════════════════════════════╝
```

### 5. Platform Savings Audit
```
╔═══════════════════════════════════════════════════════════╗
║          💠 PAINEL DE TESOURARIA DA MATRIX 💠             ║
╠═══════════════════════════════════════════════════════════╣
║                                                            ║
║   📊 PERÍODO: Últimos 30 dias                              ║
║                                                            ║
║   ┌─────────────────────────────────────────────────┐     ║
║   │                                                 │     ║
║   │   🔢 TOTAL DE SCANS DEMO:        1,250          │     ║
║   │   🏭 SCANS EM LOCALSTACK:        1,250          │     ║
║   │   ☁️  SCANS REAIS (PRO+):          150          │     ║
║   │                                                 │     ║
║   └─────────────────────────────────────────────────┘     ║
║                                                            ║
║   ┌─────────────────────────────────────────────────┐     ║
║   │                                                 │     ║
║   │   💰 CUSTO MÉDIO POR SCAN:        $0.75 USD     │     ║
║   │   💸 CUSTO SE FOSSEM REAIS:     $937.50 USD     │     ║
║   │   🎯 ECONOMIA TOTAL:            $937.50 USD     │     ║
║   │                                                 │     ║
║   └─────────────────────────────────────────────────┘     ║
║                                                            ║
║   >>> [O USO DO SIMULACRO PRESERVA O TESOURO DA OFICINA]  ║
╚═══════════════════════════════════════════════════════════╝
```

---

## 🎯 Poderes Administrativos

| Comando | Descrição | Risco |
|---------|-----------|-------|
| `create-user` | Criar usuário | 🟢 Baixo |
| `set-tier` | Alterar tier | 🟡 Médio |
| `feature-flag` | Toggle flags | 🟡 Médio |
| `decree` | Política global | 🟠 Alto |
| `revoke-all` | Revogar sessões | 🔴 Crítico |

---

## 🔐 Controles de Segurança

| Controle | Implementação |
|----------|---------------|
| Autenticação | mTLS + 2FA |
| Autorização | Role-based |
| Audit Trail | Postgres (imutável) |
| Rate Limit | 10 actions/min |
| IP Allowlist | VPN only |
