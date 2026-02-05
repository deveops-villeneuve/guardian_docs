# 🔴 Análise de Falhas de Testes - Causas e Efeitos

> **Data**: 2026-01-31  
> **Commit**: a522b13ec  
> **Total Executado**: 664 testes  
> **Passou**: 573 (86.3%)  
> **Falhou**: 61 (9.2%)  
> **Skipped**: 26 (3.9%)  

---

## 📋 Sumário Executivo

Este documento analisa as **61 falhas restantes** na pirâmide de testes do Guardian Agent Enterprise, categorizando-as por domínio, identificando causas raízes e propondo remediações.

| Categoria | Qtd | % do Total | Severidade |
|-----------|-----|-----------|------------|
| Privilege Escalation | 13 | 21% | 🔴 Alta |
| CLI Resilience (Fuzz) | 5 | 8% | 🟡 Média |
| Secrets Detection | 2 | 3% | 🔴 Alta |
| Stress Tests | 2 | 3% | 🟡 Média |
| Data Layer | 4 | 7% | 🟡 Média |
| Remediation Executor | 2 | 3% | 🟡 Média |
| GCP/Thoth | 2 | 3% | 🟡 Média |
| Outros | 31 | 51% | 🟢 Baixa |

---

## 🔐 1. Privilege Escalation Tests (13 falhas)

### 📍 Localização

`tests/security/test_privilege_escalation.py`

### 🧬 Causa Raiz

Os testes importam módulos de autorização que **não existem na implementação atual**:

```python
from guardian_agent.api.auth.authorization import can_perform_action
from guardian_agent.api.auth.authorization import can_change_role
from guardian_agent.api.auth.authorization import can_access_resource
from guardian_agent.api.auth.jwt_handler import create_token, verify_token
```

**Erro específico**: `ModuleNotFoundError: No module named 'guardian_agent.api.auth.authorization'`

### ⚡ Efeito

- Testes de segurança críticos não podem ser executados
- Não há validação automatizada de RBAC
- Vulnerabilidades de privilege escalation podem passar despercebidas

### 🛠️ Remediação Proposta

| Ação | Esforço | Prioridade |
|------|---------|------------|
| Implementar módulo `authorization.py` | 8h | 🔴 Alta |
| Implementar `jwt_handler.py` | 4h | 🔴 Alta |
| Implementar `ResourceRepository` com RBAC | 6h | 🔴 Alta |

**Estrutura necessária**:

```text
src/guardian_agent/api/auth/
├── __init__.py
├── authorization.py     # can_perform_action, can_access_resource, etc.
├── jwt_handler.py       # create_token, verify_token
└── rbac.py              # Role definitions
```

### 📊 Testes Afetados

| Teste | Função Ausente |
|-------|----------------|
| `test_viewer_cannot_create_resources` | `can_perform_action()` |
| `test_viewer_cannot_delete_resources` | `can_perform_action()` |
| `test_viewer_cannot_modify_rbac` | `can_perform_action()` |
| `test_viewer_cannot_approve_remediations` | `can_perform_action()` |
| `test_editor_cannot_escalate_to_admin` | `can_change_role()` |
| `test_user_cannot_access_other_org_resources` | `can_access_resource()` |
| `test_user_cannot_view_other_user_profile` | `can_view_user_profile()` |
| `test_user_cannot_modify_other_user_settings` | `can_modify_user()` |
| `test_cannot_forge_role_in_token` | `create_token()`, `verify_token()` |
| `test_cannot_extend_token_permissions` | `validate_scope()` |
| `test_cannot_bypass_rbac_via_direct_db_access` | `ResourceRepository` |
| `test_cannot_bypass_rbac_via_api_injection` | `build_query_filter()` |
| `test_admin_actions_require_mfa` | `require_mfa_for_action()` |

---

## 🔨 2. CLI Resilience (Fuzz) Tests (5 falhas)

### 📍 Localização (CLI)

`tests/security/resilience/test_cli_resilience.py`

### 🧬 Causa Raiz (CLI)

O teste tenta **compilar um novo binário** (`guardian-cli-fuzz`) mas falha porque:

1. O diretório `cmd/guardian-cli` pode ter configurações diferentes
2. O binário compilado pode ter path diferente do esperado
3. Os fuzz arguments podem causar **panic real** no CLI

