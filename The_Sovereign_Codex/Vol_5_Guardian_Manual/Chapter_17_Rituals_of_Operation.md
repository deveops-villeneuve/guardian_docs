---
codex: Guardian Agent Enterprise
volume: "Vol_5_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter: 17
chapter_title: "Rituals of Operation"
original_source: "00_SOVEREIGN_OPERATIONS.md"
migration_date: "2026-01-31"
semantic_tags:
  - guardian
  - sovereign
  - cloud-security
  - 5-guardian-manual
---

# Chapter 17: Rituals of Operation

> *From 📓 O Manual do Guardião*

---

# 🦅 Guardian-DS Sovereign Operations Manual (v4.0)

> **"Day 2" in the Sovereign Mesh.**
> This document defines how to operate, govern, and live within the Guardian Defense System (DS) after the initial deployment.

---

## 1. The Genesis: How Users are Created

In the Sovereign Architecture, there are no "Sign Up" pages. Users are **Initiated**.

### The Hierarchy of Light (NDS)

The mesh uses a **National Defense System (NDS)** directory structure, not a flat user table.

1. **The Architect (Root)**: Possesses the Reconstructed Genesis Key (2-of-3 Shards).
    * *See [Deployment Guide](../03_infrastructure/SOVEREIGN_PODMAN_DEPLOYMENT.md) for node setup.*
2. **The Magister (Admin)**: Can grant access to specific OUs (Operational Units).
3. **The Sentinel (Machine)**: Autonomous agents identified by mTLS + ZKP.

### The Ritual of Ascension (User Creation)

To add a new human operator:

1. **The Invitation (CLI)**:
    The Architect issues a ZKP Challenge using the CLI.

    ```bash
    ./guardian-cli admin invite --role "Operator" --clearance "TopSecret"
    ```

    *This generates a `invitation.zkp` file, not a URL.*

2. **The Proving (Client)**:
    The new user runs the `ascend` command with the invitation.

    ```bash
    ./guardian-cli ascend --proof ./invitation.zkp --identity "Operator-Name"
    ```

    *This generates a local PQC Keypair (Kyber-768). The Public Key is sent to the Ledger.*

3. **The Acceptance (Ledger)**:
    The Hyperledger Contract (`audit_contract.go`) validates the proof and records the new identity. The user is now "Awake" in the mesh.

### Hybrid Identity Model (The Two Gates)

The system supports a dual-layer entry for different clearance levels:

* **The Outer Gate (Web UI/Panopticon)**:
  * **Method**: OAuth 2.0 (Google/LinkedIn) via `SymbioticLogin.tsx`.
  * **Access**: Read-Only Visualization, Dashboards.
  * **Code**: `src/api/routes/oauth.py` linked to `guardian-panopticon`.
  * *Note: This was the feature you requested.*

* **The Inner Sanctum (Operational Core)**:
  * **Method**: Zero-Knowledge Proof (ZKP) via CLI.
  * **Access**: Command Execution, Key Rotation, Infrastructure Destruction.
  * **Code**: `internal/identity/zkp/` and `audit_contract.go`.

### The Air Gap Architecture

The separation is physical and cryptographic.

```text
[ OUTER GATE ]                      [ INNER SANCTUM ]
(Panopticon UI)                     (Sovereign Mesh)
      │                                   │
[ Login DB ]   <-- AIR GAP -->     [ Hyperledger ]
(MongoDB/Mock)                      (WORM Ledger)
      │                                   │
   [ User ]                          [ Sentinel ]
(Google/LinkedIn)                   (Autonomous AI)
      │                                   │
      └──────► [ RITUAL ] ◄───────────────┘
          (The only Bridge: CLI + ZKP)
```

**Does the connection depend on the Ritual?**
**YES.** Without the Ritual of Ascension, the connection uses a standard read-only "Viewer" profile. The Ritual is what upgrades a standard database user into a cryptographically verified "Operator" on the Sovereign Ledger.

