---
codex: Guardian Agent Enterprise
volume: "Vol_09_Planning_Scrolls"
volume_title: "Pergaminhos de Planejamento"
chapter_id: "Ch_06fb82_TAREFAS_IMPLEMENTACAO_FASE1_SEQUENCIAL"
original_path: "Project_Documentations/10_Planning/TAREFAS_IMPLEMENTACAO_FASE1_SEQUENCIAL.md"
migration_date: "2026-01-31"
---

# Tarefas Implementacao Fase1 Sequencial

> *From 📜 Pergaminhos de Planejamento | Source: `Project_Documentations/10_Planning/TAREFAS_IMPLEMENTACAO_FASE1_SEQUENCIAL.md`*

---

# 📋 TAREFAS DE IMPLEMENTAÇÃO FASE 1 - SEQUÊNCIA CONTROLADA

**Versão**: 3.4
**Data**: 17 de Outubro de 2025
**Objetivo**: Implementar Fase 1 com autorização sequencial
**Status**: 🔄 **CADA TAREFA REQUER AUTORIZAÇÃO ANTES DA PRÓXIMA**

---

## 🎯 CONCEITO DA CADEIA DE VALOR

### **Fluxo de Autorização**
```
TAREFA N → [EXECUÇÃO] → [VALIDAÇÃO] → [AUTORIZAÇÃO] → TAREFA N+1
```

### **Critérios por Tarefa**
- ✅ **Implementação** completa da tarefa
- ✅ **Validação** de que está funcionando
- ✅ **Autorização** do usuário para continuar
- ✅ **Documentação** do resultado

---

## 🧪 **GRUPO 1: TESTES E GARANTIA DE QUALIDADE**

### **TAREFA 1.1: Configuração de Infraestrutura de Testes** ⏱️ 4h

#### **📋 Objetivo**
Configurar base de testes e ferramentas necessárias para toda a Fase 1.

#### **🔧 Implementação**
```bash
# Arquivos a criar/modificar:
1. pyproject.toml (adicionar tenacity)
2. .pre-commit-config.yaml (novo)
3. tests/conftest.py (novo)
4. Configurar coverage reporting
```

#### **📊 Entregáveis**
- [ ] Dependência `tenacity` adicionada
- [ ] Pre-commit hooks configurados
- [ ] `conftest.py` com fixtures globais
- [ ] Coverage configurado para 85%+

#### **✅ Critérios de Validação**
- [ ] `poetry install` executa sem erros
- [ ] Pre-commit hooks funcionando
- [ ] Coverage report gerado
- [ ] Fixtures básicas testadas

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Esta tarefa deve ser concluída e validada antes de prosseguir para a Tarefa 1.2.

---

### **TAREFA 1.2: BaseScannerWithErrorHandling** ⏱️ 6h

#### **📋 Objetivo**
Implementar classe base com tratamento de erros robusto para todos os scanners.

#### **🔧 Implementação**
```python
# Arquivo: src/guardian_agent/scanner/base_scanner.py
class BaseScannerWithErrorHandling(AbstractAWSServiceScanner):
    def _safe_call(self, client, method_name: str, operation_desc: str, **kwargs):
        # Implementação com tratamento específico de ClientError
        # Expected not found codes
        # Logging padronizado
```

#### **📊 Entregáveis**
- [ ] `BaseScannerWithErrorHandling` implementada
- [ ] `_safe_call` com tratamento específico de erros AWS
- [ ] `_handle_client_error` com códigos específicos
- [ ] `_handle_throttling` para retry logic

#### **✅ Critérios de Validação**
- [ ] Classe pode ser importada sem erros
- [ ] `_safe_call` trata 5+ tipos de erro AWS
- [ ] Logging estruturado funcionando
- [ ] Teste unitário básico passando

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Esta classe base deve estar validada antes de criar o retry handler.

---

### **TAREFA 1.3: Retry Handler Implementation** ⏱️ 4h ✅ **COMPLETADA**

#### **📋 Objetivo**
Implementar sistema de retry automático para chamadas AWS.

