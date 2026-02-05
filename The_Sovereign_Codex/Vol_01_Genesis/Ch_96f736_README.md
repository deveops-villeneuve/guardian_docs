---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_96f736_README"
original_path: "Project_Documentations/02_01_Zero_Day_Genesis/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/02_01_Zero_Day_Genesis/README.md`*

---

# Zero Day Genesis Kit 🌌

> **Ignite the Guardian from Absolute Zero.**

This directory contains the **Immutable Truth** of the Guardian Agent Enterprise. It is designed to be a self-contained "Zero Day" kit that allows for the complete restoration or initialization of the system's data sovereignty without external dependencies.

## 📂 Structure

```text
00_Zero_Day_Genesis/
├── ignite_genesis.py           # 🚀 MASTER ORCHESTRATOR
├── Sources/                    # 🏛️ THE TRUTH (Inputs)
│   ├── AWS_Isis/               # AWS Mockups (Actions)
│   ├── GCP_Thoth/              # GCP Mockups (Actions)
│   └── Protocol_Horus/         # Horus Schemas (References)
├── Precompiled_Data/           # ⚡ FAST LOAD (Outputs)
│   └── Decrees/                # Generated JSON Decrees (10k+)
└── Tools/                      # 🛠️ LOGIC (Processors)
    ├── generate_all_decrees.py
    └── load_..._mongo.py
```

## 🚀 Usage

Execute the master orchestrator from anywhere. It will locate the included sources and tools automatically.

### 1. Full Genesis (Recommended for Updates)

Regenerates all decrees from the source mockups and ingests everything.

```bash
python3 ignite_genesis.py
```

### 2. Fast Load (Deployments)

Skips generation and loads the precompiled decrees found in `Precompiled_Data`.

```bash
python3 ignite_genesis.py --fast-load
```

## 🛡️ Sovereignty Guarantee

This folder is the **Single Source of Truth**. Even if the rest of the repository is lost, the Guardian's brain (Actionable Decrees and Reference Schemas) can be rebuilt from this directory alone.
