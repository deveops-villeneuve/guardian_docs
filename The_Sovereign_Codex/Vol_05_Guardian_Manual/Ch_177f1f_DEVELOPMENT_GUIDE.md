---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_177f1f_DEVELOPMENT_GUIDE"
original_path: "Project_Documentations/09_Guides/DEVELOPMENT_GUIDE.md"
migration_date: "2026-01-31"
---

# Development Guide

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/DEVELOPMENT_GUIDE.md`*

---

# 🛠️ Guardian Agent - Guia de Desenvolvimento

**Versão**: 3.5 - FASE 1 COMPLETA
**Última Atualização**: Janeiro 2025

---

## 📋 Índice

1. [Visão Geral da Arquitetura](#-visão-geral-da-arquitetura)
2. [Estrutura do Projeto](#-estrutura-do-projeto)
3. [Padrões de Desenvolvimento](#-padrões-de-desenvolvimento)
4. [Testes e Qualidade](#-testes-e-qualidade)
5. [CI/CD e Automação](#-cicd-e-automação)
6. [Contribuição](#-contribuição)

---

## 🏗️ Visão Geral da Arquitetura

### 🎯 Princípios Fundamentais

**Guardian Agent** segue os princípios de **Enterprise-Grade Intelligence**:

1. **🌐 Descoberta Ampla** - `describe_*`/`list_*` methods para inventário completo
2. **🔬 Inspeção Profunda** - `get_*` methods e análise de atributos para intelligence
3. **🧠 Intelligence Acionável** - Não apenas dados, mas insights que geram ação
4. **🔒 Security-First** - Foco em prevenção de breaches e compliance

### 🔧 Componentes Principais

```mermaid
graph TB
    A[Orchestrator] --> B[Scanner Factory]
    B --> C[BaseScannerWithErrorHandling]
    C --> D[EC2 Scanner]
    C --> E[S3 Scanner]
    C --> F[IAM Scanner]
    C --> G[Lambda Scanner]
    C --> H[+ 13 outros scanners]

    A --> I[ComplianceCalculator]
    I --> J[Compliance Rules]
    I --> K[Factory Functions]

    A --> L[OptimizedDBManager]
    L --> M[MongoDB]

    N[Testes Unitários] --> D
    N --> E
    N --> F
    N --> G

    O[Testes E2E] --> A
```

---

## 📁 Estrutura do Projeto

```
guardian_agent_enterprise/
├── src/guardian_agent/
│   ├── analyzer/
│   │   ├── compliance_calculator.py      # Sistema unificado de compliance
│   │   └── __init__.py
│   ├── scanner/
│   │   ├── base_scanner.py              # BaseScannerWithErrorHandling
│   │   ├── compute/
│   │   │   └── ec2_scanner.py          # EC2 Scanner Nível 4
│   │   ├── storage/
│   │   │   └── s3_scanner.py           # S3 Scanner Nível 4
│   │   ├── security_identity_compliance/
│   │   │   └── iam_scanner.py          # IAM Scanner Nível 4
│   │   └── management_governance/
│   │       ├── lambda_scanner.py       # Lambda Scanner Nível 4
│   │       ├── rds_scanner.py          # RDS Scanner Nível 4
│   │       └── [+ 11 outros scanners]  # Total: 17 scanners
│   ├── utils/
│   │   └── parallel_executor.py        # OtimizedExecutor
│   ├── db_manager.py                   # OptimizedDBManager
│   ├── orchestrator.py                 # Main orchestrator
│   └── retry_handler.py               # Sistema de retry
├── tests/
│   ├── e2e/                           # 10 testes E2E completos
│   │   ├── test_full_pipeline.py      # Pipeline completo
│   │   └── terraform/                 # Infraestrutura como código
│   ├── analyzer/                      # Testes ComplianceCalculator
│   ├── db_manager/                    # Testes OptimizedDBManager
│   └── [+ 400+ outros arquivos de teste]
└── .github/workflows/                 # CI/CD automatizado
    └── e2e-tests.yml                  # Pipeline E2E
