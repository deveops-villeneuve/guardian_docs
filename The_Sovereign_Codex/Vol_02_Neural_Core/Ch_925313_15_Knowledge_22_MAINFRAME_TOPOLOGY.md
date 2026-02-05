---
codex: Guardian Agent Enterprise
volume: "Vol_02_Neural_Core"
volume_title: "A Mente da Máquina"
chapter_id: "Ch_925313_15_Knowledge_22_MAINFRAME_TOPOLOGY"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_22_MAINFRAME_TOPOLOGY.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 22 Mainframe Topology

> *From 📗 A Mente da Máquina | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_22_MAINFRAME_TOPOLOGY.md`*

---

# 22 - Mainframe Topology (Byzantine Map)

> **Objective**: To map the *entire* nervous system of the Guardian Agent Enterprise. This document is not a summary; it is the **Complete Circuit Diagram**.

---

## Branch 1: Matrix Core Architecture (The Spine)

* **Level 2: The Cell System**
  * **Level 3: Cell Controller** (`src/guardian_agent/ai_agent/core/cell_controller.py`)
    * **Level 4: Identity Cell**
      * **Level 5: `generate_scoped_policy()`**
      * **Level 6: Logic:** `if risk_score > 0.8: deny_all()`
    * **Level 4: Network Cell**
      * **Level 5: `isolate_vpc()`**
      * **Level 6: Logic:** `boto3.revoke_security_group_ingress(0.0.0.0/0)`
    * **Level 4: Data Cell**
      * **Level 5: `encrypt_bucket()`**
      * **Level 6: Logic:** `PutBucketEncryption(AES256)`
* **Level 2: The Arbitration Logic**
  * **Level 3: Conflict Arbiter** (`src/guardian_agent/ai_agent/core/conflict_arbiter.py`)
    * **Level 4: Rule Engine A**
      * **Level 5: `resolve_conflict()`**
      * **Level 6: Logic:** `Security > Availability (War Time)`
    * **Level 4: Rule Engine B**
      * **Level 5: `check_overrides()`**
      * **Level 6: Logic:** `if user.role == "BreakGlass": Allow`

---

## Branch 2: Neural Sovereign Convergence (v4.1)

* **Level 2: The Brain (Consciousness)**
  * **Level 3: Ledger Ingestion** (`src/guardian_cli_go/internal/ledger/ingest.go`)
    * **Level 4: Tag Harvester**
      * **Level 5: `IngestDiscovery()`**
      * **Level 6: Logic:** `DecodeTags("env:production")`
    * **Level 4: Topology Mapper**
      * **Level 5: `LinkResource()`**
      * **Level 6: Logic:** `Graph.AddEdge(EC2 -> RDS)`
* **Level 2: The Oracle (Valuation)**
  * **Level 3: Valuation Engine** (`src/guardian_cli_go/internal/ledger/valuation.go`)
    * **Level 4: Revenue Calculator**
      * **Level 5: `CalculateRevenueAtRisk()`**
      * **Level 6: Logic:** `BaseValue * CriticalityMultiplier`
* **Level 2: The Identity (Biology)**
  * **Level 3: Session Manager** (`src/guardian_cli_go/internal/identity/session.go`)
    * **Level 4: Trust Decay Clock**
      * **Level 5: `CalculateDecay()`**
      * **Level 6: Constant:** `-0.1 trust per hour`
    * **Level 4: Immune System**
      * **Level 5: `IsHealthy()`**
      * **Level 6: Logic:** `return trust_score > 0.5`

---

## Branch 3: FinOps Architecture (The Economy)

* **Level 2: Cost Control**
  * **Level 3: Budget Watchdog** (`Project_Documentations/07_FINOPS_MODULE.md`)
    * **Level 4: Telegram Bot**
      * **Level 5: `send_alert()`**
      * **Level 6: Logic:** `if spend > daily_limit: notify_admin`
    * **Level 4: Auto-Shedding**
      * **Level 5: `hibernate_resources()`**
      * **Level 6: Logic:** `StopInstances(tag="dev")`

---

## Branch 4: Scanner Engine (The Eyes)

* **Level 2: Composite Pattern**
  * **Level 3: Base Scanner** (`src/guardian_agent/scanner/composite_scanner.py`)
    * **Level 4: EC2 Scanner**
      * **Level 5: `scan_instances()`**
      * **Level 6: Logic:** `describe_instances(Filters=[state=running])`
    * **Level 4: S3 Scanner**
      * **Level 5: `scan_buckets()`**
      * **Level 6: Logic:** `get_bucket_encryption()`

---

## Branch 5: Sovereign Legacy (The Soul)

* **Level 2: Audit & Heritage**
  * **Level 3: Audit Journal** (`src/guardian_agent/audit/audit_journal.py`)
    * **Level 4: Immutable Recorder**
      * **Level 5: `record_event()`**
      * **Level 6: Logic:** `Append(Hash(PrevEvent) + Data)`
  * **Level 3: Heritage Plan**
    * **Level 4: Succession Protocol**
      * **Level 5: `transfer_keys()`**
      * **Level 6: Logic:** `ShamirSecretSharing(Threshold=3)`

---
**AI Instruction**: This is the *full* territory. Do not simplify. Map every branch.
