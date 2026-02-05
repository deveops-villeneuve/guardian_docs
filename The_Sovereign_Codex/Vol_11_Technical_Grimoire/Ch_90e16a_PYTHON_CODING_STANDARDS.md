---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_90e16a_PYTHON_CODING_STANDARDS"
original_path: "Project_Documentations/08_Technical/PYTHON_CODING_STANDARDS.md"
migration_date: "2026-01-31"
---

# Python Coding Standards

> *From 📖 Grimório Técnico | Source: `Project_Documentations/08_Technical/PYTHON_CODING_STANDARDS.md`*

---

# Guardian Agent Enterprise - Padrão de Código Python

## Objetivo

Este documento define os padrões de estilo, estrutura e arquitetura de código para o projeto Guardian Agent Enterprise. O objetivo é **evitar distorções do padrão durante codificação massiva através de AI Code Assistants**, garantindo consistência e manutenibilidade.

---

## 1. Padrões Fundamentais (PEP 8)

### 1.1 Indentação
- **4 espaços** (nunca tabs)
- Blocos de código sempre indentados
- Continuação de linha alinhada com delimitador de abertura

```python
# ✅ CORRETO
def long_function_name(
        var_one, var_two, var_three,
        var_four):
    print(var_one)

# ❌ INCORRETO
def long_function_name(var_one, var_two,
    var_three, var_four):
    print(var_one)
```

### 1.2 Limite de Linha
- **Máximo 100 caracteres** por linha (mais flexível que PEP 8 padrão de 79)
- Quebrar linhas longas usando parênteses

```python
# ✅ CORRETO
logging.error(
    f"Erro ao processar recurso {resource_id}: "
    f"detalhes do erro aqui"
)

# ❌ INCORRETO - linha muito longa
logging.error(f"Erro ao processar recurso {resource_id}: detalhes muito longos do erro que ultrapassam 100 caracteres")
```

### 1.3 Linhas em Branco
- **2 linhas em branco** entre definições de classes e funções de nível superior
- **1 linha em branco** entre métodos dentro de uma classe
- **1 linha em branco** para separar grupos lógicos de código

```python
# ✅ CORRETO
class MyClass:
    def method_one(self):
        pass

    def method_two(self):
        pass


class AnotherClass:
    pass
```

---

## 2. Nomenclatura (Naming Conventions)

### 2.1 Variáveis e Funções
- **snake_case** (minúsculas com underscore)
- Nomes descritivos e significativos

```python
# ✅ CORRETO
user_count = 10
def calculate_total_cost():
    pass

# ❌ INCORRETO
userCount = 10  # camelCase
def calc():  # nome não descritivo
    pass
```

### 2.2 Classes
- **PascalCase** (CamelCase com primeira letra maiúscula)
- Substantivos descritivos

```python
# ✅ CORRETO
class EC2Scanner:
    pass

class BaseSubScanner:
    pass

# ❌ INCORRETO
class ec2_scanner:  # snake_case
    pass
```

### 2.3 Constantes
- **ALL_CAPS** (maiúsculas com underscore)
- Definidas no topo do módulo ou classe

```python
# ✅ CORRETO
COMPLIANCE_BASE_SCORE = 100
COMPLIANCE_PENALTY_CRITICAL = 50
MAX_RETRIES = 3

# ❌ INCORRETO
compliance_base_score = 100  # minúsculas
```

### 2.4 Variáveis Privadas
- Prefixo com **underscore único** (`_`)
- Métodos auxiliares internos

```python
# ✅ CORRETO
class Scanner:
    def _internal_helper(self):
        pass

    def _paginate_results(self):
        pass

# ❌ INCORRETO
class Scanner:
    def internalHelper(self):  # público sem underscore
        pass
```

---

## 3. Arquitetura de Scanners (Composite Pattern)

### 3.1 Estrutura de Diretórios

```
src/guardian_agent/scanner/
├── {category}/
│   └── {service}/
│       ├── __init__.py
│       ├── main.py                    # Composite Scanner
│       ├── base_sub_scanner.py        # Base class
│       ├── {component1}.py            # Sub-scanner 1
│       ├── {component2}.py            # Sub-scanner 2
│       └── legacy_{service}_scanner.py # (temporário)
```