```python
CLI_BINARY_PATH = os.path.join(CLI_SOURCE_DIR, "guardian-cli-fuzz")
cmd = ["go", "build", "-o", CLI_BINARY_PATH, "./cmd/guardian-cli"]
```

### ⚡ Efeito (CLI)

- Vulnerabilidades de crash por input malicioso não são detectadas
- CLI pode sofrer panic com argumentos não esperados
- Falta de hardening contra fuzzing

### 🛠️ Remediação Proposta (CLI)

| Ação | Esforço | Prioridade |
|------|---------|------------|
| Usar binário existente em `dist/` | 30min | 🟡 Média |
| Adicionar recover() pattern no CLI Go | 4h | 🟡 Média |
| Melhorar input validation no CLI | 2h | 🟡 Média |

**Correção imediata**:

```python
# Usar binário pré-compilado
CLI_BINARY_PATH = "src/guardian_cli_go/dist/guardian-cli-linux-amd64"
```

---

## 🔑 3. Secrets Detection Tests (2 falhas)

### 📍 Localização (Secrets)

`tests/security/secrets_detection/test_secrets_hardcoded.py`

### 🧬 Causa Raiz (Secrets)

Os testes **detectaram secrets reais** hardcoded no código:

- **test_aws_access_keys**: Encontrou padrão `AKIA[0-9A-Z]{16}` no código
- **test_private_keys**: Encontrou padrão `-----BEGIN.*PRIVATE KEY-----`

### ⚡ Efeito (Secrets)

- **CRÍTICO**: Credenciais AWS podem estar expostas
- **CRÍTICO**: Chaves privadas podem estar no repositório
- Violação de CWE-798 (Hard-coded Credentials)
- Violação de OWASP A05:2021 (Security Misconfiguration)

### 🛠️ Remediação Proposta (Secrets)

| Ação | Esforço | Prioridade |
|------|---------|------------|
| Executar scan completo para localizar secrets | 1h | 🔴 Crítica |
| Remover credentials hardcoded | 2h | 🔴 Crítica |
| Implementar HashiCorp Vault para secrets | 8h | 🔴 Alta |
| Adicionar git-secrets hook | 1h | 🔴 Alta |

**Comando para localizar**:

```bash
grep -rn "AKIA" --include="*.py" --include="*.go" --include="*.yaml" src/
grep -rn "BEGIN.*PRIVATE KEY" --include="*" src/
```

---

## 📈 4. Stress Tests (2 falhas)

### 📍 Localização (Stress)

- `tests/stress/api_gateway/test_api_stress.py`
- `tests/stress/mcp_server/test_mcp_stress.py`

### 🧬 Causa Raiz (Stress)

Os testes de carga falham porque:

1. **API Gateway**: Success rate < 95% durante sustained load
2. **Latência P95** > 2000ms
3. **RPS** < 10 requests/segundo

```python
assert result.success_rate > 95  # Falha
assert result.p95_latency < 2000  # Falha
assert result.rps > 10  # Falha
```

### ⚡ Efeito (Stress)

- API não suporta carga de produção
- Degradação de performance sob stress
- Potencial indisponibilidade em picos

### 🛠️ Remediação Proposta (Stress)

| Ação | Esforço | Prioridade |
|------|---------|------------|
| Otimizar query MongoDB (indexes) | 4h | 🟡 Média |
| Implementar cache Redis | 6h | 🟡 Média |
| Aumentar workers Uvicorn | 30min | 🟡 Média |
| Ajustar thresholds dos testes | 30min | 🟢 Baixa |

---

## 🗄️ 5. Data Layer Tests (4 falhas)

### 📍 Localização (Data Layer)

`tests/integration/test_data_layer.py`

### 🧬 Causa Raiz (Data Layer)

Os testes `TestSchemaValidation` dependem de:

1. Conexão MongoDB real (não mockada)
2. Schemas de validação implementados
3. Métodos `validate_document()` que podem não existir

### ⚡ Efeito (Data Layer)

- Documentos inválidos podem ser salvos no MongoDB
- Falta de validação de dados na entrada
- Inconsistência de dados

### 🛠️ Remediação Proposta (Data Layer)

| Ação | Esforço | Prioridade |
|------|---------|------------|
| Implementar schema validation com PyMongo | 4h | 🟡 Média |
| Adicionar fixtures com MongoDB real | 2h | 🟡 Média |
| Verificar imports de schemas | 1h | 🟢 Baixa |