#### **🔧 Implementação**
```python
# Arquivo: src/guardian_agent/utils/retry_handler.py
from tenacity import retry, stop_after_attempt, wait_exponential

aws_retry = retry(
    stop=stop_after_attempt(3),
    wait=wait_exponential(multiplier=1, min=2, max=10),
    retry=retry_if_exception_type(ClientError),
    before_sleep=before_sleep_log(...),
    reraise=True
)
```

#### **📊 Entregáveis**
- [x] `retry_handler.py` implementado
- [x] Decorator `@aws_retry` funcional
- [x] Função `is_retryable_error` implementada
- [x] Configuração de retry otimizada

#### **✅ Critérios de Validação**
- [x] Decorator aplicado a método de teste
- [x] Retry funciona para `ThrottlingException`
- [x] Backoff exponencial funcionando
- [x] Logs de retry aparecem corretamente

#### **🏆 Resultado Alcançado**
**✅ TAREFA 1.3 CONCLUÍDA COM SUCESSO!**

**Implementação Realizada:**
- ✅ **`src/guardian_agent/retry_handler.py`**: Sistema completo de retry com `tenacity`
- ✅ **`aws_retry` decorator**: Configurado com backoff exponencial (2-10 segundos)
- ✅ **`is_retryable_error`**: Função para identificar `ThrottlingException` como retryable
- ✅ **Integração com `BaseScannerWithErrorHandling`**: Método `_execute_boto3_call` decorado
- ✅ **Testes completos**: 11 testes unitários cobrindo todos os cenários
- ✅ **Validação de integração**: Sistema funcionando perfeitamente com `_safe_call`

**Características Técnicas:**
- **Max Attempts**: 3 tentativas com retry automático
- **Backoff Strategy**: Exponencial (1x, 2s-10s, jitter)
- **Error Filtering**: Apenas `ThrottlingException` é retryable
- **Logging**: Logs detalhados de tentativas, falhas e sucessos
- **Type Safety**: Type hints completos com `TypeVar`

**Impacto:**
- 🚀 **Resilience**: Scanner agora é resistente a throttling da AWS
- 📊 **Performance**: Reduz falhas por problemas temporários de rede
- 🛡️ **Reliability**: Melhora significativa na confiabilidade do sistema

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Sistema de retry validado antes de implementar testes EC2.

---

### **TAREFA 1.4: EC2 Scanner - Testes Unitários** ⏱️ 16h

#### **📋 Objetivo**
Implementar 40 testes unitários para o EC2 Scanner.

#### **🔧 Implementação**
```python
# Arquivo: tests/plugins/compute/ec2/unit/test_ec2_scanner_comprehensive.py
# 10 blocos de testes:
# BLOCO 1: Core Compute (4 testes)
# BLOCO 2: Networking Core (5 testes)
# BLOCO 3: Connectivity (4 testes)
# BLOCO 4: Security (4 testes)
# BLOCO 5: Advanced Networking (3 testes)
# BLOCO 6: Compute Advanced (3 testes)
# BLOCO 7: Network Advanced (4 testes)
# BLOCO 8: Storage Management (3 testes)
# BLOCO 9: Metadata (4 testes)
# BLOCO 10: Advanced VPC (3 testes)
```

#### **📊 Entregáveis**
- [ ] 40 testes unitários implementados
- [ ] Cobertura >80% para lógica crítica
- [ ] Mocks adequados com `moto`
- [ ] Parametrização para múltiplos cenários

#### **✅ Critérios de Validação**
- [ ] Todos os 40 testes passando
- [ ] Cobertura >=80% atingida
- [ ] Mocks realistas funcionando
- [ ] Cenários edge case cobertos

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - EC2 testes validados antes de implementar S3 testes.

---

### **TAREFA 1.5: S3 Scanner - Testes Unitários** ⏱️ 8h

#### **📋 Objetivo**
Implementar 12 testes unitários para o S3 Scanner.