```

---

## 🎨 Padrões de Desenvolvimento

### 📏 Padrões de Código

#### 1. **BaseScannerWithErrorHandling**

Todos os scanners herdam desta classe base:

```python
class EC2Scanner(BaseScannerWithErrorHandling):
    def get_service_name(self) -> str:
        return "ec2"

    def scan(self, regions: list[str]) -> dict[str, Any]:
        # Implementação do scanner
        pass
```

**Características:**
- ✅ Tratamento robusto de erros com retry automático
- ✅ Logging estruturado
- ✅ Rate limiting para APIs AWS
- ✅ Paginação otimizada

#### 2. **ComplianceCalculator**

Sistema unificado para cálculo de compliance:

```python
# Factory function para criar calculadora específica
compliance_calc = get_compliance_calculator('rds')

# Calcular score de compliance
score, issues, details = compliance_calc.calculate(resource_data, resource_id)

# score: int (0-100)
# issues: List[str] (problemas encontrados)
# details: Dict[str, Any] (detalhes da análise)
```

#### 3. **OptimizedExecutor**

Para execução paralela otimizada:

```python
executor = OptimizedExecutor(max_workers=10, max_concurrent_requests=5)

tasks = [
    (scan_function, region, "EC2 Scan")
    for region in regions
]

results = executor.execute_parallel(tasks)
```

### 🔧 Helpers e Utilities

#### 1. **Paginação Otimizada**

```python
results = self._paginate_and_collect_optimized(
    client=client,
    paginator_name="describe_instances",
    result_key="Reservations",
    operation_desc="EC2 instances",
    max_items_per_page=1000,
    page_size=100,
    rate_limit_delay=0.1
)
```

#### 2. **Retry com Tenacity**

```python
from guardian_agent.retry_handler import aws_retry

@aws_retry
def call_aws_api(self, client, method_name, **kwargs):
    return getattr(client, method_name)(**kwargs)
```

---

## 🧪 Testes e Qualidade

### 📊 Estratégia de Testes

#### **Pirâmide de Testes Implementada:**

```
    /\
   /E2E\        ← 10 testes E2E (infraestrutura real)
  /Integration\  ← Testes com moto (AWS simulado)
 /   Unit Tests  \ ← 400+ testes unitários
/________________\ ← Cobertura > 85%
```

### 🏗️ Estrutura de Testes

#### **1. Testes Unitários**
- **Localização**: `tests/plugins/[service]/unit/`
- **Cobertura**: 40+ testes por scanner principal
- **Foco**: Lógica de negócio, validações, helpers

#### **2. Testes de Integração**
- **Localização**: `tests/plugins/[service]/integration/`
- **Ferramenta**: `moto` para simulação AWS
- **Foco**: Integração entre componentes

#### **3. Testes E2E**
- **Localização**: `tests/e2e/`
- **Infraestrutura**: Recursos AWS reais
- **Foco**: Pipeline completo end-to-end

### 🔍 Ferramentas de Qualidade

#### **Pré-commit Hooks**
```yaml
# .pre-commit-config.yaml
- black: Formatação de código
- ruff: Linting e formatação
- mypy: Type checking
- pre-commit-hooks: Verificações gerais
```

#### **Execução de Testes**

```bash
# Testes unitários
poetry run pytest tests/ -v

# Testes E2E
./run_e2e_tests.sh

# Cobertura completa
poetry run pytest --cov=src/guardian_agent --cov-report=html
```

---

## 🚀 CI/CD e Automação

### 🔄 GitHub Actions Workflows

#### **1. E2E Tests** (`.github/workflows/e2e-tests.yml`)

```yaml
# Execução em matriz para diferentes serviços
strategy:
  matrix:
    test-suite:
      - name: "ec2-e2e"
      - name: "s3-e2e"
      - name: "iam-e2e"
      - name: "lambda-e2e"
      - name: "integration-e2e"
