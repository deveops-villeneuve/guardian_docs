---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_31b4a5_README"
original_path: "infrastructure/podman/legacy_archive/containers/Observability/Grafana/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Observability/Grafana/README.md`*

---

# Grafana

Analytics and visualization platform.

## 📦 Service Details
- **Image**: `grafana/grafana:latest`
- **Port**: 3000
- **Storage**: Uses Data_Bases/Postgres (ensure it is running/created DB 'grafana') or internal.
- **Default Login**: admin / admin

## 🚀 Usage
```bash
./deploy.sh
```
