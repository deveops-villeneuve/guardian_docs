---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_0d1a6b_README"
original_path: "Project_Documentations/18_Guardian_CLI/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/README.md`*

---

# 🦅 Guardian CLI v4.1 - Sovereign Edition

**The Nervous System of the Sovereign Fortress.**

## 🏰 Overview

The **Guardian CLI** (v4.1) is the command-line interface for the Guardian Agent Enterprise. Rebuilt from the ground up in **Go (1.24)**, it abandons the legacy Python script-based approach for a monolithic, high-performance binary.

It introduces the **Matrix Nervous System**, a real-time event bus that connects all Sovereign components (Scanner, Pulse, Gatekeeper) into a unified organism.

## ✨ Key Features

### 1. Matrix Nervous System

A decentralized event bus (`internal/matrix`) that allows components to communicate asynchronously.

- **Pulse**: Real-time heartbeat of the system.
- **Senses**: Threat detection (SenseThreatDetected).
- **Reflexes**: Automated TUI updates.

### 2. TUI (Terminal User Interface)

Powered by Bubble Tea, the new CLI offers a rich, interactive terminal experience.

- `guardian pulse`: Visualizes the system's neural activity in real-time.

### 3. Compliance Decrees

The new Governance Engine enforces policies via "Decrees" (immutable rules).

- Scans resources against active Decrees found in MongoDB.
- Supports "Enforcement Mode" for auto-remediation.

### 4. Sovereign Identity

- **Gatekeeper**: Manages feature entitlement based on Tier (Enterprise, Pro, Free).
- **Thoth Mirror World**: Simulates GCP sovereignty for Enterprise users.
- **Horus Eye**: Classic AWS visibility mode.

## 🚀 Usage

### Installation

```bash
# Build from source
./build.sh

# Or use the binary directly
./bin/guardian
```

### Commands

#### `scan`

Executes comprehensive compliance scans.

```bash
# Scan AWS (Horus Mode)
guardian scan

# Scan GCP Simulation (Thoth Mode - Enterprise Only)
guardian scan --gcp
```

#### `pulse`

Launches the Nervous System visualizer (beta).

```bash
guardian pulse
```

#### `auth`

Manage Sovereign Identity sessions.

```bash
# "Water" the session to restore trust
guardian auth water
```

## 🏗️ Architecture

- **`cmd/guardian-cli`**: Entry point and command definitions.
- **`internal/matrix`**: Event bus implementation.
- **`internal/tui`**: Terminal User Interface components.
- **`internal/governance`**: Policy engine and Remediation logic.
- **`internal/aws`**: Native AWS SDK v2 integration.

## 🛠️ Configuration

Configuration is managed via `config/config.yaml`.
Key sections:

- `matrix`: Event bus settings.
- `mongodb`: Connection string for Sovereign Data.
- `aws`: Region and profile preferences.