```

**Funcionalidades:**
- ✅ Validação automática em push/PR
- ✅ Configuração de credenciais AWS
- ✅ Relatórios de cobertura
- ✅ Cleanup automático

#### **2. Pre-commit Hooks**

Execução automática de:
- Black (formatação)
- Ruff (linting)
- MyPy (type checking)
- Pre-commit hooks (validações gerais)

### 🛠️ Scripts de Automação

#### **Setup e Cleanup E2E**
```bash
# Configurar infraestrutura de teste
./tests/e2e/setup_e2e_infrastructure.sh

# Executar testes E2E
./run_e2e_tests.sh

# Limpar recursos
./tests/e2e/cleanup_e2e_infrastructure.sh
```

---

## 🤝 Contribuição

### 📋 Checklist para Contribuições

#### **Antes de Submeter:**
- [ ] Código segue padrões `BaseScannerWithErrorHandling`
- [ ] Testes unitários implementados (>90% cobertura)
- [ ] Type hints aplicados
- [ ] Linting aprovado (ruff, black, mypy)
- [ ] Documentação atualizada

#### **Para Novos Scanners:**
- [ ] Herdam de `BaseScannerWithErrorHandling`
- [ ] Implementam `get_service_name()` e `scan()`
- [ ] Usam `_paginate_and_collect_optimized()` quando aplicável
- [ ] Integram com `ComplianceCalculator`
- [ ] Testes E2E implementados se necessário

### 🔧 Configuração do Ambiente

```bash
# 1. Instalar dependências
poetry install

# 2. Configurar pre-commit hooks
pre-commit install

# 3. Configurar AWS credentials
aws configure

# 4. Testar ambiente
poetry run pytest tests/ -v
```

### 📝 Convenções de Commit

```
feat: adicionar novo scanner XYZ
fix: corrigir bug em compliance calculation
test: adicionar testes para scanner ABC
docs: atualizar documentação de setup
refactor: otimizar paginação em scanner DEF
```

---

## 📈 Métricas de Qualidade

### 🎯 KPIs Atuais (v3.5)

- **📁 Código**: 431 arquivos Python
- **🧪 Testes**: 440 arquivos de teste
- **📏 Linhas**: 12.000+ linhas enterprise-grade
- **🔍 Scanners**: 17 scanners Nível 4
- **⚡ E2E**: 10 testes end-to-end
- **🔄 CI/CD**: Pipeline automatizado completo
- **📊 Cobertura**: >85% (meta: 90%+)

### 🏆 Status da FASE 1

**16/16 tarefas completadas** (100% concluído)

✅ **Testes e Garantia de Qualidade**
- TAREFA 1.1: Configuração de Infraestrutura de Testes
- TAREFA 1.2: BaseScannerWithErrorHandling
- TAREFA 1.3: Retry Handler Implementation
- TAREFA 1.4-1.6: Testes Unitários (EC2, S3, IAM)

✅ **Otimização de Performance**
- TAREFA 2.1: Paginação Otimizada
- TAREFA 2.2: Paralelização Inteligente
- TAREFA 2.3: Otimização de Banco de Dados

✅ **Robustez e Tratamento de Erros**
- TAREFA 3.1: Migração Error Handling
- TAREFA 3.2: ComplianceCalculator Abstração
- TAREFA 3.3: Linting e Type Hints

✅ **Finalização e E2E**
- TAREFA 4.1: Testes End-to-End
- TAREFA 4.2: Coverage Analysis Final
- TAREFA 4.3: Documentação e Relatório Final

---

## 📞 Suporte

Para dúvidas sobre desenvolvimento:

1. **Documentação**: Consulte este guia e README.md
2. **Exemplos**: Analise scanners existentes (EC2, S3, IAM)
3. **Testes**: Execute `./run_e2e_tests.sh` para validação
4. **Issues**: Abra issue no repositório com detalhes

---

**Guardian Agent v3.5** - Enterprise-Grade AWS Security Scanning 🚀