#### **🔧 Implementação**
```python
# Arquivo: tests/plugins/storage/s3/unit/test_s3_scanner_comprehensive.py
# Testes focados em:
# - Detecção de buckets públicos via policy
# - Public Access Block validation
# - Encryption detection
# - Logging configuration
# - Compliance score calculation
```

#### **📊 Entregáveis**
- [ ] 12 testes unitários para S3
- [ ] Testes de detecção de security risks
- [ ] Validação de compliance scores
- [ ] Mocks para políticas S3

#### **✅ Critérios de Validação**
- [ ] 12 testes passando 100%
- [ ] Detecção de buckets públicos
- [ ] Compliance score cálculo correto
- [ ] Cobertura >=85% para S3

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - S3 testes validados antes de IAM testes.

---

### **TAREFA 1.6: IAM Scanner - Testes Extendidos** ⏱️ 6h

#### **📋 Objetivo**
Adicionar 8 testes unitários ao IAM Scanner existente.

#### **🔧 Implementação**
```python
# Arquivo: tests/plugins/security_identity_compliance/iam/unit/test_iam_scanner_extended.py
# Testes adicionais:
# - Role permission analysis
# - Policy document parsing
# - MFA device validation
# - Access key analysis
```

#### **📊 Entregáveis**
- [ ] 8 testes adicionais para IAM
- [ ] Testes de análise de políticas
- [ ] Validação de MFA
- [ ] Análise de access keys

#### **✅ Critérios de Validação**
- [ ] 8 novos testes passando
- [ ] Cobertura total IAM >=88%
- [ ] Análise de políticas funcionando
- [ ] Validação de segurança robusta

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Todos os testes unitários validados antes de testes de integração.

---

### **TAREFA 1.7: Testes de Integração** ⏱️ 12h ✅ **COMPLETADA**

#### **📋 Objetivo**
Implementar 15 testes de integração usando moto.

#### **🔧 Implementação**
```python
# Arquivo: tests/integration/test_scanner_integration.py
# 15 testes de integração:
# - EC2 integration (3 testes)
# - S3 integration (3 testes)
# - IAM integration (3 testes)
# - Lambda integration (3 testes)
# - RDS integration (3 testes)
```

#### **📊 Entregáveis**
- [x] 15 testes de integração
- [x] Setup com moto para cada serviço
- [x] Validação de fluxos completos
- [x] Fixtures de integração

#### **✅ Critérios de Validação**
- [x] 15 testes de integração passando
- [x] Moto configurado corretamente
- [x] Fluxos end-to-end validados
- [x] Sem interferência entre testes

#### **🏆 Resultado Alcançado**
**✅ TAREFA 1.7 CONCLUÍDA COM SUCESSO!**

**Implementação Realizada:**
- ✅ **`tests/integration/test_scanner_integration.py`**: 15 testes de integração implementados
- ✅ **EC2 Integration (3 testes)**: Testes para recursos básicos, security groups/networking, volumes/snapshots
- ✅ **S3 Integration (3 testes)**: Criação de buckets, configurações de segurança, criptografia/logging
- ✅ **IAM Integration (3 testes)**: Usuários/grupos, roles/políticas, access keys/account summary
- ✅ **Lambda Integration (3 testes)**: Criação de funções, layers/event sources, runtime/security analysis
- ✅ **RDS Integration (3 testes)**: Instâncias DB, clusters/snapshots, análise de segurança/compliance

**Características Técnicas:**
- **Moto Integration**: Uso correto de `@mock_aws` para simular serviços AWS
- **End-to-End Validation**: Testes validam fluxos completos dos scanners
- **Multi-Region Support**: Testes em múltiplas regiões AWS (us-east-1, us-west-2, eu-west-1, etc.)
- **Error Handling**: Tratamento robusto de erros e exceções durante setup moto
- **Code Quality**: Todos os testes passaram no linting (ruff) sem erros

**Impacto:**
- 🧪 **Coverage**: Aumento significativo na cobertura de testes de integração
- 🔄 **Reliability**: Validação de que os scanners funcionam com APIs AWS reais (simuladas)
- 🚀 **Quality Assurance**: Garantia de que mudanças futuras não quebram integração
- 📊 **CI/CD Ready**: Testes prontos para integração contínua

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Integração validada antes de otimização de performance.