**Exemplo Real:**
```
src/guardian_agent/scanner/
├── compute/
│   └── ec2/
│       ├── __init__.py
│       ├── main.py                    # EC2Scanner (composite)
│       ├── base_sub_scanner.py        # BaseEC2SubScanner
│       ├── instances.py               # EC2InstanceScanner
│       ├── volumes.py                 # EC2VolumeScanner
│       └── ...
```

### 3.2 Padrão de Composite Scanner

**Arquivo `main.py`:**
```python
from ...composite_scanner import CompositeScanner
from .component1 import Component1Scanner
from .component2 import Component2Scanner


class ServiceScanner(CompositeScanner):
    """
    Composite scanner for AWS {Service}.
    Delegates to specialized sub-scanners.
    """

    def get_service_name(self) -> str:
        return "service_name"

    def _register_sub_scanners(self):
        """Register all {Service} sub-scanners."""
        self.register_scanner(Component1Scanner)
        self.register_scanner(Component2Scanner)
        # Statistics scanner MUST be last if present
```

### 3.3 Padrão de Base Sub-Scanner

**Arquivo `base_sub_scanner.py`:**
```python
from typing import Any, Dict, List
import logging

from ...base_scanner import BaseScannerWithErrorHandling

logger = logging.getLogger(__name__)

# Constantes de compliance
COMPLIANCE_BASE_SCORE = 100
COMPLIANCE_PENALTY_CRITICAL = 50
COMPLIANCE_PENALTY_HIGH = 30


class BaseServiceSubScanner(BaseScannerWithErrorHandling):
    """
    Base class for {Service} sub-scanners.

    AWS {Service} is a regional/global service.
    """

    def get_service_name(self) -> str:
        return "service_name"

    # ========== HELPER METHODS ==========

    def _paginate_and_collect(
        self,
        client,
        method_name: str,
        result_key: str,
        operation_desc: str,
        **params
    ) -> list:
        """
        Helper para paginação e coleta de resultados.

        Args:
            client: Cliente boto3
            method_name: Nome do método
            result_key: Chave dos resultados
            operation_desc: Descrição para logging
            **params: Parâmetros adicionais

        Returns:
            Lista com todos os itens coletados
        """
        try:
            logging.info(f"  -> Coletando {operation_desc}...")
            # Implementação
            return []
        except Exception as e:
            logging.error(f"Erro ao coletar {operation_desc}: {e}")
            return []
```

### 3.4 Padrão de Sub-Scanner Individual

**Arquivo `{component}.py`:**
```python
from typing import Any, Dict, List
import logging
from .base_sub_scanner import (
    BaseServiceSubScanner,
    COMPLIANCE_BASE_SCORE,
    COMPLIANCE_PENALTY_CRITICAL
)

logger = logging.getLogger(__name__)


class ServiceComponentScanner(BaseServiceSubScanner):
    """
    Sub-scanner for {Service} {Component}.

    Scans for:
    - Resource type 1
    - Resource type 2
    - Intelligence analysis
    """

    def scan(self, regions: List[str]) -> Dict[str, Any]:
        logging.info("Scanning {Service} {Component}")

        data = {
            "resources": [],
            "statistics": {
                "total_resources": 0,
                "compliance_score_avg": 0
            }
        }

        for region in regions:
            logging.info(f"  === Scanning {Component} (region: {region}) ===")
            client = self.session.client("service", region_name=region)

            try:
                # Implementação do scan
                pass

            except Exception as e:
                logging.error(f"Error scanning {Component} in {region}: {e}")

            logging.info(f"  === Region {region} completed ===")

        return data
```

---

## 4. Padrões de Logging

### 4.1 Níveis de Log
- `logging.info()` - Informações normais de progresso
- `logging.warning()` - Avisos (⚠️)
- `logging.error()` - Erros críticos (🔴)
- `logging.debug()` - Detalhes técnicos

### 4.2 Formato de Mensagens

```python
# ✅ CORRETO - Mensagens estruturadas
logging.info(f"  === Scanning EC2 Instances (region: {region}) ===")
logging.info(f"  -> {len(instances)} instances found.")
logging.warning(f"     - ⚠️ Instance {instance_id} without tags")
logging.error(f"     - 🔴 CRITICAL: Unencrypted volume {volume_id}")

# ❌ INCORRETO - Mensagens genéricas
logging.info("Processing")
logging.error("Error")
```

