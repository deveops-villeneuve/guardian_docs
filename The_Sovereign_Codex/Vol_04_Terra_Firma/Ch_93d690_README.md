---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_93d690_README"
original_path: "infrastructure/podman/legacy_archive/containers/DevSecOps/Nexus/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/DevSecOps/Nexus/README.md`*

---

# Nexus Repository Manager

## Overview

Nexus 3 for artifact storage and distribution.

## Repositories

### Pre-configured

| Repository | Type | Format | Purpose |
|------------|------|--------|---------|
| pypi-internal | hosted | PyPI | Python packages |
| npm-internal | hosted | NPM | Node packages |
| docker-internal | hosted | Docker | Container images |
| raw-releases | hosted | Raw | Binary releases |

### Group Repositories

| Repository | Members |
|------------|---------|
| pypi-group | pypi-internal, pypi.org |
| npm-group | npm-internal, npmjs.org |

## Usage

### Python (pip)

```bash
pip install --index-url http://nexus:8081/repository/pypi-group/simple/ package
pip install --trusted-host nexus package
```

### Docker

```bash
docker tag myimage:latest nexus:8082/myimage:latest
docker push nexus:8082/myimage:latest
```

### NPM

```bash
npm config set registry http://nexus:8081/repository/npm-group/
npm publish --registry http://nexus:8081/repository/npm-internal/
```

## Cleanup Policies

- Delete releases older than 90 days (except latest 3)
- Delete snapshots older than 30 days
- Delete unused docker layers after 7 days