---

## 🔧 6. Remediation Executor Tests (2 falhas)

### 📍 Localização (Remediation)

`tests/test_remediation_executor.py`

### 🧬 Causa Raiz (Remediation)

Os testes esperam:

1. `ApprovalManager` com persistência real
2. `RemediationExecutor.execute()` funcional
3. Workflow completo de approve → execute

### ⚡ Efeito (Remediation)

- Remediações automáticas não são testadas
- Fluxo de aprovação não validado
- Ações críticas podem falhar em produção

### 🛠️ Remediação Proposta (Remediation)

| Ação | Esforço | Prioridade |
|------|---------|------------|
| Mockar ApprovalManager corretamente | 2h | 🟡 Média |
| Implementar RemediationExecutor.execute() | 6h | 🟡 Média |
| Adicionar fixtures de aprovação | 2h | 🟢 Baixa |

---

## 📍 7. GCP/Thoth Integration (2 errors)

### 📍 Localização (GCP/Thoth)

`tests/integration/gcp/test_thoth_integration.py`

### 🧬 Causa Raiz (GCP/Thoth)

O erro é de **import circular ou módulo inexistente**:

```python
from guardian_agent.db_manager.mongo_manager import MongoManager
# ModuleNotFoundError: 'guardian_agent.db_manager' is not a package
```

O `db_manager` foi refatorado mas o import path antigo ainda é usado.

### ⚡ Efeito (GCP/Thoth)

- Testes GCP não executam
- Integração Thoth não validada
- Possíveis regressões em scan GCP

### 🛠️ Remediação Proposta (GCP/Thoth)

| Ação | Esforço | Prioridade |
|------|---------|------------|
| Atualizar imports em `mongo_manager.py` | 30min | 🟡 Média |
| Remover shim obsoleto | 30min | 🟡 Média |
| Verificar estrutura `db/` vs `db_manager/` | 1h | 🟡 Média |

---

## 📊 Matriz de Impacto vs Esforço

```text
IMPACTO
  ^
  |                   ┌─────────────────────────┐
  |    ALTA           │ Privilege Escalation    │
  |                   │ Secrets Detection       │
  |                   └─────────────────────────┘
  |
  |                   ┌─────────────────────────┐
  |    MÉDIA          │ CLI Resilience          │
  |                   │ Stress Tests            │
  |                   │ GCP/Thoth               │
  |                   └─────────────────────────┘
  |
  |                   ┌─────────────────────────┐
  |    BAIXA          │ Data Layer              │
  |                   │ Remediation             │
  |                   └─────────────────────────┘
  |
  +─────────────────────────────────────────────> ESFORÇO
       BAIXO           MÉDIO           ALTO
```

---

## 🎯 Plano de Remediação Priorizado

### Fase 1: Crítico (48h)

1. **Localizar e remover secrets hardcoded**
2. **Implementar módulo authorization.py básico**

### Fase 2: Alto (1 semana)

1. Implementar jwt_handler.py
2. Corrigir imports GCP/Thoth
3. Ajustar CLI Resilience para usar binário existente

### Fase 3: Médio (2 semanas)

1. Implementar ResourceRepository com RBAC
2. Otimizar performance para stress tests
3. Implementar schema validation MongoDB

### Fase 4: Baixo (contínuo)

1. Melhorar coverage de remediation executor
2. Ajustar thresholds de stress tests

---

## 📈 Métricas de Sucesso

| Métrica | Atual | Meta Fase 1 | Meta Final |
|---------|-------|-------------|------------|
| Taxa de Sucesso | 86.3% | 92% | 98% |
| Falhas Críticas | 15 | 0 | 0 |
| Secrets Detectados | 2 | 0 | 0 |
| Cobertura RBAC | 0% | 50% | 100% |

---

## 📚 Referências

- [CWE-798: Use of Hard-coded Credentials](https://cwe.mitre.org/data/definitions/798.html)
- [OWASP ASVS V4.2.2](https://owasp.org/www-project-application-security-verification-standard/)
- [OWASP Top 10 A05:2021](https://owasp.org/Top10/A05_2021-Security_Misconfiguration/)

---

**G.'.A.'.D.'.U.**  
*Rule 24: Complete Documentation*