### 4.3 Intelligence Logging

```python
# Padrão para detecção de problemas de segurança
if is_critical_issue:
    logging.error(
        f"     - 🔴 CRITICAL ISSUE DETECTED! "
        f"Resource: {resource_id} "
        f"(immediate action required)"
    )
elif is_high_issue:
    logging.warning(
        f"     - ⚠️ HIGH PRIORITY ISSUE! "
        f"Resource: {resource_id} "
        f"(action recommended)"
    )
else:
    logging.info(
        f"     - ✅ Resource {resource_id} compliant"
    )
```

---

## 5. Padrões de Intelligence e Compliance

### 5.1 Constantes de Compliance

```python
# Sempre definir no base_sub_scanner.py
COMPLIANCE_BASE_SCORE = 100
COMPLIANCE_PENALTY_CRITICAL_SEVERITY = 50
COMPLIANCE_PENALTY_HIGH_SEVERITY = 30
COMPLIANCE_PENALTY_FAILED_COMPLIANCE = 40
COMPLIANCE_PENALTY_MEDIUM_ISSUE = 20
COMPLIANCE_PENALTY_LOW_ISSUE = 10
```

### 5.2 Análise de Compliance

```python
# Padrão para análise de recursos
def analyze_resource(self, resource):
    # Compliance score individual
    compliance_score = COMPLIANCE_BASE_SCORE
    security_issues = []

    # 1. Análise Crítica
    if has_critical_issue:
        logging.error("     - 🔴 CRITICAL ISSUE!")
        security_issues.append('CRITICAL_ISSUE_TYPE')
        compliance_score -= COMPLIANCE_PENALTY_CRITICAL_SEVERITY

    # 2. Análise Alta Prioridade
    if has_high_issue:
        logging.warning("     - ⚠️ HIGH PRIORITY ISSUE!")
        security_issues.append('HIGH_ISSUE_TYPE')
        compliance_score -= COMPLIANCE_PENALTY_HIGH_SEVERITY

    # Summary
    resource['SecurityIssues'] = security_issues
    resource['ComplianceScore'] = max(0, compliance_score)

    return resource
```

### 5.3 Estatísticas Agregadas

```python
# Sempre incluir em scanners de estatísticas
statistics = {
    "total_resources": 0,
    "critical_issues": 0,
    "high_issues": 0,
    "compliance_score_avg": 0
}

# Cálculo de média
if total_resources > 0:
    statistics["compliance_score_avg"] = int(
        total_compliance_score / total_resources
    )
```

---

## 6. Padrões de Importação

### 6.1 Ordem de Imports

```python
# 1. Biblioteca padrão
import json
import logging
import re
from typing import Any, Dict, List

# 2. Bibliotecas de terceiros
import boto3
from botocore.exceptions import ClientError

# 3. Imports locais
from ...base_scanner import BaseScannerWithErrorHandling
from ...composite_scanner import CompositeScanner
from .base_sub_scanner import BaseServiceSubScanner
```

### 6.2 Imports Relativos

```python
# ✅ CORRETO - Imports relativos para módulos locais
from ...base_scanner import BaseScannerWithErrorHandling
from .base_sub_scanner import BaseServiceSubScanner
from .component import ComponentScanner

# ❌ INCORRETO - Imports absolutos longos
from guardian_agent.scanner.compute.ec2.base_sub_scanner import BaseEC2SubScanner
```

---

## 7. Padrões de Documentação

### 7.1 Docstrings de Classes

```python
class ServiceScanner(CompositeScanner):
    """
    Composite scanner for AWS {Service}.
    Delegates to specialized sub-scanners.

    This scanner orchestrates multiple sub-scanners to provide
    comprehensive coverage of {Service} resources.
    """
```

### 7.2 Docstrings de Métodos

```python
def _paginate_and_collect(
    self,
    client,
    method_name: str,
    result_key: str,
    operation_desc: str,
    **params
) -> list:
    """
    Helper para paginação e coleta de resultados.

    Args:
        client: Cliente boto3
        method_name: Nome do método a ser chamado
        result_key: Chave dos resultados na resposta
        operation_desc: Descrição para logging
        **params: Parâmetros adicionais para o método

    Returns:
        Lista com todos os itens coletados

    Raises:
        Exception: Em caso de erro na API AWS
    """
```

