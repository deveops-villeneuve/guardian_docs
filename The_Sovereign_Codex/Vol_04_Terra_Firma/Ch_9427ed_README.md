---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_9427ed_README"
original_path: "infrastructure/podman/legacy_archive/containers/Jenkins/Slave_1/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/Jenkins/Slave_1/README.md`*

---

# Jenkins Slave 1

Inbound agent for CI/CD tasks.

## 📦 Service Details
- **Image**: `jenkins/inbound-agent:latest`
- **Name**: `slave-1`
- **Master**: `http://host.containers.internal:8088`

## 🚀 Usage
```bash
./deploy.sh
```
*Note: You may need to update the pod definition with the `JENKINS_SECRET` from the Master.*
