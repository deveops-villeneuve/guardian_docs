---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_d6f30d_TESTING_MOCK_STRATEGY"
original_path: "Project_Documentations/05_Design/TESTING_MOCK_STRATEGY.md"
migration_date: "2026-01-31"
---

# Testing Mock Strategy

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/05_Design/TESTING_MOCK_STRATEGY.md`*

---

# Testing Strategy - Mock Usage Guide

## 🎯 Mock Usage by Test Type

### ✅ Resposta Direta: **NÃO, nem todos os testes usam mocks!**

Aqui está a estratégia completa:

---

## 📊 Matriz de Uso de Mocks

| Tipo de Teste | Usa Mocks? | Qual Mock? | Endpoint | Justificativa |
|---------------|-----------|------------|----------|---------------|
| **Mock Integration** | ✅ **SIM** | **Moto (In-Memory)** | `localhost` | Fast, isolated, ideal for CI |
| **Infra Integration** | ✅ **SIM** | **LocalStack** | `192.168.1.5:4566` | Higher fidelity for AWS services |
| **E2E / Real** | ❌ **NÃO** | **AWS Real** | AWS APIs | Valida comportamento real |
| **Stress** | ⚠️ **Opcional** | **Ambos** | Configurável | Depende do objetivo |

---

---

## 🚀 Novidade: Dual Mock Mode Strategy

Agora suportamos dois níveis de mock para integração:

### A. **100% Mock Mode (Moto-only)** ✅
- **Script**: `./run-all-integration-tests.sh mock`
- **Uso**: Desenvolvimento local e CI/CD.
- **Mocks**:
  - AWS: `moto` (in-memory)
  - MongoDB: `mongomock`
  - Redis: `fakeredis`
- **Vantagem**: Não requer NENHUMA infraestrutura rodando.

### B. **Infrastructure Mock (LocalStack)** ⚠️
- **Script**: `./run-all-integration-tests.sh real` (se configurado para LocalStack)
- **Uso**: Testes de maior fidelidade antes do deploy.
- **Mocks**: LocalStack rodando em container.

---

## 🛠️ Funcionalidades Inteligentes

### 1. Smart Skipping
O sistema detecta se a infraestrutura (API Gateway) está acessível. Se não estiver, os testes de integração são **skipados** automaticamente em vez de falharem com erro de conexão.

### 2. Moto-Resilience
Testes como `test_ec2_granular.py` foram refatorados para ignorar recursos padrão criados pelo Moto, buscando recursos especificamente por ID ou atributos únicos.

---

---

## 2️⃣ E2E Tests → **USA AWS REAL** ❌

### Por quê?
- ✅ Valida comportamento em infraestrutura real
- ✅ Garante que scanners funcionam com AWS de verdade
- ✅ Testa edge cases que mocks não capturam
- ⚠️ Gera custos AWS (mínimos, ~$1-2)

### Configuração
```bash
# NÃO usar endpoint mock
unset AWS_ENDPOINT_URL

# Credenciais AWS reais
export AWS_ACCESS_KEY_ID=your_key
export AWS_SECRET_ACCESS_KEY=your_secret
export AWS_DEFAULT_REGION=us-east-1

# Executar
pytest tests/e2e/ -m e2e
```

### Infraestrutura Criada (via Terraform)
```bash
cd tests/e2e/terraform
terraform apply -auto-approve

# Cria:
# - EC2 instances (t2.micro)
# - S3 buckets (test data)
# - IAM roles/policies
# - Lambda functions
# - RDS instances (db.t3.micro)

# Cleanup após testes
terraform destroy -auto-approve
```

### Exemplo de Teste
```python
@pytest.mark.e2e
@pytest.mark.requires_aws
def test_ec2_scanner_real_infrastructure():
    """Test EC2 scanner against REAL AWS"""
    # Usa AWS real (sem endpoint_url)
    ec2_client = boto3.client('ec2')

    # Cria instance real
    response = ec2_client.run_instances(...)

    # Scan via Guardian
    scan_result = requests.post(f"{GUARDIAN_API_URL}/v1/scans", ...)

    # Valida detecção
    assert 'findings' in scan_result.json()

    # Cleanup
    ec2_client.terminate_instances(...)
```

---

## 3️⃣ Stress Tests → **CONFIGURÁVEL** ⚠️

### Opção A: Stress contra LocalStack (Mock)

**Use quando:** Quer testar performance da API, não da AWS

```bash
export STRESS_USE_MOCKS=true
export AWS_ENDPOINT_URL=http://192.168.1.5:4566

pytest tests/stress/ -m stress
```

### Opção B: Stress contra AWS Real

**Use quando:** Quer testar performance end-to-end real

```bash
export STRESS_USE_MOCKS=false
unset AWS_ENDPOINT_URL

