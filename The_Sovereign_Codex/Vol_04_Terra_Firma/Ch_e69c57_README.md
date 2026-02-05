---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_e69c57_README"
original_path: "infrastructure/podman/legacy_archive/containers/Data_Bases/Mongodb_4.4/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Data_Bases/Mongodb_4.4/README.md`*

---

# MongoDB 4.4 Module

This directory contains the Podman Pod definition for running a standalone MongoDB 4.4 instance.

## 📦 Service Details
- **Image**: `mongo:4.4`
- **Internal Port**: 27017
- **Exposed Port**: 27018 (To avoid conflict with local Mongo)
- **Data Path**: `/data/db` (Persisted in `mongodb-pvc`)

## 🚀 Independent Usage
To run ONLY MongoDB (without Redis):

```bash
podman play kube --replace guardian-mongodb-pod.yaml
```