### 7.3 Comentários Inline

```python
# ✅ CORRETO - Comentários explicativos
# 1. Análise de Severity (CRÍTICO!)
severity_label = finding.get('SeverityLabel', '')

# ❌ INCORRETO - Comentários óbvios
# Get severity label
severity_label = finding.get('SeverityLabel', '')
```

---

## 8. Padrões de Type Hints

### 8.1 Uso Obrigatório

```python
# ✅ CORRETO - Type hints sempre presentes
def scan(self, regions: List[str]) -> Dict[str, Any]:
    pass

def _helper_method(self, client, resource_id: str) -> dict:
    pass

# ❌ INCORRETO - Sem type hints
def scan(self, regions):
    pass
```

### 8.2 Imports de Typing

```python
from typing import Any, Dict, List, Optional, Tuple

# Uso
def process_resource(
    self,
    resource: Dict[str, Any],
    options: Optional[Dict[str, str]] = None
) -> Tuple[bool, str]:
    pass
```

---

## 9. Padrões de Tratamento de Erros

### 9.1 Try-Except Específico

```python
# ✅ CORRETO - Exceções específicas
try:
    response = client.describe_instances()
except ClientError as e:
    error_code = e.response['Error']['Code']
    if error_code == 'UnauthorizedOperation':
        logging.warning("Sem permissão para listar instâncias")
    else:
        logging.error(f"Erro ao listar instâncias: {e}")
except Exception as e:
    logging.error(f"Erro inesperado: {e}")

# ❌ INCORRETO - Exceção genérica
try:
    response = client.describe_instances()
except:
    pass
```

### 9.2 Logging de Erros

```python
# ✅ CORRETO - Contexto completo
try:
    # operação
    pass
except Exception as e:
    logging.error(
        f"Erro ao processar recurso {resource_id} "
        f"na região {region}: {e}"
    )

# ❌ INCORRETO - Sem contexto
except Exception as e:
    logging.error(str(e))
```

---

## 10. Padrões de Testes

### 10.1 Estrutura de Testes

```python
import pytest
from unittest.mock import MagicMock
from guardian_agent.scanner.service.component import ComponentScanner


@pytest.fixture
def mock_session():
    return MagicMock()


def test_component_scanner_basic(mock_session):
    """Test basic functionality of ComponentScanner."""
    scanner = ComponentScanner(mock_session)

    mock_client = MagicMock()
    mock_session.client.return_value = mock_client

    # Mock response
    mock_client.describe_resources.return_value = {
        'Resources': [{'Id': 'resource-1'}]
    }

    # Execute
    results = scanner.scan(['us-east-1'])

    # Assert
    assert 'resources' in results
    assert len(results['resources']) == 1


def test_component_scanner_error_handling(mock_session):
    """Test error handling in ComponentScanner."""
    scanner = ComponentScanner(mock_session)

    mock_client = MagicMock()
    mock_session.client.return_value = mock_client
    mock_client.describe_resources.side_effect = Exception("API Error")

    # Should not raise exception
    results = scanner.scan(['us-east-1'])

    # Should return empty results
    assert len(results['resources']) == 0
```

### 10.2 Nomenclatura de Testes

```python
# ✅ CORRETO - Nomes descritivos
def test_scanner_handles_multiple_regions():
    pass

def test_scanner_detects_critical_security_issue():
    pass

def test_scanner_calculates_compliance_score_correctly():
    pass

# ❌ INCORRETO - Nomes genéricos
def test_1():
    pass

def test_scanner():
    pass
```

---

## 11. Checklist para AI Code Assistants

Ao usar AI Code Assistants para gerar código neste projeto, **SEMPRE**:

- [ ] Seguir PEP 8 (indentação 4 espaços, max 100 chars/linha)
- [ ] Usar nomenclatura correta (snake_case, PascalCase, ALL_CAPS)
- [ ] Implementar Composite Pattern para scanners
- [ ] Criar base_sub_scanner.py com helpers
- [ ] Incluir type hints em todas as funções
- [ ] Adicionar docstrings em classes e métodos
- [ ] Usar logging estruturado com emojis (🔴, ⚠️, ✅)
- [ ] Implementar compliance scoring (0-100)
- [ ] Preservar intelligence features
- [ ] Criar testes unitários modulares
- [ ] Manter backward compatibility
- [ ] Documentar arquitetura no README

---

## 12. 🔄 Estrutura do Programa e Quebra de Código Extenso

### Objetivo

Para evitar códigos extensos e de difícil manutenção, um AI Code Assistant deve orientar a quebra da estrutura do programa em partes menores e mais coesas, seguindo o princípio de **modularização** e a filosofia Pythonica.

---

### 12.1 Estrutura Padrão do Arquivo (`.py`) 📁

A ordem dos elementos dentro de um único arquivo Python (módulo) deve seguir uma hierarquia estrita para organização e legibilidade:

| Ordem | Conteúdo | Regra de Separação |
|:------|:---------|:-------------------|
| **1.** | **Licença/Shebang** (Opcional) | N/A |
| **2.** | **Docstring** do Módulo (`"""..."""`) | N/A |
| **3.** | **Imports** (Padrão, Terceiros, Local) | Separados por uma linha em branco |
| **4.** | **Constantes Globais** (Ex: `MAX_SIZE = 100`) | Duas linhas em branco |
| **5.** | **Definições de Classes** (`class ...`) | Duas linhas em branco |
| **6.** | **Definições de Funções** (`def ...`) | Duas linhas em branco |
| **7.** | **Bloco Principal de Execução** (`if __name__ == '__main__':`) | Duas linhas em branco |

**Exemplo de Estrutura Completa:**

```python
#!/usr/bin/env python3
"""
Módulo para processamento de dados AWS.

Este módulo fornece funcionalidades para coletar e processar
dados de recursos AWS.
"""

# 1. Imports da biblioteca padrão
import json
import logging
from typing import Any, Dict, List

# 2. Imports de terceiros
import boto3

# 3. Imports locais
from .base_scanner import BaseScannerWithErrorHandling


# Constantes globais
MAX_RETRIES = 3
TIMEOUT_SECONDS = 30
DEFAULT_REGION = 'us-east-1'


class DataProcessor:
    """Processa dados de recursos AWS."""

    def process(self, data: Dict[str, Any]) -> Dict[str, Any]:
        """Processa os dados fornecidos."""
        pass


def helper_function(param: str) -> str:
    """Função auxiliar para processamento."""
    return param.upper()


if __name__ == '__main__':
    # Código de execução principal
    processor = DataProcessor()
    result = processor.process({})
```

---

### 12.2 Regras para Quebra de Estrutura em Partes Menores (Modularização) ✂️

O AI Code Assistant deve aplicar as seguintes regras para decidir quando um único arquivo ou estrutura de código deve ser quebrado em partes menores:

#### A. Quebra de Funções e Métodos

| Critério | Limite e Diretiva para AI | Exemplo de Ação |
|:---------|:--------------------------|:----------------|
| **Comprimento da Função** | Uma função ou método não deve exceder **50 linhas** de código (excluindo comentários e docstrings) | Se exceder, a IA deve sugerir a **extração de sub-rotinas** (lógica interna coesa) para novas funções privadas (`_nome_funcao_auxiliar`) |
| **Complexidade (SRP)** | Cada função deve ter **uma única responsabilidade** (Single Responsibility Principle) | Se a função estiver fazendo "mais de uma coisa" (ex: buscar dados E processar dados E formatar a saída), a IA deve sugerir a separação em funções distintas |
| **Argumentos** | O número máximo ideal de argumentos de uma função é **3 a 5** | Se uma função tiver muitos argumentos, a IA deve sugerir a **agregação** em um objeto (Classe de Configuração/Dados) |

**Exemplo de Refatoração de Função:**

