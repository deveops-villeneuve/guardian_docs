---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_7b3558_REFINED_COVERAGE_PLAN"
original_path: "Project_Documentations/03_Testing/Planning/REFINED_COVERAGE_PLAN.md"
migration_date: "2026-01-31"
---

# Refined Coverage Plan

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Planning/REFINED_COVERAGE_PLAN.md`*

---

# 📋 Refined Test Coverage Plan

> Plano detalhado para atingir 80%+ de cobertura de testes

**Data**: 2025-12-27
**Target**: 80% cobertura geral
**Prazo**: 4 Sprints (8 semanas)

---

## 📊 Estado Atual vs Meta

| Componente | Atual | Meta | Gap | Testes Necessários |
|------------|-------|------|-----|-------------------|
| **API Layer** | 137% | 90% | ✅ 0 | Manutenção |
| **Scanner Engine** | 54% | 80% | 26% | +188 testes |
| **AI Agent** | 91% | 85% | ✅ 0 | Manutenção |
| **CLI Go** | 14% | 70% | 56% | +28 testes |
| **MCP Server** | 79% | 80% | 1% | +2 testes |
| **Remediation** | ~30% | 70% | 40% | +5 testes |

**Total Estimado**: ~223 novos testes

---

## 🔍 Análise Detalhada por Categoria de Scanner

| Categoria | Src | Tests | Cobertura | Prioridade | Testes Faltando |
|-----------|-----|-------|-----------|------------|-----------------|
| **financial** | 7 | 1 | 14% | 🔴 Alta | +5 |
| **game_tech** | 7 | 1 | 14% | 🟡 Média | +5 |
| **gen_ai** | 8 | 1 | 12% | 🔴 Alta | +6 |
| **marketplace** | 9 | 1 | 11% | 🟡 Média | +6 |
| **satellite** | 4 | 1 | 25% | 🟢 Baixa | +2 |
| **developer_tools** | 50 | 13 | 26% | 🔴 Alta | +27 |
| **management** | 137 | 58 | 42% | 🔴 Alta | +52 |
| **compute** | 53 | 21 | 40% | 🔴 Alta | +22 |
| **machine_learning** | 73 | 44 | 60% | 🟡 Média | +15 |
| **storage** | 32 | 22 | 69% | 🟡 Média | +4 |
| **analytics** | 32 | 26 | 81% | ✅ OK | +0 |
| **database** | 33 | 36 | 109% | ✅ OK | +0 |
| **network** | 23 | 27 | 117% | ✅ OK | +0 |
| **security** | 47 | 57 | 121% | ✅ OK | +0 |

**Subtotal Scanner**: +144 testes

---

## 🗓️ Plano de Sprints

### Sprint 1: CLI Go (Semanas 1-2) 🔴

**Objetivo**: Elevar CLI Go de 14% para 70%

| Arquivo Go | Teste a Criar | Prioridade |
|------------|---------------|------------|
| `cmd/guardian-cli/main.go` | `main_test.go` | Alta |
| `commands/auth.go` | `auth_test.go` | Alta |
| `commands/admin.go` | `admin_test.go` | Alta |
| `commands/admin_supreme.go` | `admin_supreme_test.go` | Alta |
| `commands/simulate.go` | `simulate_test.go` | Média |
| `internal/auth/device_flow.go` | `device_flow_test.go` | Alta |
| `internal/auth/admin_gate.go` | `admin_gate_test.go` | Alta |
| `internal/aws/session_manager.go` | `session_manager_test.go` | Alta |
| `internal/resilience/auto_healing.go` | `auto_healing_test.go` | Média |
| `internal/governance/policy_engine.go` | `policy_engine_test.go` | Média |
| `internal/ui/renderer.go` | `renderer_test.go` | Baixa |
| `internal/engine/concurrent_scanner.go` | `concurrent_scanner_test.go` | Alta |
| `internal/middleware/entitlements.go` | `entitlements_test.go` | Alta |
| `internal/security/panic.go` | `panic_test.go` | **Done** |
| `internal/security/memory.go` | `memory_test.go` | **Done** |
| `internal/security/antitamper.go` | `antitamper_test.go` | **Done** |
| `config/config.go` | `config_test.go` | Alta |
| `config/storage.go` | `storage_test.go` | Média |

**Estrutura de Testes Go**:

```
tests/unit/guardian_cli_go/
├── cmd/
│   └── guardian-cli/
│       ├── main_test.go
│       └── commands/
│           ├── auth_test.go
│           ├── admin_test.go
│           ├── admin_supreme_test.go
│           └── simulate_test.go
├── internal/
│   ├── auth/
│   │   ├── device_flow_test.go
│   │   └── admin_gate_test.go
│   ├── aws/
│   │   └── session_manager_test.go
│   ├── resilience/
│   │   └── auto_healing_test.go
│   ├── governance/
│   │   └── policy_engine_test.go
│   ├── engine/
│   │   └── concurrent_scanner_test.go
│   └── middleware/
│       └── entitlements_test.go
└── config/
    ├── config_test.go
    └── storage_test.go