python tests/stress/api_stress_test.py --duration 60 --concurrent 10
```

### Recomendação
✅ **Use LocalStack** para stress tests - evita custos AWS desnecessários

---

## 4️⃣ Security Tests → **USA PYTHON MOCKS** ✅

### Por quê?
- ✅ Testa vulnerabilidades sem expor dados reais
- ✅ Não precisa de infraestrutura
- ✅ Rápido e isolado

### Configuração
```bash
# Mocks são criados dentro dos próprios testes
pytest tests/security/ -m security
```

### Exemplo de Teste
```python
@pytest.mark.security
def test_no_secrets_in_responses(mocker):
    """Test que secrets não vazam em responses"""
    # Mock do scanner
    mock_scanner = mocker.Mock()
    mock_scanner.scan.return_value = {...}

    # Valida que não há secrets
    response = api.get_scan_results(...)
    assert 'AWS_SECRET_KEY' not in str(response)
```

---

## 🚀 Quick Start - Usando os Arquivos Criados

### 1. Configuração Automática via pytest.ini

```bash
# pytest.ini já configura tudo automaticamente
pytest tests/integration/  # Usa LocalStack (automático)
pytest tests/e2e/          # Pede AWS credentials
pytest tests/stress/       # Configurável via .env
pytest tests/security/     # Usa mocks Python
```

### 2. Configuração Manual via .env.test.remote

```bash
# Carregar configuração
source .env.test.remote

# Executar testes específicos
pytest tests/integration/ -v
```

### 3. Script Automatizado

```bash
# Executar TUDO na ordem correta
./run-tests-remote.sh --all

# Ou executar individualmente
./run-tests-remote.sh --integration  # Usa LocalStack
./run-tests-remote.sh --e2e          # Usa AWS Real
./run-tests-remote.sh --stress       # Configurável
./run-tests-remote.sh --security     # Usa Python mocks
```

---

## 📋 Resumo Visual

```
┌─────────────────────────────────────────────────────────────┐
│                 Guardian Test Strategy                      │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. INTEGRATION TESTS                                       │
│     ┌─────────────────────────────────────┐                │
│     │ ✅ LocalStack (192.168.1.5:4566)   │                │
│     │ ✅ Fast (~2 min)                    │                │
│     │ ✅ No AWS costs                     │                │
│     └─────────────────────────────────────┘                │
│                                                             │
│  2. E2E TESTS                                               │
│     ┌─────────────────────────────────────┐                │
│     │ ❌ AWS REAL (requires credentials)  │                │
│     │ ⚠️  Slow (~10-15 min)               │                │
│     │ ⚠️  Costs ~$1-2                     │                │
│     └─────────────────────────────────────┘                │
│                                                             │
│  3. STRESS TESTS                                            │
│     ┌─────────────────────────────────────┐                │
│     │ ⚠️  LocalStack OR AWS Real          │                │
│     │ ⚙️  Configurable via .env           │                │
│     │ 📊 Tests performance                │                │
│     └─────────────────────────────────────┘                │
│                                                             │
│  4. SECURITY TESTS                                          │
│     ┌─────────────────────────────────────┐                │
│     │ ✅ Python Mocks (no external deps)  │                │
│     │ ✅ Fast (~1 min)                    │                │
│     │ ✅ Isolated                         │                │
│     └─────────────────────────────────────┘                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 💡 Recomendações

### Para CI/CD (GitHub Actions)
```bash
# Apenas Integration + Security (fast, sem custos)
pytest tests/integration/ tests/security/ -v
```

### Para Pre-Release
```bash
# Integration + E2E (validação completa)
pytest tests/integration/ tests/e2e/ -v
```

### Para Release
```bash
# Tudo (auditoria completa)
./run-tests-remote.sh --all
```

### Para Development
```bash
# Apenas Integration (mais rápido)
pytest tests/integration/ -v
```

## 5️⃣ Celery Task Isolation Strategy ✅

### O Problema
Em testes de integração API <-> Worker, o worker tenta atualizar o estado da task (`update_state`) e armazenar o resultado no backend do Celery. Por padrão, isso tenta conectar a um Redis real, causando `ConnectionError` em ambientes de teste isolados.

### A Solução (v3.6.1)
Para garantir 100% de estabilidade sem dependência de Redis:
1. **Patch `update_state`**: Mockamos o método `update_state` da task para evitar chamadas de rede.
2. **Patch `celery_app.backend`**: Mockamos o backend de resultados para que o `apply()` não tente persistir dados.
3. **Eager Execution**: Usamos `.apply()` (Task Eager mode) para execução síncrona dentro do mesmo processo do teste.

### Exemplo de Implementação
```python
with patch.object(execute_scan_job_task, "update_state"), \
     patch.object(celery_app.backend, "store_result"):

    result = execute_scan_job_task.apply(args=[...])
    assert result.successful()
```

---

**Criado:** 2025-12-28
**Ambiente:** 192.168.1.5 (Remote Podman)
**LocalStack:** ✅ Operacional (9 AWS services)
**Status:** 🚀 100% Stability Achieved (v3.6.1)
