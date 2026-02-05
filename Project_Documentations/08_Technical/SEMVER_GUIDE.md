# Semantic Versioning (SemVer) Guide

## Overview

Guardian Agent Enterprise uses **Semantic Versioning 2.0** for container images.

| Component | Format | Example |
|-----------|--------|---------|
| Production | `MAJOR.MINOR.PATCH` | `3.7.0` |
| Release Candidate | `X.Y.Z-rc.N` | `3.7.0-rc.1` |
| Development | `X.Y.Z-dev.HASH` | `3.7.0-dev.abc123` |

---

## Quick Start

### Get Current Version

```bash
python scripts/semver/get_version.py
# Output: 3.7.0
```

### Build with SemVer

```bash
# Build all components
./scripts/build_images_remote.sh

# Build with RC suffix
./scripts/build_images_remote.sh --suffix=rc.1

# Build and push
./scripts/build_images_remote.sh --push
```

### Bump Version

```python
from scripts.semver.version_manager import GuardianVersionManager

vm = GuardianVersionManager()
vm.bump_patch()  # 3.7.0 → 3.7.1
vm.bump_minor()  # 3.7.1 → 3.8.0
vm.bump_major()  # 3.8.0 → 4.0.0
vm.sync_pyproject()  # Update pyproject.toml
```

---

## Module Structure

```
scripts/semver/
├── __init__.py            # Module exports
├── version_manager.py     # Core version logic (CRUD, sync)
├── build_container.py     # Build images with SemVer
├── get_version.py         # CLI getter for Jenkins
├── register_ledger.py     # Audit Journal MongoDB integration
└── promote_release.py     # ISIS → Production promotion
```

---

## Version Semantics

| Change Type | Version Bump | Example Triggers |
|-------------|--------------|------------------|
| **MAJOR** | Breaking API/Schema | Horus Protocol change, Audit Journal restructure |
| **MINOR** | New features | New scanner, new dashboard |
| **PATCH** | Bug fixes | Security fixes, performance optimization |

---

## CI/CD Integration

### Jenkins Pipeline

```groovy
environment {
    VERSION = sh(script: "python scripts/semver/get_version.py", returnStdout: true).trim()
}
stages {
    stage('Build') {
        sh "python scripts/semver/build_container.py --component api --version ${VERSION}"
    }
}
```

### Shell Script

```bash
VERSION=$(python scripts/semver/get_version.py)
podman build -t localregistry:5000/guardian-api:${VERSION} .
```

---

## Registry Tags

| Tag Format | Environment | Usage |
|------------|-------------|-------|
| `v3.7.0` | Production (K3s) | Immutable, audited |
| `v3.7.0-rc.1` | Staging (ISIS) | Pre-release testing |
| `v3.7.0-dev.xxx` | Development | Local builds |

---

## Audit Journal Integration

Builds are registered in MongoDB `audit_releases` collection:

```bash
python scripts/semver/register_ledger.py --image localregistry:5000/guardian-api:3.7.0
```

---

## Files Modified

- [`VERSION`](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/VERSION) - Single source of truth
- [`pyproject.toml`](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/pyproject.toml) - Synced via `sync_pyproject()`
- [`build_images_remote.sh`](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/scripts/build_images_remote.sh) - Reads VERSION file
