---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_fadfec_README"
original_path: "infrastructure/podman/legacy_archive/containers/DevSecOps/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/DevSecOps/README.md`*

---

# DevSecOps Stack

> Jenkins Master + 3 Slaves, SonarQube, Nexus, Registry

## Quick Start

```bash
# Start full stack
podman-compose -f docker-compose.devsecops.yml up -d

# Check status
podman-compose -f docker-compose.devsecops.yml ps
```

## Services

| Service | Port | URL |
|---------|------|-----|
| Jenkins | 8080 | <http://localhost:8080> |
| SonarQube | 9000 | <http://localhost:9000> |
| Nexus | 8081 | <http://localhost:8081> |
| Registry | 5000 | <http://localhost:5000> |

## Default Credentials

| Service | Username | Password |
|---------|----------|----------|
| Jenkins | admin | (get from logs) |
| SonarQube | admin | admin |
| Nexus | admin | (get from /nexus-data/admin.password) |

## Architecture

```
Jenkins Master (:8080)
    ├── Slave CI (:50000)     → Build, Lint, Docker
    ├── Slave QA              → Tests, Coverage
    └── Slave DevSecOps       → SAST, DAST, Scan

SonarQube (:9000) ← PostgreSQL
Nexus (:8081)
Registry (:5000)
```

## Volumes

- `jenkins_home` - Jenkins configuration
- `sonar_data` - SonarQube data
- `nexus_data` - Nexus artifacts
- `registry_data` - Container images

## Network

All services on `devops-network` (172.28.0.0/16)
