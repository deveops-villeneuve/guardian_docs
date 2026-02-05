---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_108e35_15_CLI_SUPREME_COMMAND"
original_path: "Project_Documentations/05_Design/15_CLI_SUPREME_COMMAND.md"
migration_date: "2026-01-31"
---

# 15 Cli Supreme Command

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/15_CLI_SUPREME_COMMAND.md`*

---

# Design 15: The Supreme Command (GA-CLI Evolution)

## 1. Context and Philosophy
The Architect has wisely chosen the path of **Prudence**. Instead of dispersing energy on a cosmetic Frontend (Phase 10 Old), we focus on deepening the power of the Command Line. The **GA-CLI** (Guardian Admin CLI) is not a separate tool, but a "Mode" of the existing `guardian-cli` that unlocks the "Supreme Order" (Root Powers).

> "The true sovereign does not need a throne (Dashboard), but a Scepter (CLI) that commands reality directly."

## 2. Architecture: The "Feature Flat" Approach

### 2.1. Activation
The Admin capabilities are hidden by default. They are activated only when:
1.  The User Identity has the `root` or `admin_sovereign` entitlement.
2.  The CLI detects this entitlement during the Handshake (Auth).
3.  The user explicitly invokes `guardian-cli admin`.

### 2.2. Command Structure (The Liturgy)

| Command | Sub-command | Argument | Effect |
| :--- | :--- | :--- | :--- |
| `admin` | `revoke` | `<email>` | **Banishing**: Invalidates tokens and cuts active gRPC streams. |
| `admin` | `decree` | `--policy <file>` | **Law**: Hot-patches the Policy Engine (OPA/Internal) without redeploy. |
| `admin` | `audit` | `--stream` | **Omniscience**: Connects to a specialized websocket/gRPC stream of *all* Matrix events. |
| `admin` | `override` | `<lock_id>` | **Force**: Breaks a distributed lock (Redis) held by a stuck ShadowExecutor. |
| `admin` | `cost` | `--deep` | **Prophecy**: Asks the Oracle for a detailed breakdown of costs per Tenant/Cell. |

## 3. Implementation Details

### 3.1. Go CLI (`guardian_cli_go`)
We will expand the `commands/admin.go` module significantly.
*   **Interactive Confirmation**: Critical commands (`revoke`, `override`) must implement a `Are you sure? [y/N]` safety check, or even a phrase confirmation like "CONFIRM DESTRUCTION".
*   **Pretty Printing**: JSON outputs for `audit` and `cost` should be beautifully formatted (tables, colors) to honor the "Premium" feel requested earlier.

### 3.2. Backend (`src/api/routes/admin.py`)
*   New endpoints for:
    *   `POST /admin/revoke`: Calls `AuthService.revoke_session`.
    *   `POST /admin/policy`: Pushes updates to `ComplianceCalculator`.
    *   `GET /admin/audit`: Streaming response (SSE or gRPC stream).

## 4. Verification Plan
*   **The Banishment Test**: Provision a user, login with them, then `admin revoke` them, and verify their `simulate` command fails immediately.
*   **The Decree Test**: Push a new blocking policy via CLI and verify a previously allowed action is now blocked.