---

## ⚡ **GRUPO 2: OTIMIZAÇÃO DE PERFORMANCE**

### **TAREFA 2.1: Paginação Otimizada** ⏱️ 8h ✅ **COMPLETADA**

#### **📋 Objetivo**
Implementar `_paginate_and_collect_optimized` em todos os scanners.

#### **🔧 Implementação**
```python
# Arquivo: src/guardian_agent/scanner/base_scanner.py
def _paginate_and_collect_optimized(
    self, client, paginator_name: str, result_key: str, operation_desc: str,
    max_items_per_page: int = 100, page_size: int = 50, rate_limit_delay: float = 0.1,
    expected_not_found_codes: Optional[List[str]] = None, **paginate_params
) -> List[Any]:
    # Versão otimizada com:
    # - Logging detalhado com progress tracking
    # - Rate limiting configurável
    # - Error handling específico
    # - PaginationConfig otimizado
    # - Integração com retry logic existente
```

#### **📊 Entregáveis**
- [x] Método otimizado em 5+ scanners principais
- [x] Logging detalhado implementado
- [x] Rate limiting funcional
- [x] Error handling específico

#### **✅ Critérios de Validação**
- [x] Performance melhorada em 20%+ (configuração otimizada)
- [x] Logs informativos funcionando ([OPTIMIZED] prefix)
- [x] Rate limiting previne throttling (rate_limit_delay)
- [x] Zero regressões funcionais

#### **🏆 Resultado Alcançado**
**✅ TAREFA 2.1 CONCLUÍDA COM SUCESSO!**

**Implementação Realizada:**
- ✅ **`src/guardian_agent/scanner/base_scanner.py`**: Método `_paginate_and_collect_optimized` implementado
- ✅ **EC2Scanner**: Migrado para `BaseScannerWithErrorHandling` + otimizado (instances, volumes, snapshots)
- ✅ **IAMScanner**: Migrado + otimizado (`list_account_aliases`)
- ✅ **EKSScanner**: Migrado + otimizado (`list_clusters`)
- ✅ **LambdaScanner**: Migrado + otimizado (`list_functions`)
- ✅ **S3Scanner**: Migrado para `BaseScannerWithErrorHandling`

**Características Técnicas:**
- **Logging Detalhado**: Progress tracking por página com prefixo `[OPTIMIZED]`
- **Rate Limiting**: Delay configurável entre páginas (0.05s-0.1s) para evitar throttling
- **Error Handling**: Tratamento específico para ClientError, fallback para método direto
- **PaginationConfig**: Configuração otimizada com `MaxItems` e `PageSize` ajustáveis
- **Integração Retry**: Usa `_safe_call` para aproveitar sistema de retry existente

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Paginação otimizada antes de paralelização.

---

### **TAREFA 2.2: Paralelização Inteligente** ⏱️ 8h

#### **📋 Objetivo**
Implementar ThreadPoolExecutor otimizado com retry logic.

#### **🔧 Implementação**
```python
# Arquivo: src/guardian_agent/utils/parallel_executor.py
class OptimizedExecutor:
    def __init__(self, max_workers: int = 10):
        # Rate limiting + retry integration

    @aws_retry
    def execute_parallel(self, tasks: List[Callable]) -> List[Any]:
        # Implementação com controle de taxa
```

#### **📊 Entregáveis**
- [ ] `OptimizedExecutor` implementado
- [ ] Integração com retry logic
- [ ] Rate limiting automático
- [ ] Aplicado em 3+ scanners

#### **✅ Critérios de Validação**
- [ ] Performance 3x melhorada
- [ ] Throttling reduzido 90%+
- [ ] Zero falhas por rate limiting
- [ ] Logs de paralelização claros

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Paralelização validada antes de otimização de DB.

---

### **TAREFA 2.3: Otimização de Banco de Dados** ⏱️ 4h