```python
# ❌ INCORRETO - Função muito longa e com múltiplas responsabilidades
def process_ec2_instances(session, regions, filters, output_format):
    """Processa instâncias EC2."""
    # 80+ linhas de código
    # Busca dados
    # Processa dados
    # Formata saída
    # Salva em arquivo
    pass

# ✅ CORRETO - Funções separadas com responsabilidades únicas
def _fetch_ec2_instances(client, filters: Dict[str, Any]) -> List[Dict]:
    """Busca instâncias EC2 (função privada auxiliar)."""
    # Apenas busca dados
    pass

def _process_instances(instances: List[Dict]) -> List[Dict]:
    """Processa dados das instâncias (função privada auxiliar)."""
    # Apenas processa dados
    pass

def _format_output(data: List[Dict], format_type: str) -> str:
    """Formata saída (função privada auxiliar)."""
    # Apenas formata
    pass

def process_ec2_instances(
    session,
    regions: List[str],
    config: ProcessingConfig
) -> str:
    """
    Processa instâncias EC2 (função pública principal).

    Orquestra as sub-funções para completar o processamento.
    """
    client = session.client('ec2')
    instances = _fetch_ec2_instances(client, config.filters)
    processed = _process_instances(instances)
    return _format_output(processed, config.output_format)
```

#### B. Quebra de Classes

| Critério | Limite e Diretiva para AI | Exemplo de Ação |
|:---------|:--------------------------|:----------------|
| **Comprimento da Classe** | Uma classe não deve exceder **300-500 linhas** (dependendo da complexidade do projeto) | Se exceder, a IA deve sugerir a **divisão da classe** em classes menores, cada uma responsável por um subconjunto de funcionalidades (Princípio de Segregação de Interface ou Princípio de Responsabilidade Única) |
| **Acoplamento/Coesão** | Se uma classe contém métodos que não interagem com os atributos da própria classe, ou se ela gerencia logicamente dois ou mais domínios diferentes | A IA deve sugerir a **extração** dessas funcionalidades para um novo **Módulo** ou **Classe de Serviço/Gerenciamento** separada |

**Exemplo de Refatoração de Classe:**

```python
# ❌ INCORRETO - Classe muito grande com múltiplas responsabilidades
class EC2Manager:
    """Gerencia tudo relacionado a EC2."""

    def list_instances(self): pass
    def start_instance(self): pass
    def stop_instance(self): pass
    def create_snapshot(self): pass
    def delete_snapshot(self): pass
    def create_ami(self): pass
    def delete_ami(self): pass
    def attach_volume(self): pass
    def detach_volume(self): pass
    def create_security_group(self): pass
    def delete_security_group(self): pass
    # ... 20+ métodos mais

# ✅ CORRETO - Classes separadas por responsabilidade
class EC2InstanceManager:
    """Gerencia operações de instâncias EC2."""

    def list_instances(self): pass
    def start_instance(self): pass
    def stop_instance(self): pass


class EC2SnapshotManager:
    """Gerencia operações de snapshots."""

    def create_snapshot(self): pass
    def delete_snapshot(self): pass


class EC2ImageManager:
    """Gerencia operações de AMIs."""

    def create_ami(self): pass
    def delete_ami(self): pass


class EC2VolumeManager:
    """Gerencia operações de volumes."""

    def attach_volume(self): pass
    def detach_volume(self): pass
```

#### C. Quebra de Módulos (Arquivos)

| Critério | Limite e Diretiva para AI | Exemplo de Ação |
|:---------|:--------------------------|:----------------|
| **Comprimento do Arquivo** | Um arquivo Python (`.py`) não deve exceder **1000 linhas** (incluindo tudo) | Se exceder, a IA deve sugerir a **criação de um novo Módulo** (`.py`) para funções ou classes relacionadas, organizando-os em um **Pacote** (diretório) |
| **Agrupamento Lógico** | Se um arquivo contém lógica para diferentes áreas do aplicativo (ex: `banco_de_dados`, `interface_usuario`, e `logica_de_negocio`) | A IA deve sugerir a **separação em módulos distintos** (ex: `db_utils.py`, `ui_render.py`, `service_logic.py`) |

**Exemplo de Estrutura de Pacote:**

```
# ❌ INCORRETO - Tudo em um arquivo
scanner/
└── ec2_scanner.py  # 2,441 linhas

# ✅ CORRETO - Organizado em pacote com módulos
scanner/
└── ec2/
    ├── __init__.py
    ├── main.py              # Composite (50 linhas)
    ├── base_sub_scanner.py  # Base class (120 linhas)
    ├── instances.py         # Instâncias (180 linhas)
    ├── volumes.py           # Volumes (150 linhas)
    ├── networks.py          # Redes (200 linhas)
    └── security.py          # Segurança (170 linhas)
```

