---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_89ec7e_README"
original_path: "infrastructure/podman/legacy_archive/containers/Jenkins/Master/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Jenkins/Master/README.md`*

---

# Jenkins Master

CI/CD Controller.

## 📦 Service Details
- **Image**: `jenkins/jenkins:lts`
- **Port UI**: 8088 (Mapped)
- **Port Agent**: 50000
- **Config**: Uses JCasC (`jenkins.yaml`) to pre-configure agents `slave-1`, `slave-2`, `slave-3`.

## 🚀 Usage
```bash
./deploy.sh
```