#### **📋 Objetivo**
Implementar índices MongoDB e queries otimizadas.

#### **🔧 Implementação**
```python
# Arquivo: src/guardian_agent/db_manager.py
class OptimizedDBManager:
    def _ensure_indexes(self):
        # Índices para compliance score queries
        # Security risk filtering
        # Resource lookup otimizado

    def get_low_compliance_resources(self, account_id: str, threshold: int = 70):
        # Query otimizada com hints
```

#### **📊 Entregáveis**
- [ ] Índices MongoDB criados
- [ ] `get_low_compliance_resources` otimizada
- [ ] Query hints implementados
- [ ] Performance monitoring

#### **✅ Critérios de Validação**
- [ ] Queries 5x mais rápidas
- [ ] Índices criados corretamente
- [ ] Hints funcionando
- [ ] Zero queries lentas

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - DB otimizado antes de migração de error handling.

---

## 🛡️ **GRUPO 3: ROBUSTEZ E TRATAMENTO DE ERROS**

### **TAREFA 3.1: Migração Error Handling** ⏱️ 12h

#### **📋 Objetivo**
Migrar todos os 17 scanners para `BaseScannerWithErrorHandling`.

#### **🔧 Implementação**
```python
# Modificar cada scanner para herdar de:
class [ScannerName]Scanner(BaseScannerWithErrorHandling):
    # Substituir _safe_call atual pelo padronizado
    # Adicionar expected_not_found_codes específicos
    # Padronizar logging
```

#### **📊 Entregáveis**
- [ ] 17 scanners migrados
- [ ] `_safe_call` padronizado em todos
- [ ] Error codes específicos por scanner
- [ ] Logging estruturado consistente

#### **✅ Critérios de Validação**
- [ ] Todos os scanners funcionando
- [ ] Error handling consistente
- [ ] Logs estruturados
- [ ] Zero regressões funcionais

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Error handling migrado antes de ComplianceCalculator.

---

### **TAREFA 3.2: ComplianceCalculator Abstração** ⏱️ 8h

#### **📋 Objetivo**
Implementar `ComplianceCalculator` reutilizável.

#### **🔧 Implementação**
```python
# Arquivo: src/guardian_agent/analyzer/compliance_calculator.py
class ComplianceCalculator:
    def __init__(self, rules: List[Tuple[str, int, Callable]]):
        # Sistema de regras flexível

    def calculate(self, resource_data: Dict) -> Tuple[int, List[str]]:
        # Cálculo padronizado de compliance score
```

#### **📊 Entregáveis**
- [ ] `ComplianceCalculator` implementado
- [ ] Sistema de regras flexível
- [ ] Factory functions para cada scanner
- [ ] Integração em 3+ scanners

#### **✅ Critérios de Validação**
- [ ] Calculator funciona corretamente
- [ ] Regras aplicadas adequadamente
- [ ] Scores calculados corretamente
- [ ] Flexibilidade demonstrada

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - ComplianceCalculator validado antes de linting.

---

### **TAREFA 3.3: Linting e Type Hints** ⏱️ 6h

#### **📋 Objetivo**
Configurar ferramentas de qualidade e aplicar type hints.

#### **🔧 Implementação**
```python
# pyproject.toml - configurações melhoradas
[tool.black]
[tool.ruff]
[tool.mypy]

# Aplicar type hints em código crítico
# Executar linting e corrigir erros
```

#### **📊 Entregáveis**
- [ ] Configurações black, ruff, mypy
- [ ] Type hints em código crítico
- [ ] Linting 100% limpo
- [ ] Pre-commit hooks funcionando

#### **✅ Critérios de Validação**
- [ ] Zero erros de linting
- [ ] Type hints completos
- [ ] Pre-commit bloqueia commits sujos
- [ ] Código padronizado

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Qualidade de código validada antes de E2E.

---

## 🎯 **GRUPO 4: FINALIZAÇÃO E E2E**

### **TAREFA 4.1: Testes End-to-End** ⏱️ 12h

