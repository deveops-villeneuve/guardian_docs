---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_b7ceeb_README"
original_path: "infrastructure/podman/legacy_archive/containers/Observability/Flower/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Observability/Flower/README.md`*

---

# Flower Monitoring

Standalone module for Celery task monitoring.

## 📦 Service Details
- **Image**: Uses `guardian-agent-api:latest`
- **Port**: 5555
- **Dependencies**: Requires Redis (from `Data_Bases` module).

## 🚀 Usage
```bash
./deploy.sh
```
