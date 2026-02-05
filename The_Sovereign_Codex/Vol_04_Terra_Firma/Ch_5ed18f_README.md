---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_5ed18f_README"
original_path: "infrastructure/podman/legacy_archive/containers/Data_Bases/Redis/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Data_Bases/Redis/README.md`*

---

# Redis Module

This directory contains the Podman Pod definition for running a standalone Redis 7 instance.

## 📦 Service Details
- **Image**: `redis:7-alpine`
- **Internal Port**: 6379
- **Exposed Port**: 6380 (To avoid conflict with local Redis)
- **Data Path**: `/data` (Persisted in `redis-pvc`)

## 🚀 Independent Usage
To run ONLY Redis (without Mongo):

```bash
podman play kube --replace guardian-redis-pod.yaml
```