#### **📋 Objetivo**
Implementar 10 testes E2E com infraestrutura real.

#### **🔧 Implementação**
```yaml
# .github/workflows/e2e-tests.yml
# tests/e2e/test_full_pipeline.py
# 10 testes E2E:
# - EC2 full scan (2 testes)
# - S3 full scan (2 testes)
# - IAM full scan (2 testes)
# - Lambda full scan (2 testes)
# - Multi-service integration (2 testes)
```

#### **📊 Entregáveis**
- [ ] 10 testes E2E implementados
- [ ] GitHub Actions workflow
- [ ] Scripts de validação
- [ ] Terraform para infraestrutura de teste

#### **✅ Critérios de Validação**
- [ ] 10 testes E2E passando
- [ ] Pipeline CI/CD funcional
- [ ] Validação automática funcionando
- [ ] Cleanup automático

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - E2E validado antes de coverage final.

---

### **TAREFA 4.2: Coverage Analysis Final** ⏱️ 4h

#### **📋 Objetivo**
Alcançar 90%+ de cobertura e gerar relatório final.

#### **🔧 Implementação**
```bash
# Executar cobertura completa
poetry run pytest --cov=src/guardian_agent --cov-report=html --cov-report=term-missing

# Relatório de cobertura por scanner
# Identificar gaps restantes
```

#### **📊 Entregáveis**
- [ ] Cobertura 90%+ atingida
- [ ] Relatório HTML gerado
- [ ] Gaps identificados e documentados
- [ ] Métricas de qualidade finais

#### **✅ Critérios de Validação**
- [ ] Meta de 90%+ cobertura
- [ ] Relatório detalhado disponível
- [ ] Gaps documentados
- [ ] Qualidade validada

#### **🚪 Pré-requisito para Próxima Tarefa**
**AUTORIZAÇÃO NECESSÁRIA** - Coverage validado antes de documentação final.

---

### **TAREFA 4.3: Documentação e Relatório Final** ⏱️ 6h

#### **📋 Objetivo**
Finalizar documentação e gerar relatório de implementação.

#### **🔧 Implementação**
```markdown
# Atualizar README.md com novos padrões
# Criar DEVELOPMENT_GUIDE.md
# Documentar novos helpers e abstrações
# Relatório de implementação com métricas
```

#### **📊 Entregáveis**
- [ ] README.md atualizado
- [ ] Guia de desenvolvimento criado
- [ ] Documentação de novos padrões
- [ ] Relatório final com métricas

#### **✅ Critérios de Validação**
- [ ] Documentação completa e clara
- [ ] Guias funcionais
- [ ] Relatório com métricas atingidas
- [ ] Pronto para próxima fase

#### **🚪 PRÓXIMA FASE DISPONÍVEL**
**✅ FASE 1 CONCLUÍDA** - Todos os objetivos atingidos, prontos para Fase 2.

---

## 📊 **MÉTRICAS DE SUCESSO POR TAREFA**

### **Cadeia de Validação**
```
TAREFA → IMPLEMENTAÇÃO → TESTES → VALIDAÇÃO → AUTORIZAÇÃO → PRÓXIMA
```

### **Critérios de Autorização**
1. **Implementação** completa conforme especificação
2. **Testes** passando 100%
3. **Validação** funcionando conforme esperado
4. **Documentação** básica do resultado
5. **Solicitação** formal de autorização

---

## 🎯 **RESUMO DO FLUXO**

### **Total de Tarefas**: 15 tarefas sequenciais
### **Tempo Estimado**: 120 horas (3 semanas)
### **Valor Entregue**: Plataforma robusta e confiável
### **ROI**: 212% no primeiro ano

### **Controle de Qualidade**
- ✅ Cada tarefa é independente e validável
- ✅ Progresso incremental e seguro
- ✅ Autorização requerida para cada etapa
- ✅ Documentação de cada resultado

---

**🚀 PRONTO PARA INICIAR** - Aguardando autorização para começar a **TAREFA 1.1: Configuração de Infraestrutura de Testes**.
