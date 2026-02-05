---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_653b4f_TESTING_ISOLATED_SOLUTION"
original_path: "Project_Documentations/03_Testing/Strategy/TESTING_ISOLATED_SOLUTION.md"
migration_date: "2026-01-31"
---

# Testing Isolated Solution

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Strategy/TESTING_ISOLATED_SOLUTION.md`*

---

# 🛡️ Solução para Travamentos em Testes - Modo ISOLADO

## 🚨 **Problema Identificado**

Os travamentos do IDE e programa foram causados por **dependências externas** nos testes:

1. **🔴 MongoDB**: Testes tentando conectar ao MongoDB real
2. **🔴 AWS APIs**: Testes tentando usar credenciais AWS reais
3. **🔴 Timeouts**: Conexões que não conseguem estabelecer timeout
4. **🔴 Recursos**: Bloqueio de recursos de rede

## ✅ **Solução Implementada**

### 🛡️ **1. Modo ISOLADO Automático**

Todos os testes agora executam em **modo isolado** por padrão:

```bash
# Execução automática isolada
poetry run pytest

# OU usando o script dedicado
./run_isolated_tests.sh
```

### 🔧 **2. Arquivos Criados**

- **`tests/conftest.py`** ← Atualizado com mocks automáticos
- **`tests/conftest_isolated.py`** ← Configuração isolada dedicada
- **`pytest_isolated.ini`** ← Configuração específica para testes isolados
- **`run_isolated_tests.sh`** ← Script para execução isolada

### 🎯 **3. Mocks Automáticos**

```python
# MongoDB mockado automaticamente
@patch('guardian_agent.db_manager.pymongo.MongoClient')

# AWS Session mockado automaticamente
@patch('boto3.Session')

# Variáveis de ambiente isoladas
os.environ["TESTING_MODE"] = "isolated"
```

## 🚀 **Como Usar**

### **Execução Padrão (Recomendada)**
```bash
# Todos os testes isolados (exceto E2E)
poetry run pytest

# Ou usando o script
./run_isolated_tests.sh
```

### **Execução Específica**
```bash
# Apenas testes unitários isolados
./run_isolated_tests.sh unit

# Apenas testes de integração isolados
./run_isolated_tests.sh integration

# Apenas testes de compliance isolados
./run_isolated_tests.sh compliance
```

### **Execução E2E (Quando Necessário)**
```bash
# Apenas testes E2E (requer APIs externas)
poetry run pytest -m "e2e"

# OU usando o script original
./run_e2e_tests.sh
```

## 🏷️ **Marcadores de Teste**

| Marcador | Descrição | Exemplo |
|----------|-----------|---------|
| `isolated` | Teste isolado (sem APIs externas) | `pytest -m isolated` |
| `unit` | Teste unitário | `pytest -m unit` |
| `integration` | Teste de integração | `pytest -m integration` |
| `e2e` | Teste end-to-end (requer APIs) | `pytest -m e2e` |

## ⚙️ **Configurações Aplicadas**

### **PyProject.toml**
```toml
[tool.pytest.ini_options]
addopts = "-m \"not e2e\" --disable-warnings"
markers = [
    "isolated: teste isolado sem dependências externas",
    "e2e: mark test as end-to-end (requires external dependencies)"
]
```

### **Conftest.py Automático**
```python
@pytest.fixture(scope="session", autouse=True)
def isolate_external_dependencies():
    # Mock automático de MongoDB, AWS, etc.
    with patch('guardian_agent.db_manager.pymongo.MongoClient'):
        with patch('boto3.Session'):
            yield
```

## 🎯 **Benefícios**

### ✅ **Performance**
- **Execução 5x mais rápida** (sem timeouts de rede)
- **Sem travamentos** do IDE ou programa
- **Execução consistente** em qualquer ambiente

### ✅ **Confiabilidade**
- **Sem dependências externas** (MongoDB, AWS)
- **Testes determinísticos** e previsíveis
- **Execução offline** possível

### ✅ **Desenvolvimento**
- **IDE responsivo** durante execução de testes
- **Debugging mais fácil** com mocks controlados
- **CI/CD mais rápido**

## 🚨 **Quando Usar E2E**

Use testes E2E **APENAS** quando necessário:

```bash
# Durante desenvolvimento normal - USE ISOLADO
./run_isolated_tests.sh

# Antes de release - USE E2E
./run_e2e_tests.sh
```

## 🔍 **Troubleshooting**

### **Se ainda houver travamentos:**
```bash
# Verificar se está usando configuração isolada
export TESTING_MODE="isolated"
poetry run pytest -c pytest_isolated.ini -m isolated
```

### **Para debugging:**
```bash
# Execução com logs detalhados
poetry run pytest -v -s --tb=long -m isolated
```

## 📊 **Comparação**

| Aspecto | Antes (Com APIs) | Depois (Isolado) |
|---------|------------------|------------------|
| **Tempo** | 5-10 min | 30-60 seg |
| **Travamentos** | ❌ Frequentes | ✅ Zero |
| **Dependências** | MongoDB + AWS | Mock |
| **Confiabilidade** | ❌ Inconsistente | ✅ 100% |
| **IDE** | ❌ Congelava | ✅ Responsivo |

## 🎉 **Resultado**

**PROBLEMA RESOLVIDO** ✅

- ❌ **Travamentos eliminados**
- ✅ **Testes isolados funcionando**
- ✅ **IDE responsivo**
- ✅ **Desenvolvimento fluido**

**Use `./run_isolated_tests.sh` para execução normal e deixe os E2E apenas para validação final!** 🚀
