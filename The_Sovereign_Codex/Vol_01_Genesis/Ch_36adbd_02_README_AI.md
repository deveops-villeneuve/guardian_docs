---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_36adbd_02_README_AI"
original_path: "Project_Documentations/00_ROOT/02_README_AI.md"
migration_date: "2026-01-31"
---

# 02 Readme Ai

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/02_README_AI.md`*

---

# Guardian Agent Enterprise - AI Context Document

> **Version**: 4.0.6 (Rel 06) | **Updated**: January 2, 2026 | **Tests**: 1,170+ passing

## 🎯 Project Overview

Guardian Agent is an **enterprise-grade AWS security scanner** that analyzes AWS resources for security vulnerabilities, compliance issues, and misconfigurations across **107 AWS services**.

### Key Capabilities

- **Automated Security Scanning**: Discovers and analyzes AWS resources
- **Multi-Framework Compliance**: CIS, GDPR, HIPAA, PCI-DSS, LGPD, SOC 2, ISO 27001
- **AI-Enhanced Analysis**: ML-based anomaly detection and correlation
- **Auto-Remediation**: Automated fixes for common security issues
- **MCP Server**: Model Context Protocol interface for LLM integration
- **FinOps & Monitoring**: Burn Rate tracking, Telegram Bot controls, K3s/AWS Hybrid Architecture
- **Tier System**: 5 subscription levels (Demo → Pro → Premium → Ultra → Enterprise)

---

## 📁 Code Structure

```
src/
├── guardian_agent/          # Core scanner engine (Python)
│   ├── scanner/             # AWS service scanners (719 files)
│   ├── ai_agent/            # ML models and Matrix Service
│   ├── analyzer/            # Compliance calculators
│   └── monetization/        # Tier system & payment gateway
│
├── guardian_cli_go/         # Guardian CLI V2 (Go)
│   ├── cmd/                 # Cobra Commands (scan, deploy, ascend)
│   └── internal/            # Core Logic (Sandbox, Auth, gRPC)
│
├── api/                     # FastAPI Gateway & Services
│   ├── routes/              # API endpoints
│   └── services/            # Business logic (inc. FinOps Handler)
│
├── bot/                     # Telegram Bot Controller (Go)
│   └── feature_flags.go     # Feature Switching Logic
│
├── finance/                 # FinOps Module (Go)
│   └── burn_rate.go         # Burn Rate Calculator
│
└── mcp/                     # Model Context Protocol Server (Python)
    └── server.py            # LLM Integration
```

---

## 📊 Current Metrics

| Metric | Value |
|--------|------:|
| Source Files (Python) | 927 |
| Source Files (Go) | 92 |
| Test Files | 2,162 |
| Unit Tests | 1,170+ |
| Scanner Files | 719 |
| AWS Services | 107 |
| Horus Schemas | 21,744 |
| Documentation Pillars | 17 |

---

## 🧪 Testing

### Run Tests

```bash
# All unit tests
pytest tests/unit/ -q

# Specific scanner tests
pytest tests/unit/src/guardian_agent/scanner/ -q

# With coverage
pytest tests/unit/ --cov=src --cov-report=term-missing
```

### Test Structure

```
tests/
├── unit/src/                    # Unit tests (mirror src/)
│   ├── guardian_agent/scanner/  # Scanner tests
│   ├── mcp/                     # MCP server tests
│   └── api/                     # API tests
├── integration/                 # Integration tests
├── e2e/                         # End-to-end tests
└── performance/                 # Performance tests
```

---

## 🔧 Key Patterns

### Scanner Pattern (Composite)

All scanners inherit from `BaseScannerWithErrorHandling`:

```python
from guardian_agent.scanner.base_scanner import BaseScannerWithErrorHandling

class MyScanner(BaseScannerWithErrorHandling):
    def get_service_name(self) -> str:
        return "myservice"

    def scan(self, regions: list[str]) -> dict:
        client = self.session.client(self.get_service_name())
        # Use self._safe_call() for error handling
        result = self._safe_call(client, "list_resources", "description")
        return {"myservice": result}
```

### Testing Pattern

```python
# Proper boto3 exception mocking (Rule 15)
class MockNoSuchEntityException(Exception):
    pass

def create_client_mock():
    client = MagicMock()
    client.exceptions.NoSuchEntityException = MockNoSuchEntityException
    client.list_resources.return_value = {"Resources": []}  # Typed, not MagicMock
    return client
```

---

## 📚 Documentation Index

| Document | Purpose |
|----------|---------|
| `docs/INDEX.md` | Documentation navigation |
| `docs/LLM_Notebooks/README.md` | **LLM Optimized Notebooks** (Phase 4) |
| `docs/PROJECT_STRUCTURE.md` | Code organization |
| `docs/architecture/SCANNER_ARCHITECTURE.md` | Scanner design |
| `docs/standards/PYTHON_CODING_STANDARDS.md` | Coding standards |
| `.cursorrules` | AI assistant rules (15 rules) |

---

## ⚡ Quick Commands

```bash
# Install dependencies
poetry install

# Run scanner
poetry run python -m guardian_agent.main

# Run API server
python run_api.py

# Run MCP server
python -m mcp.server

# Run tests
pytest tests/unit/ -q

# Lint code
ruff check src/

# K3s Smoke Test
go run scripts/smoke_test.go

# Deploy (Go CLI)
guardian deploy --enable-finops
```

---

## 🔒 Security Focus

The scanner detects:

- **IAM Issues**: Root MFA, access key rotation, password policies
- **S3 Exposure**: Public buckets, missing encryption, no logging
- **Database Risks**: Public RDS, unencrypted storage, no backups
- **Network Gaps**: Open security groups, missing VPC flow logs
- **Secrets Exposure**: Hardcoded credentials, unrotated secrets

---

## 🤖 For AI Assistants

### Before Writing Code

1. Read `.cursorrules` - Contains 15 mandatory rules
2. Check `docs/standards/PYTHON_CODING_STANDARDS.md`
3. Follow Rule 15: **Comprehensive Testing - No Shortcuts**

### Key Rules

- **Rule 13**: Max 250 lines per file
- **Rule 15**: No simplified mocks - use typed returns and real exception classes
- **Rule 11**: End responses with ⭐⭐⭐⭐⭐

### Import Patterns

```python
# Scanner imports
from guardian_agent.scanner.base_scanner import BaseScannerWithErrorHandling
from guardian_agent.scanner.compute.ec2.main import EC2Scanner

# API imports
from api.services.scan_service import ScanService

# MCP imports
from mcp.server import MCPServer
from mcp.utils.cache import CacheManager
```

---

> **Note**: This document is optimized for LLM context consumption. For detailed information, see the linked documents.