```

**Entrega**: 15 arquivos de teste Go (~500 linhas)

---

### Sprint 2: Scanner Critical Gaps (Semanas 3-4) 🔴

**Objetivo**: Cobrir categorias < 50%

#### 2.1 Developer Tools (26% → 80%)

```python
tests/unit/src/guardian_agent/scanner/developer_tools/
├── test_codebuild_scanner.py       # +3 testes
├── test_codepipeline_scanner.py    # +3 testes
├── test_codecommit_scanner.py      # +3 testes
├── test_codedeploy_scanner.py      # +3 testes
├── test_codeartifact_scanner.py    # +3 testes
├── test_cloud9_scanner.py          # +3 testes
├── test_xray_scanner.py            # +3 testes
├── test_fis_scanner.py             # +3 testes
└── test_appconfig_scanner.py       # +3 testes
```

**Testes**: +27

#### 2.2 Management (42% → 80%)

```python
tests/unit/src/guardian_agent/scanner/management/
├── cost_optimization/
│   ├── test_cost_explorer_scanner.py   # +5
│   ├── test_budgets_scanner.py         # +5
│   └── test_savings_plans_scanner.py   # +5
├── governance/
│   ├── test_organizations_scanner.py   # +5
│   ├── test_config_rules_scanner.py    # +5
│   └── test_service_catalog_scanner.py # +5
└── operations/
    ├── test_ssm_scanner.py             # +5
    ├── test_cloudwatch_scanner.py      # +5
    ├── test_eventbridge_scanner.py     # +5
    └── test_health_scanner.py          # +5
