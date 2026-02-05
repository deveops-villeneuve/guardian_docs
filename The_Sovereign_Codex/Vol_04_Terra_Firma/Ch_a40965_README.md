---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_a40965_README"
original_path: "infrastructure/podman/legacy_archive/containers/Observability/Prometheus/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Observability/Prometheus/README.md`*

---

# Prometheus

Monitoring and alerting toolkit.

## 📦 Service Details
- **Image**: `prom/prometheus:latest`
- **Port**: 9090
- **Config**: `prometheus.yml` (Scrapes host:8000)

## 🚀 Usage
```bash
./deploy.sh
```
