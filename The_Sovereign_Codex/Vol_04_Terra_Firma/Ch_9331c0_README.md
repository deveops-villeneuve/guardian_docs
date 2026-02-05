---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_9331c0_README"
original_path: "infrastructure/podman/legacy_archive/containers/Data_Bases/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Data_Bases/README.md`*

---

# Guardian Agent Enterprise - Database Infrastructure

This module runs a lightweight pod containing only the databases required for the application.

## 📦 Services
- **MongoDB**: Version 4.4 (Port 27018)
- **Redis**: Version 7-alpine (Port 6380)

*Note: Ports are mapped to 27018 and 6380 to prevent conflicts if you have local services running.*

## 🚀 Usage

### Deploy
```bash
./deploy.sh
```

### Check Status
```bash
./status.sh
```

### Teardown
```bash
./teardown.sh
```

## 💾 Persistence
Data is persisted in shared Podman volumes:
- `mongodb-pvc`
- `redis-pvc`