```

**Testes**: +50

#### 2.3 Compute (40% → 80%)

```python
tests/unit/src/guardian_agent/scanner/compute/
├── test_ec2_instances_scanner.py    # +5
├── test_ec2_ami_scanner.py          # +3
├── test_autoscaling_scanner.py      # +3
├── test_lightsail_scanner.py        # +3
├── test_batch_scanner.py            # +3
├── containers/
│   ├── test_fargate_scanner.py      # +3
│   └── test_ecr_scanner.py          # +3
```

**Testes**: +23

**Entrega Sprint 2**: ~100 novos testes Python

---

### Sprint 3: Scanner Secondary Gaps (Semanas 5-6) 🟡

#### 3.1 Gen AI (12% → 80%)

```python
tests/unit/src/guardian_agent/scanner/gen_ai/
├── test_bedrock_scanner.py          # +3
├── test_bedrock_agent_scanner.py    # +3
└── test_bedrock_kb_scanner.py       # +3
```

**Testes**: +9

#### 3.2 Financial (14% → 80%)

```python
tests/unit/src/guardian_agent/scanner/financial/
├── test_cost_optimization_hub_scanner.py  # +3
├── test_billing_scanner.py                # +3
```

**Testes**: +6

#### 3.3 Game Tech (14% → 80%)

```python
tests/unit/src/guardian_agent/scanner/game_tech/
├── test_gamelift_scanner.py         # +3
├── test_gamesparks_scanner.py       # +2
```

**Testes**: +5

#### 3.4 Marketplace (11% → 80%)

```python
tests/unit/src/guardian_agent/scanner/marketplace/
├── test_marketplace_scanner.py      # +3
├── test_data_exchange_scanner.py    # +3
```

**Testes**: +6

#### 3.5 Machine Learning (60% → 80%)

```python
tests/unit/src/guardian_agent/scanner/machine_learning/
├── test_sagemaker_notebook_scanner.py  # +5
├── test_forecast_scanner.py            # +3
├── test_personalize_scanner.py         # +3
├── test_rekognition_scanner.py         # +3
```

**Testes**: +14

#### 3.6 Storage (69% → 80%)

```python
tests/unit/src/guardian_agent/scanner/storage/
├── test_fsx_scanner.py              # +2
├── test_storage_gateway_scanner.py  # +2
```

**Testes**: +4

**Entrega Sprint 3**: ~44 novos testes Python

---

### Sprint 4: Integration & E2E (Semanas 7-8) 🟢

#### 4.1 Integration Tests

```python
tests/integration/
├── cli_api/
│   ├── test_device_flow_integration.py    # CLI ↔ API
│   └── test_scan_execution_flow.py        # Full scan
├── scanner_database/
│   ├── test_findings_persistence.py       # Scanner → MongoDB
│   └── test_resource_indexing.py          # Resources → DB
├── mcp_scanner/
│   ├── test_mcp_scan_tool.py              # MCP → Scanner
│   └── test_mcp_compliance_tool.py        # MCP → Compliance
└── api_identity/
    ├── test_tier_entitlements.py          # API → Identity
    └── test_session_management.py         # Sessions flow
```

**Testes**: +8

#### 4.2 E2E Tests

```python
tests/e2e/
├── test_demo_tier_workflow.py       # Demo user complete flow
├── test_pro_tier_aws_scan.py        # Pro with real AWS mock
├── test_enterprise_multicloud.py    # Enterprise features
└── test_admin_supreme_flow.py       # Admin commands
```

**Testes**: +4

#### 4.3 MCP Final Coverage

```python
tests/unit/src/mcp/
├── test_demo_mode.py                # +1
├── test_aws_helpers.py              # +1
```

**Testes**: +2

**Entrega Sprint 4**: ~14 novos testes

---

### Sprint 5: Osiris Plan (Semanas 9-10) 🔵

**Objetivo**: MockSandbox Coverage | **Testes**: +15 (Go)

| Arquivo Go | Teste a Criar | Prioridade |
|------------|---------------|------------|
| `internal/schema/loader.go` | `loader_test.go` | **Done** |
| `internal/sandbox/mock_engine.go` | `mock_engine_test.go` | **Done** |
| `internal/sandbox/state_machine.go` | `state_machine_test.go` | **Done** |
| `internal/sandbox/template_resolver.go` | `template_test.go` | P1 |

**Estrutura**:

```
tests/unit/guardian_cli_go/
├── internal/
│   ├── schema/
│   │   └── loader_test.go ✅
│   └── sandbox/
│       ├── state_machine_test.go ✅
│       └── mock_engine_test.go
```

---

## 📈 Projeção de Cobertura

| Sprint | Testes Adicionados | Cobertura Projetada |
|--------|-------------------|---------------------|
| Atual | 507 | 57% |
| Sprint 1 | +15 Go | 59% |
| Sprint 2 | +100 | 68% |
| Sprint 3 | +44 | 73% |
| Sprint 4 | +14 | 75% |
| **Total** | **+173** | **75-80%** |

---

## 🎯 Métricas de Sucesso

| Métrica | Target |
|---------|--------|
| Cobertura Geral | ≥75% |
| Cobertura CLI Go | ≥70% |
| Cobertura Scanner | ≥70% |
| Cobertura API | ≥90% |
| Zero Categorias < 50% | ✅ |

---

## 🛠️ Ferramentas e Comandos

### Python Tests

```bash
# Run all tests
pytest tests/ -v --cov=src --cov-report=html

