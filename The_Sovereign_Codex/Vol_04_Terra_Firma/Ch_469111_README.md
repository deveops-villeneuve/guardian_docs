---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_469111_README"
original_path: "infrastructure/podman/legacy_archive/containers/DevSecOps/SonarQube/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/podman/legacy_archive/containers/DevSecOps/SonarQube/README.md`*

---

# SonarQube Container Configuration

## Overview

SonarQube Community Edition for code quality analysis.

## Configuration

| Property | Value |
|----------|-------|
| Image | `sonarqube:community` |
| Port | 9000 |
| Database | PostgreSQL |
| Memory | 2Gi minimum |

## Plugins (auto-installed)

- Python
- Go
- JavaScript/TypeScript
- Docker
- YAML

## Quality Gate: Guardian Agent

```
Conditions:
- Coverage > 80%
- Duplicated Lines < 3%
- Security Hotspots Reviewed = 100%
- Bugs = 0 (Blocker/Critical)
- Vulnerabilities = 0
- Code Smells < 10 (Critical)
```

## Integration with Jenkins

```groovy
stage('SonarQube Analysis') {
    environment {
        SONAR_TOKEN = credentials('sonar-token')
    }
    steps {
        sh '''
            sonar-scanner \
                -Dsonar.projectKey=guardian-agent-enterprise \
                -Dsonar.host.url=http://sonarqube:9000 \
                -Dsonar.login=$SONAR_TOKEN
        '''
    }
}
```
