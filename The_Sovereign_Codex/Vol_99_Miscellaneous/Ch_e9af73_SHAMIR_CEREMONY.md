---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_e9af73_SHAMIR_CEREMONY"
original_path: "src/guardian_agent_enterprise/docs/SHAMIR_CEREMONY.md"
migration_date: "2026-01-31"
---

# Shamir Ceremony

> *From 📁 Miscellaneous | Source: `src/guardian_agent_enterprise/docs/SHAMIR_CEREMONY.md`*

---

# 🗝️ Protocol: The Shamir Distribution Ceremony
>
> **Classification:** PHYSICAL SECURITY // EYES ONLY
> **Target:** Genesis Key Shards (3 Fragments)

---

## 1. The Roles (The Triad)

To prevent centralized corruption, the Root Key is never held by one individual.

1. **The Architect** (Lead Dev): Validates the technical integrity.
2. **The Custodian** (CISO/General): Holds the legal authority.
3. **The Shadow** (Auditor/Air-gapped Vault): Provides the contingency.

## 2. The Ritual (Execution)

### Step 1: Generation (The White Room)

* **Location:** Faraday Cage (RF Shielded Room).
* **Device:** Ephemeral Laptop (RAM-only OS, e.g., Tails).
* **Command:**

    ```bash
    ./guardian key split --shards 3 --threshold 2 --secret "CORRECT_HORSE_BATTERY_STAPLE..."
    ```

### Step 2: Inscription (The Steel)

* Each shard printed not on paper, but **etched onto Crypto-Steel plates**.
* **Reason:** Fire/Water resistance.

### Step 3: Distribution (The Departure)

* **Shard #1 (Architect)**: Placed in a tamper-evident bag -> Bank Safety Deposit Box A.
* **Shard #2 (Custodian)**: Placed in a biometric briefcase -> Military Base Vault.
* **Shard #3 (Shadow)**: Driven to a secondary location (Deep Storage) -> Air-gapped Offline Server.

### Step 4: Verification (The Echo)

* The system is rebooted.
* The "Daily Word" is routed to the 3 Custodians.
* **Completion:** The Ephemeral Laptop is physically destroyed (RAM scrub + Shredder).

---
*"A secret shared by two is a conspiracy. A secret shared by three, mathematically bound, is a Constitution."*
