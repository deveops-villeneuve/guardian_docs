---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_149bd0_README"
original_path: "infrastructure/podman/legacy_archive/containers/Observability/Devlake/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Observability/Devlake/README.md`*

---

# Apache Devlake

Open-source data platform for engineering.

## 📦 Service Details
- **Components**:
  - `devlake-ui`: Port 4000
  - `devlake-lake`: Port 8085 (Mapped)
  - `devlake-mysql`: Sidecar (Port 3306 internal)

## 🚀 Usage
```bash
./deploy.sh
```
