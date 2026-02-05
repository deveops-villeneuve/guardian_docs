---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_553a90_GDS_PLUGIN_SYSTEM"
original_path: "Project_Documentations/05_Design/GDS_PLUGIN_SYSTEM.md"
migration_date: "2026-01-31"
---

# Gds Plugin System

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/GDS_PLUGIN_SYSTEM.md`*

---

# GDS Plugin System Architecture (v5.1)

> **Objective**: Extend the Guardian Agent's capabilities through modular, inheritable, and manageable plugins.

## 1. The Mechanism: Decree-Based Capability

To maintain the **Decree** as the single source of truth, Plugins are treated as a special class of Decrees. This provides immediate compatibility with the existing consensus and replication logic.

### 1.1 Data Structure

Plugins are defined in the `system_capabilities` collection (or namespace within `admin_decrees`).

**Schema:**

```json
{
  "decree_type": "PLUGIN_ACTIVATION",
  "scope": "ou-1234-abcd", // Inherits from Root if not defined
  "payload": {
    "plugin_id": "metabolic_shedding",
    "version": "1.0.0",
    "state": "ENABLED", // ENABLED, DISABLED, AUDIT_ONLY
    "inheritance_mode": "MANDATORY", // MANDATORY, OPTIONAL, BLOCKED
    "config": {
      "retention_days": 90,
      "storage_class": "DEEP_ARCHIVE"
    }
  }
}
```

### 1.2 Inheritance Logic (The Cascade)

When an Agent (Node) boots up, it calculates its **Effective Plugin State**:

1. **Fetch Root Decree**: Get Global Plugin Settings.
2. **Fetch OU Decree**: Get Organizational Unit Settings.
3. **Merge Strategy**:
    * If Parent is `MANDATORY`, Child **cannot** disable.
    * If Parent is `BLOCKED`, Child **cannot** enable.
    * If Parent is `OPTIONAL`, Child determines state (Default: Disabled).
    * Configuration values are deep-merged (Child overrides Parent specific keys if allowed).

### 1.3 State Management (Lifecycle)

* **Installed**: Binary/Code exists in the Agent.
* **Enabled**: Active in the current memory scope.
* **Disabled**: Code dormant, no CPU cycle usage.
* **Zombie**: Plugin enabled but heartbeat failed (Self-Healing trigger).

---

## 2. Plugin Roadmap (The Sequence)

### Phase 1: The Metabolizer (Metabolic Shedding) 🧊

* **Function**: Cloud Storage Optimization & Log Lifecycle.
* **Goal**: Move cold data to S3 Glacier Deep Archive automatically.
* **FinOps Impact**: ~80% reduction in long-term storage costs.

### Phase 2: The Diplomat (External Comms) 🤝

* **Function**: Secure Gateway for Slack/Jira/Discord.
* **Goal**: Outbound-only reporting via signed webhooks.

### Phase 3: The Chaos Virus (Resilience) 🎲

* **Function**: Internal Red Team / Fault Injection.
* **Goal**: Randomly terminate pods/db connections in **Dojo** environment.

### Phase 4: The Chronicler (Blockchain Anchor) 📜

* **Function**: Immutable Proof of History.
* **Goal**: Publish Merkle Roots to public ledger.

---

## 3. Implementation Draft: Metabolic Shedding

**File**: `src/guardian_cli_go/internal/plugins/metabolism/shedding.go`

```go
type MetabolicPlugin struct {
    Config PluginConfig
}

func (p *MetabolicPlugin) Run(ctx context.Context) {
    // 1. Scan MongoDB / Logs for items > Config.RetentionDays
    // 2. Compress (Zstd)
    // 3. Upload to S3 Glacier
    // 4. Delete from Hot Storage
}
```