---

### 12.3 Diretriz para AI: Nomeação ao Quebrar

Ao realizar uma quebra de código (refatoração), o AI Code Assistant deve garantir que o novo nome siga as regras de nomenclatura da PEP 8:

#### Regras de Nomeação

| Tipo de Elemento | Convenção | Exemplo |
|:-----------------|:----------|:--------|
| **Nova Função Auxiliar (Interna)** | Prefixo com underscore único (`_`) indicando uso interno | `_processar_dados_brutos`, `_validar_entrada`, `_calcular_score` |
| **Novo Módulo/Arquivo** | `lowercase_with_underscores` (snake_case) | `dados_auxiliares.py`, `network_utils.py`, `compliance_checker.py` |
| **Nova Classe** | `CapWords` (PascalCase) | `ProcessadorDeDados`, `NetworkAnalyzer`, `ComplianceChecker` |
| **Novo Pacote (Diretório)** | `lowercase` (sem underscores se possível) | `ec2/`, `iam/`, `securityhub/` |

**Exemplo Completo de Refatoração:**

```python
# ANTES - Arquivo monolítico
# scanner/ec2_scanner.py (2,441 linhas)

class EC2Scanner:
    def scan(self, regions):
        # 2,400+ linhas de código
        pass

# DEPOIS - Estrutura modular
# scanner/ec2/__init__.py
from .main import EC2Scanner

# scanner/ec2/main.py
from ...composite_scanner import CompositeScanner
from .instances import EC2InstanceScanner
from .volumes import EC2VolumeScanner

class EC2Scanner(CompositeScanner):
    def _register_sub_scanners(self):
        self.register_scanner(EC2InstanceScanner)
        self.register_scanner(EC2VolumeScanner)

# scanner/ec2/instances.py
from .base_sub_scanner import BaseEC2SubScanner

class EC2InstanceScanner(BaseEC2SubScanner):
    def scan(self, regions):
        # Apenas lógica de instâncias (~180 linhas)
        instances = self._fetch_instances(regions)
        return self._process_instances(instances)

    def _fetch_instances(self, regions):
        """Função auxiliar privada para buscar instâncias."""
        pass

    def _process_instances(self, instances):
        """Função auxiliar privada para processar instâncias."""
        pass
```

---

### 12.4 Checklist de Modularização para AI

Ao sugerir quebra de código, o AI Code Assistant deve verificar:

- [ ] **Função > 50 linhas?** → Extrair sub-rotinas privadas
- [ ] **Função com múltiplas responsabilidades?** → Separar em funções distintas
- [ ] **Função com > 5 argumentos?** → Criar classe de configuração
- [ ] **Classe > 500 linhas?** → Dividir por responsabilidade
- [ ] **Classe com métodos não relacionados?** → Extrair para nova classe
- [ ] **Arquivo > 1000 linhas?** → Criar pacote com múltiplos módulos
- [ ] **Arquivo com lógicas diferentes?** → Separar em módulos temáticos
- [ ] **Nomes seguem PEP 8?** → `_private`, `snake_case`, `PascalCase`

---

## 13. Exemplos Completos

### 13.1 Scanner Completo Mínimo

Ver arquivo: `src/guardian_agent/scanner/security/securityhub/findings_collector.py`

### 13.2 Base Sub-Scanner Completo

Ver arquivo: `src/guardian_agent/scanner/compute/ec2/base_sub_scanner.py`

### 13.3 Composite Scanner Completo

Ver arquivo: `src/guardian_agent/scanner/compute/ec2/main.py`

---

## 14. Referências

- **PEP 8**: https://peps.python.org/pep-0008/
- **Python Type Hints**: https://docs.python.org/3/library/typing.html
- **Composite Pattern**: Design Patterns (Gang of Four)
- **Projeto Guardian Agent**: `docs/SCANNER_REFACTORING_SUMMARY.md`

---

**Versão**: 1.1
**Última Atualização**: 2025-11-26
**Mantenedor**: Guardian Agent Enterprise Team
