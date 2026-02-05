---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_bde0c5_README"
original_path: "infrastructure/podman/legacy_archive/containers/AI_Interfaces/MCP_Server/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/AI_Interfaces/MCP_Server/README.md`*

---

# MCP Server Interface

Standalone module for LLM Model Context Protocol interactions.

## 📦 Service Details
- **Image**: `guardian-agent-mcp:latest`
- **Port**: 9010 (Mapped)
- **Dependencies**: Requires `guardian-agent-api` (from `GA_Light` or `Full`) running on port 8000.

## 🚀 Usage
```bash
./deploy.sh
```
