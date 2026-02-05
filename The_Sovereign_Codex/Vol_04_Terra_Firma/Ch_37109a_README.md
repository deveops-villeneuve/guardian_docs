---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_37109a_README"
original_path: "infrastructure/podman/legacy_archive/containers/Data_Bases/Postgres/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Data_Bases/Postgres/README.md`*

---

# Postgres Module

This directory contains the Podman Pod definition for running a standalone PostgreSQL 14 instance.

## 📦 Service Details
- **Image**: `postgres:14-alpine`
- **Internal Port**: 5432
- **Exposed Port**: 5433 (To avoid conflict with local Postgres)
- **Default User**: `guardian`
- **Default Database**: `guardian_db`
- **Data Path**: `/var/lib/postgresql/data` (Persisted in `postgres-pvc`)

## 🚀 Independent Usage
To run ONLY Postgres (without Mongo/Redis):

```bash
podman play kube --replace guardian-postgres-pod.yaml
```