---

## 2. Tool Relationships: The Triad of Power

The Guardian-DS involves three distinct toolsets working in harmony.

### A. The Scepter: `guardian-cli` (Go)

* **Role**: Command & Control interface for Humans.
* **User**: Architect, Magister.
* **Key Functions**:
  * `guardian key split`: Fracture the Genesis Key.
  * `guardian ascend`: Create new ZKP identities.
  * `guardian admin decree`: Issue immutable policy updates (WORM).
* **Status**: **DEPLOYED** (Ref: `src/guardian_cli_go/cmd/guardian-cli`)

### B. The Shield: `guardian-sentinel` (C++)

* **Role**: Autonomous Defense Organism.
* **User**: The Machine (Self-Governed).
* **Key Functions**:
  * **Stealth Gossip**: Obfuscated traffic (`stealth_gossip.cpp`).
  * **Oracle AI**: Local threat prediction (`oracle_engine.cpp`).
  * **Self-Healing**: Integrity verification.
* **Status**: **DEPLOYED** (Ref: `src/guardian_agent_enterprise/agent_cpp`)

### C. The Law: `audit-ledger` (Hyperledger/Go)

* **Role**: The Immutable Truth.
* **User**: Auditors, Forensic Analysts.
* **Key Functions**:
  * **WORM Logging**: Write Once, Read Many events.
  * **Forensic Reports**: PDF/A generation (`report_generator.go`).
* **Status**: **DEPLOYED** (Ref: `src/guardian_agent_enterprise/core/ledger`)

---

## 3. Operational Flows

### Scenario: Admin Access Fix

1. **Old Way (v2.0)**: Login to Web UI -> User Management -> Edit.
2. **Sovereign Way (v4.0)**:
    * Admin issues `decree` via CLI.
    * Decree is signed (Dilithium-L5).
    * Decree is mined into Hyperledger.
    * Sentinels pick up the change via Gossip Pulse.

### Scenario: Disaster Recovery

1. **The Event**: Datacenter Nuked.
2. **The Response**:
    * Architect calls the **Ceremony of Three**.
    * Shards are retrieved from physical vaults.
    * `guardian key recover` reconstructs the Master Seed.
    * `terraform apply` rebuilds the mesh in a new region.
    * Data is restored from the WORM Ledger (impossible to corrupt).

---

> **Summary**: You do not "manage" the Guardian-DS. You **govern** it through cryptographic rituals.

## 4. The Hydra Topology (Resilience by Numbers)
>
> *"Quanto mais nós tivermos, mais resiliente é a rede."* - The Architect

Because every Sentinel Node carries its own **Ledger Sidecar** (Pocket Fabric), the network scales organically:

| Nodes | Ledger Copies | Resilience Level               | Status       |
|-------|---------------|--------------------------------|--------------|
| 1     | 1             | Fragile                        | Dev          |
| 3     | 3             | Byzantine Fault Tolerant (f=1) | Prod         |
| 100   | 100           | **Hydra Class**                | Nation-State |

If an attacker destroys 50% of your infrastructure (50 nodes), the remaining 50 instances still hold the **Immutable Truth** of the Ledger. The network cannot be silenced unless fully eradicated.

## 5. Immutable FinOps (The Ledger of Value)
>
> *"Poderíamos até vincular o consumo na Hyperledger..."* - The Magister

We have implemented **Cryptographic Billing**. Every millisecond of compute, every byte of storage, and every API call is signed and recorded on the Ledger.

* **The Problem**: Cloud Providers (AWS/GCP) are "Black Boxes". You trust their invoice.
* **The Solution**: **Sovereign Invoicing**.
  * The Sentinel calculates its own cost (using `oracle_engine.guff`).
  * It signs the cost with its PQC Key.
  * It writes a `BillingEvent` to the Ledger via `RecordBilling`.
  * **Result**: An audit trail of consumption that no one (not even Amazon or Google) can dispute.
