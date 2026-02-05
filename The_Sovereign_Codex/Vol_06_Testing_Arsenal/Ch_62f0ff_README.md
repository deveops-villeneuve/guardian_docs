---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_62f0ff_README"
original_path: "tests/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `tests/README.md`*

---

# Guardian Agent Enterprise - Test Suite

Comprehensive test suite organized by test type and module.

## Quick Start

```bash
# Run all tests
pytest tests/ -v

# Run by type
pytest tests/unit/ -v          # Unit tests
pytest tests/integration/ -v   # Integration tests
pytest tests/security/ -v      # Security tests
```

## Test Structure

```text
tests/
├── unit/                      # 396+ unit tests
│   ├── src/                   # Core module tests
│   │   └── guardian_agent/
│   │       ├── scanner/       # Scanner tests
│   │       ├── ai_agent/      # AI Agent tests
│   │       └── ...
│   ├── guardian_cli_go/       # Go CLI unit tests
│   └── guardian_cli_python/   # Python CLI unit tests
│
├── integration/               # Integration tests (13 files)
│   ├── api_gateway/           # API Gateway tests
│   ├── mcp_server/            # MCP Server tests
│   ├── scanner_database/      # Scanner→DB tests
│   ├── cli_api/               # CLI→API tests
│   ├── ai_agent/              # AI Agent tests
│   └── src/                   # Module integration
│
├── e2e/                       # End-to-End tests (4 files)
│   ├── test_user_journeys.py  # User workflows
│   ├── test_infrastructure.py # Deployment tests
│   ├── test_full_pipeline.py  # Complete pipeline
│   └── terraform/             # Infrastructure
│
├── stress/                    # Stress tests (6 files)
│   └── api_gateway/           # API load/spike tests
│
├── performance/               # Performance tests (7 files)
│   └── api_gateway/           # Response time
│
└── security/                  # Security tests (7 files, 6 levels)
    ├── sast/                  # L1: Static Analysis
    ├── secrets_detection/     # L2: Secrets Detection
    ├── dependencies/          # L3: Dependency Scanning
    ├── dast/                  # L4: Dynamic Analysis
    ├── penetration/           # L5: Penetration Testing
    └── compliance/            # L6: Compliance
```

## Remote Services (192.168.1.48)

| Service | Port | Pod |
| :--- | :--- | :--- |
| **Guardian Agent API** | 8080 | guardian-pod |
| **MCP Server** | 8001 | guardian-pod |
| **AIA-Torre API** | 8000 | mcp-services-pod |

## Test Types

| Type | Files | Purpose | When to Run |
| :--- | :--- | :--- | :--- |
| **unit** | 396+ | Module isolation | Every commit |
| **integration** | 13 | Module interaction | PR merge |
| **e2e** | 4 | Full pipeline | Release |
| **stress** | 6 | Load limits | Weekly |
| **performance** | 7 | Baseline metrics | Daily |
| **security** | 7 | Vulnerabilities | See levels |

## Running Tests

### By Type

```bash
pytest tests/unit/ -v --tb=short
pytest tests/integration/ -v -s
pytest tests/e2e/ -v -s
pytest tests/stress/ -v -s
pytest tests/performance/ -v -s
pytest tests/security/ -v -s
```

### By Module

```bash
# CLI tests
pytest tests/*/guardian_cli_go/ -v

# Scanner tests
pytest tests/unit/src/guardian_agent/scanner/ -v

# API Gateway tests
pytest tests/*/api_gateway/ -v
```

### With Coverage

```bash
pytest tests/unit/ -v --cov=src --cov-report=html
open htmlcov/index.html
```

### Markers

```python
@pytest.mark.unit          # Unit tests
@pytest.mark.integration   # Integration tests
@pytest.mark.e2e           # End-to-end tests
@pytest.mark.stress        # Stress tests
@pytest.mark.performance   # Performance tests
@pytest.mark.security      # Security tests
@pytest.mark.slow          # Slow tests
@pytest.mark.aws           # Requires AWS
```

## Security Test Levels

| Level | Category | Frequency | Blocking |
| :--- | :--- | :--- | :--- |
| L1 | SAST | Every commit | ✅ |
| L2 | Secrets | Every commit | ✅ |
| L3 | Dependencies | Daily | ⚠️ |
| L4 | DAST | Weekly | ⚠️ |
| L5 | Penetration | Release | ❌ |
| L6 | Compliance | Release | ❌ |

```bash
# Pre-commit security (L1+L2)
pytest tests/security/sast/ tests/security/secrets_detection/ -v

# Full security scan
pytest tests/security/ -v
```

## CI/CD Integration

### GitHub Actions

```yaml
test:
  runs-on: ubuntu-latest
  steps:
    - uses: actions/checkout@v4
    - name: Unit Tests
      run: pytest tests/unit/ -v --tb=short
    - name: Security (L1+L2)
      run: pytest tests/security/sast/ tests/security/secrets_detection/ -v
    - name: Integration
      run: pytest tests/integration/ -v
```

### Jenkins

```groovy
stage('Test') {
    parallel {
        stage('Unit') { sh 'pytest tests/unit/ -v' }
        stage('Security') {
            sh 'pytest tests/security/sast/ tests/security/secrets_detection/ -v'
        }
    }
}
```

## Remote Testing

Integration tests run against live system at `192.168.1.48`:

```bash
# Set environment
export API_URL="http://192.168.1.48:8080"
export MCP_URL="http://192.168.1.48:8001"

# Run integration tests
pytest tests/integration/ -v
```

## Test Results Summary

| Category | Tests | Status | Remote (192.168.1.5) |
| :--- | :--- | :--- | :--- |
| Unit Tests | 396+ | ✅ | N/A |
| Integration | 81+ | ✅ | 🚀 100% (25/25Files) |
| E2E | 10+ | ✅ | ✅ |
| Security | 23+ | ✅ | ✅ |
| Stress | 9+ | ✅ | ✅ |
| Performance | 7+ | ✅ | ✅ |

## Documentation

- [Security Tests](security/README.md) - Security levels
- [Stress Tests](stress/README.md) - Load testing
- [Performance Tests](performance/README.md) - Baseline metrics
