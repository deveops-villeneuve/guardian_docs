---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_03b20d_README"
original_path: "Project_Documentations/07_Components/SDK/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/SDK/README.md`*

---

# Guardian SDK Python

> **Status:** 🚧 Development (pre-release) | **Future PyPI:** `guardian-sdk`

SDK oficial em Python para integração com o Guardian Agent Enterprise.

## Instalação

### Desenvolvimento Local (Monorepo)

```bash
cd libs/guardian-sdk-python
pip install -e .
```

### Futura instalação via PyPI

```bash
pip install guardian-sdk
```

## Quick Start

```python
from guardian_sdk import GuardianClient

# Initialize client
client = GuardianClient(
    api_url="https://api.guardian-security.io",
    api_key="your-api-key"
)

# Start a scan
scan = client.scans.create(
    account_id="123456789012",
    services=["s3", "ec2", "iam"],
    scan_type="full_discovery"
)

# Wait for completion
result = scan.wait()
print(f"Findings: {result.total_findings}")

# List findings
findings = client.findings.list(severity="CRITICAL")
for finding in findings:
    print(f"[{finding.severity}] {finding.title}")

# Evaluate decrees
evaluation = client.decrees.evaluate(
    resource_type="s3_bucket",
    resource_data={"ComplianceScore": 25, "SecurityIssues": ["PUBLIC_ACCESS"]}
)
print(f"Violations: {evaluation.violation_count}")
```

## Estrutura do SDK

```
guardian-sdk-python/
├── src/guardian_sdk/
│   ├── __init__.py          # Public exports
│   ├── client.py             # GuardianClient
│   ├── config.py             # Configuration
│   ├── exceptions.py         # Custom exceptions
│   ├── services/
│   │   ├── __init__.py
│   │   ├── base.py           # BaseService
│   │   ├── scans.py          # ScanService
│   │   ├── findings.py       # FindingsService
│   │   ├── decrees.py        # DecreesService
│   │   └── compliance.py     # ComplianceService
│   ├── models/
│   │   ├── __init__.py
│   │   ├── scan.py           # Scan, ScanResult
│   │   ├── finding.py        # Finding
│   │   ├── decree.py         # Decree, Evaluation
│   │   └── common.py         # Pagination, etc.
│   └── utils/
│       ├── __init__.py
│       ├── http.py           # HTTP client wrapper
│       └── retry.py          # Retry logic
├── tests/
├── docs/
├── pyproject.toml
└── README.md
```

## Features

- ✅ Async/await support
- ✅ Type hints (full typing)
- ✅ Pydantic models
- ✅ Automatic retries
- ✅ Rate limiting handling
- ✅ Comprehensive logging

## Documentação

- [API Reference](docs/api-reference.md)
- [Authentication](docs/authentication.md)
- [Error Handling](docs/error-handling.md)
- [Examples](docs/examples.md)

## Roadmap

- [x] Core structure
- [x] GuardianClient
- [x] ScanService
- [x] FindingsService
- [x] DecreesService
- [ ] ComplianceService
- [ ] ReportsService
- [ ] WebSocket support
- [ ] CLI wrapper
- [ ] PyPI publication
