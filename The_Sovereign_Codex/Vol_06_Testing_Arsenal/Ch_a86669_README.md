---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_a86669_README"
original_path: "tests/unit/src/Jenkins_Local_Pipeline/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/Jenkins_Local_Pipeline/README.md`*

---

# Jenkins Local Pipeline Setup

This directory contains the complete toolset to provision, synchronize, and execute unit tests for the **Enterprise Guardian Agent** on the local Jenkins server (`192.168.1.48`).

## 📁 Architecture Overview

- **Shared Workspace**: `/var/lib/jenkins/workspace/guardian_agent_enterprise`
  - All jobs share this single location to avoid duplicating 1GB+ of code.
- **Dependency Isolation**: `.venv_jenkins`
  - A virtual environment is automatically created in the workspace root.
  - Dependencies from `requirements.txt` are installed here, bypassing system package restrictions.
- **Jobs**:
  - `EGA_Test_Units_SRC_Api` (API Tests)
  - `EGA_Test_Units_SRC_Cli` (CLI Tests)
  - `EGA_Test_Units_SRC_Mcp` (MCP Tests)
  - `EGA_Test_Units_SRC_Guardian_Agent` (Core AI Agent Tests)

## 🛠️ Prerequisites

1.  **Python 3.10+** (Local machine)
2.  **Network Access**: Ability to SSH to `192.168.1.48` as `villeneuve`.
3.  **Authentication**:
    - **SSH Password**: `a` (or as configured)
    - **Jenkins Credentials**: User `villeneuve`, Token `a`

---

## 🚀 Workflow (Step-by-Step)

### 1. Initialize Server (One-Time Setup)
Installs necessary system packages (`python3-full`, `python3-venv`) on the remote server.
```bash
python3 tests/unit/src/Jenkins_Local_Pipeline/setup_jenkins_env.py
```

### 2. Provision Pipelines
Creates or updates the Jenkins jobs definition.
**Feature**: Automatically detects large modules (e.g., `Guardian_Agent` with >200 files) and switches the file selection parameter from a **Dropdown** to a **Text Input** to avoid Jenkins web interface limits.
```bash
python3 tests/unit/src/Jenkins_Local_Pipeline/create_pipeline.py
```

### 3. Sync Codebase
Synchronizes your current local project root to the remote Jenkins workspace.
*   **Automatic Root Detection**: Finds the project root (`pyproject.toml`) automatically.
*   **Auto-Auth**: Handles SSH/Sudo password prompts using `pexpect`.
```bash
python3 tests/unit/src/Jenkins_Local_Pipeline/auto_sync.py
```

### 4. Trigger Builds
Trigger execution for a specific module.
```bash
# Default (Trigger Api Tests)
python3 tests/unit/src/Jenkins_Local_Pipeline/trigger_build.py

# Trigger Specific Module
python3 tests/unit/src/Jenkins_Local_Pipeline/trigger_build.py EGA_Test_Units_SRC_Guardian_Agent
```
*The script monitors the build and exits with 0 (Success) or 1 (Failure).*

### 5. Debugging / Logs
Fetch the console output of the last build for analysis.
```bash
# Default (Api Logs)
python3 tests/unit/src/Jenkins_Local_Pipeline/debug_logs.py

# Specific Module Logs
python3 tests/unit/src/Jenkins_Local_Pipeline/debug_logs.py EGA_Test_Units_SRC_Guardian_Agent
```

---

## 🔧 Troubleshooting

### "Sync failed / Permission denied"
Run `auto_sync.py` again. It uses `sudo` on the remote server to fix permissions (`chown`) before and after the transfer.

### "Job is not parameterized"
If you see this error, it means the job was just created and hasn't run its first "Bootstrap" build yet. The `trigger_build.py` script handles this by falling back to a standard build, so just let it run.

### "List expressions can only contain up to 250 elements"
This occurs if a module has too many test files for a Groovy list.
**Fix**: `create_pipeline.py` automatically handles this by converting the `SINGLE_FILE_PATH` parameter to a free-text input for modules with >200 files. Re-run `create_pipeline.py` to apply this fix.

### "externally-managed-environment"
The pipeline uses a virtual environment (`.venv_jenkins`) defined in the `Jenkinsfile` (Groovy script) to avoid this error. Do not try to `pip install` globally on the server.

---

## 📄 Tool Reference

| Script | description |
|---|---|
| `auto_sync.py` | Smart synchronization tool. Detects root, authenticates via `pexpect`, fixes permissions. |
| `create_pipeline.py` | Pipeline generator. Configures parameters, workspace, and concurrency. |
| `trigger_build.py` | CLI for Jenkins. Triggers builds (parameterized or not) and streams status. |
| `debug_logs.py` | Verification tool. Downloads console text for quick debugging. |
| `setup_jenkins_env.py` | Infrastructure prep. Installs Python venv support on Debian/Ubuntu remote. |
