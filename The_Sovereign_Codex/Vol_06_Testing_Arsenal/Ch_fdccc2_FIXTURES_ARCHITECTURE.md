---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_fdccc2_FIXTURES_ARCHITECTURE"
original_path: "Project_Documentations/03_Testing/00_unit/FIXTURES_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Fixtures Architecture

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/FIXTURES_ARCHITECTURE.md`*

---

# 🔧 Arquitetura de Fixtures - Guardian Agent Enterprise

> **Release:** 06 - Justo e Perfeito
> **Atualizado:** 2026-01-02
> **Padrão:** pytest + conftest.py hierárquico

---

## 🔺 Conexão com Tríade

```
ROOT (Define padrões) → FFM (Implementa features) → Testing (Valida com Fixtures)
```

---

## 📁 Hierarquia de `conftest.py`

```
tests/
├── conftest.py                 # 🔴 GLOBAL (324 linhas, 13 fixtures)
│
├── unit/
│   └── src/
│       ├── api/
│       │   ├── conftest.py     # API fixtures
│       │   └── services/
│       │       └── conftest.py # Services fixtures
│       └── guardian_agent/
│           └── ai_agent/
│               └── conftest.py # AI fixtures
│
├── integration/
│   ├── conftest.py             # 🟠 INTEGRATION (187 linhas, 7 fixtures)
│   └── ec2/
│       └── conftest.py         # EC2-specific
│
├── performance/conftest.py     # Performance fixtures
├── security/conftest.py        # Security fixtures
└── e2e/conftest.py             # E2E fixtures
```

---

## 🎯 Padrão Profissional Implementado

### 1. **Injeção de Dependência** ✅

```python
@pytest.fixture
def sample_ec2_instances():
    return [{"InstanceId": "i-123", ...}]

def test_scan_ec2(sample_ec2_instances):  # Fixture injetada!
    assert len(sample_ec2_instances) == 2
```

### 2. **yield (Setup/Teardown)** ✅

```python
@pytest.fixture
def clean_db(real_mongodb_client):
    real_mongodb_client.drop_database("guardian_test")  # SETUP
    yield
    real_mongodb_client.drop_database("guardian_test")  # TEARDOWN
```

### 3. **scope="session"** ✅

```python
@pytest.fixture(scope="session")
def mock_aws_session():
    """Roda UMA VEZ por sessão de testes"""
    session = MagicMock()
    return session
```

### 4. **autouse=True** ✅

```python
@pytest.fixture(autouse=True)
def isolate_external_dependencies(request):
    """Aplica AUTOMATICAMENTE a todos os testes"""
    ...
```

### 5. **Markers** ✅

```python
def pytest_configure(config):
    config.addinivalue_line("markers", "unit: unit test")
    config.addinivalue_line("markers", "integration: integration test")
    config.addinivalue_line("markers", "e2e: end-to-end")
    config.addinivalue_line("markers", "stress: stress test")
    config.addinivalue_line("markers", "security: security test")
    config.addinivalue_line("markers", "performance: performance test")
```

---

## 📋 Fixtures Globais (tests/conftest.py)

| Fixture | Scope | Propósito |
|---------|-------|-----------|
| `isolate_external_dependencies` | function | Dual-Path: mock vs real |
| `check_infrastructure` | function | Smart skip se infra down |
| `mock_aws_session` | session | Mock AWS session |
| `mock_db_manager` | session | Mock MongoDB manager |
| `mock_boto3_client` | function | Mock boto3 |
| `sample_ec2_instances` | function | Dados EC2 de teste |
| `sample_s3_buckets` | function | Dados S3 de teste |
| `sample_iam_roles` | function | Dados IAM de teste |
| `mock_client_error` | function | Factory de ClientError |
| `compliance_test_data` | function | Dados compliance |
| `regions_config` | function | Lista de regiões |
| `isolated` | function | Marca isolado |

---

## 📋 Fixtures de Integração (tests/integration/conftest.py)

| Fixture | Scope | Propósito |
|---------|-------|-----------|
| `configure_remote_environment` | session | Configura ambiente remoto |
| `wait_for_services` | session | Circuit breaker para infra |
| `clean_db` | function | Limpa banco antes/depois |
| `api_url` | function | URL da API |
| `localstack_url` | function | URL LocalStack |
| `mongodb_url` | function | URL MongoDB |
| `real_mongodb_client` | function | Cliente real MongoDB |

---

## 🔄 Dual-Path Switch (Matrix vs Real)

```bash
# Path A: The Matrix (Mock Only) - Default
pytest tests/

# Path B: The Real World (Real AWS/Mongo/Redis)
GUARDIAN_TEST_MODE=real pytest tests/integration/
```

---

## 🛡️ Proteções Implementadas

| Proteção | Descrição |
|----------|-----------|
| **Anti-Hang** | Bloqueia conexões externas em mock mode |
| **Circuit Breaker** | Skip rápido se infra conhecida como DOWN |
| **Smart Skip** | Pula testes se API/Mongo/Redis indisponíveis |
| **CI Detection** | Mock TensorFlow em Jenkins/CI |

---

## 🔗 Referências

- [TEST_PYRAMID.md](../Strategy/TEST_PYRAMID.md) - Estratégia de testes
- [TRIAD_CONNECTIONS.md](../TRIAD_CONNECTIONS.md) - Conexão ROOT↔FFM↔Testing
- [COVERAGE_REPORT.md](./COVERAGE_REPORT.md) - Relatório de cobertura

---

*Atualizado: 2026-01-02 | Tríade: ROOT↔FFM↔Testing*