# Run specific category
pytest tests/unit/src/guardian_agent/scanner/compute -v

# Coverage report
coverage run -m pytest tests/
coverage report --show-missing
```

### Go Tests

```bash
# Run Go tests
cd src/guardian_cli_go
go test ./... -v -cover

# With coverage
go test ./... -coverprofile=coverage.out
go tool cover -html=coverage.out
```

### CI Integration

```yaml
# .github/workflows/test-coverage.yml
- name: Python Coverage
  run: pytest --cov=src --cov-fail-under=75

- name: Go Coverage
  run: go test ./... -coverprofile=coverage.out
```

---

## 📝 Template de Teste Python

```python
"""Tests for {scanner_name}_scanner.py"""
import pytest
from unittest.mock import MagicMock, patch

from src.guardian_agent.scanner.{category}.{scanner_name}_scanner import (
    {ScannerClass}
)


class Test{ScannerClass}:
    """Unit tests for {ScannerClass}."""

    @pytest.fixture
    def scanner(self):
        """Create scanner instance."""
        return {ScannerClass}()

    @pytest.fixture
    def mock_boto_client(self):
        """Mock boto3 client."""
        with patch('boto3.client') as mock:
            yield mock

    def test_scan_returns_findings(self, scanner, mock_boto_client):
        """Test that scan returns findings list."""
        mock_boto_client.return_value.{api_call}.return_value = {
            '{Resource}s': [{'Id': 'test-1'}]
        }

        findings = scanner.scan()

        assert isinstance(findings, list)
        assert len(findings) > 0

    def test_scan_handles_empty_response(self, scanner, mock_boto_client):
        """Test handling of empty API response."""
        mock_boto_client.return_value.{api_call}.return_value = {
            '{Resource}s': []
        }

        findings = scanner.scan()

        assert findings == []

    def test_scan_handles_api_error(self, scanner, mock_boto_client):
        """Test handling of API errors."""
        from botocore.exceptions import ClientError
        mock_boto_client.return_value.{api_call}.side_effect = ClientError(
            {'Error': {'Code': 'AccessDenied'}}, '{api_call}'
        )

        with pytest.raises(ClientError):
            scanner.scan()
```

---

## 📝 Template de Teste Go

```go
package {package}_test

import (
    "testing"

    "{module}/internal/{package}"
)

func Test{FunctionName}(t *testing.T) {
    tests := []struct {
        name    string
        input   string
        want    string
        wantErr bool
    }{
        {
            name:  "valid input",
            input: "test",
            want:  "expected",
        },
        {
            name:    "invalid input",
            input:   "",
            wantErr: true,
        },
    }

    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            got, err := {package}.{FunctionName}(tt.input)

            if (err != nil) != tt.wantErr {
                t.Errorf("error = %v, wantErr %v", err, tt.wantErr)
                return
            }

            if got != tt.want {
                t.Errorf("got = %v, want %v", got, tt.want)
            }
        })
    }
}
```

---

## ✅ Checklist de Execução

### Sprint 1

- [ ] Criar estrutura de pastas para testes Go
- [ ] Implementar `auth_test.go`
- [ ] Implementar `admin_test.go`
- [ ] Implementar `device_flow_test.go`
- [ ] Implementar demais testes CLI
- [ ] Validar cobertura Go ≥70%

### Sprint 2

- [ ] Developer Tools: +27 testes
- [ ] Management: +50 testes
- [ ] Compute: +23 testes
- [ ] Validar cobertura Scanner ≥60%

### Sprint 3

- [ ] Gen AI: +9 testes
- [ ] Financial: +6 testes
- [ ] Machine Learning: +14 testes
- [ ] Validar cobertura Scanner ≥70%

### Sprint 4

- [ ] Integration tests: +8
- [ ] E2E tests: +4
- [ ] MCP final: +2
- [ ] Validar cobertura geral ≥75%

---

*Plano de Cobertura v1.0 - 2025-12-27*
