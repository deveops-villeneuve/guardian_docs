---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_a52330_15_Knowledge_14_FINOPS_ARCHITECTURE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_14_FINOPS_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 14 Finops Architecture

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_14_FINOPS_ARCHITECTURE.md`*

---

# 14 - FinOps Architecture

> LLM Notebook Context | Release 05 | December 2025

## Core Concept

FinOps in Guardian Agent is not just reporting; it's **Active Control**.
The system can shut itself down or degrade features to save money.

## The Triad of Control

### 1. The Sensor (CloudFormation Alarms)

- **Source**: `infrastructure/AWS/Cloudformation/Master_HA_Resilience.yaml`
- **Metric**: `EstimatedCharges` (USD).
- **Triggers**:
  - `BurnRateWarning`: > $500/month projected.
  - `BurnRateCritical`: > $1000/month projected.

### 2. The Brain (Notification Handler)

- **Source**: `src/api/services/notification_handler.go`
- **Role**: Receives SNS JSON payload, parses "AlarmName", and decides severity.
- **Action**: Formats a message for the Telegram Bot.

### 3. The Hand (Telegram Bot)

- **Source**: `src/bot/feature_flags.go`
- **Role**:
  - **Notify**: Sends formatted alerts to Admin via Telegram.
  - **Control**: Accepts commands like `/feature off` to kill costly scanners.
  - **Persistence**: Stores state in Redis (`guardian:feature:FLAGS`).

## Key Context for LLMs

- **Latency**: Alarms can take 6-12 hours to trigger in AWS. This is known.
- **Override**: Admin always has sovereignty via `/force` commands.
- **Integration**: The `guardian deploy` CLI command enables this stack by default in Release 05.
