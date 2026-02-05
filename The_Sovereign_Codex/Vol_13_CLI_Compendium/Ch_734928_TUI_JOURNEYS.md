---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_734928_TUI_JOURNEYS"
original_path: "Project_Documentations/18_Guardian_CLI/TUI_JOURNEYS.md"
migration_date: "2026-01-31"
---

# Tui Journeys

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/TUI_JOURNEYS.md`*

---

# Guardian CLI - TUI User Journeys

> **Verification Status**: ✅ Logic Verified (Unit Tests)
> **Version**: v4.2 (Sovereign)

This document outlines the validated user journeys within the Terminal User Interface (TUI) for each subscription tier.

## 🧭 Navigation Map

```mermaid
graph TD
    Boot[System Boot] --> Menu[Main Hub]
    Menu -->|Select 1| Horus[Horus Monitor]
    Menu -->|Select 2| Isis[Isis Recovery]
    Menu -->|Select 3| Logs[Matrix Stream]
    Horus -->|ESC| Menu
    Isis -->|ESC| Menu
    Logs -->|ESC| Menu
```

## 1. Isis Tier (Demo/Sandbox)

**Persona**: The Aspirant / Visitor
**Goal**: Experience the "Magic" without persistent risk.

* **Boot Sequence**: Full "Matrix-style" initialization animation.
* **Access**:
  * **Horus**: ✅ View-Only. Can see simulated threats appearing.
  * **Isis**: ✅ Interactive. Can heal simulated "Demo Services" (Postgres, Redis) using limited Mana.
  * **Logs**: ✅ View-Only. Can see "Matrix Simulation" events.
* **Restrictions**:
  * Cannot connect to real AWS credentials.
  * Cannot save state (Mana resets on restart).
  * "Break Glass" features disabled.

## 2. Osiris Tier (Pro)

**Persona**: The Operator / SRE
**Goal**: Monitor real-time infrastructure health.

* **Boot Sequence**: Optimized (Faster load).
* **Access**:
  * **Horus**: ✅ Live Data. Connects to configured AWS Region (default `us-east-1`).
    * Displays real EC2/RDS status.
    * Alerts on Security Group violations.
  * **Isis**: ⚠️ Read-Only. Can see health but remediation requires confirmation/Ent.
  * **Logs**: ✅ Real-time API logs.

## 3. Maat Tier (Enterprise)

**Persona**: The Architect / CISO
**Goal**: Sovereign Control and Automated Healing.

* **Boot Sequence**: Instant / Silent (Optional).
* **Access**:
  * **Horus**: ✅ God Mode. Global View across regions.
  * **Isis**: ✅ Sovereign Healer.
    * Auto-Fix enabled (Mana = Budget/API Quota).
    * "Heal" actions trigger real AWS API calls (e.g., `RevokeSecurityGroupIngress`).
  * **Logs**: ✅ Audit Trail. Full structured logging for compliance.

## ✅ Verified Mechanics

The following logic has been verified via `internal/tui/app_test.go`:

1. **Menu Navigation**: Validated UP/DOWN/ENTER transitions.
2. **Isis Mechanics**:
    * Healing consumes 20 Mana.
    * Healing restores HP to Max.
    * Healing blocked if Mana < Cost.
