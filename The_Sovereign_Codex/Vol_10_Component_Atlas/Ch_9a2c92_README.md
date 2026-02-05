---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_9a2c92_README"
original_path: "Project_Documentations/07_Components/MCP/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/MCP/README.md`*

---

# Guardian Agent MCP Server

**Fase 1**: MCP Server Core + 3 Tools principais implementados ✅
**Fase 2**: Tools avançados + Relatórios implementados ✅
**Fase 3**: Otimizações + Testes LLM implementados ✅
**Refatoração**: Arquitetura Modular (Files < 250 lines) ✅

## 🏗️ Arquitetura Modular

O servidor MCP foi refatorado para garantir manutenibilidade e escalabilidade. A estrutura agora é dividida em módulos focados:

- **`core_server.py`**: Lógica principal do servidor e orquestração.
- **`logic/`**: Lógica de negócios complexa (ex: `advanced.py`, `health.py`).
- **`tools/`**: Implementação das ferramentas MCP (scanners, analyzers).
- **`utils/`**: Utilitários compartilhados (cache, cliente API).
  - **`batch/`**: Gerenciamento de operações em lote.
  - **`summarization/`**: Motor de sumarização inteligente.
- **`http_app.py`**: Aplicação FastAPI.
- **`server.py`**: Ponto de entrada (Entry Point).

## 🚀 Início Rápido

### Instalação das Dependências

```bash
# Instalar dependências MCP
pip install -r requirements-mcp.txt
```

### Teste Básico

```bash
# Teste completo da Fase 1
cd examples/
python mcp_client_test.py

# Teste específico de uma ferramenta
python mcp_client_test.py --tool compliance
python mcp_client_test.py --tool findings
python mcp_client_test.py --tool scan

# Teste apenas da Fase 2
python mcp_client_test.py --fase2

# Teste apenas da Fase 3 (novos recursos)
python mcp_client_test.py --fase3

# Teste de tools avançados
python mcp_client_test.py --tool analyze_resource
python mcp_client_test.py --tool generate_report
python mcp_client_test.py --tool account_state
```

## 🛠️ Tools Implementados

### Fase 1 - Tools Principais

### 1. `scan_aws_resources`

Executa scans AWS via Guardian API com **100% cobertura boto3** (412+ serviços)

**Parâmetros**:

- `account_id`: ID da conta AWS
- `services`: Lista de serviços ou keywords especiais:
  - Lista específica: `["ec2", "s3", "iam"]`
  - `["all"]`: Expande para 30 serviços principais
  - `["security"]`: Foco em segurança (IAM, GuardDuty, SecurityHub, etc.)
- `scan_type`: "full_discovery", "focused", "compliance_check"

**Serviços Suportados**: 412+ serviços AWS incluindo:

- Compute: ec2, lambda, ecs, eks, batch, lightsail
- Storage: s3, efs, fsx, glacier, backup
- Database: rds, dynamodb, elasticache, redshift
- Security: iam, guardduty, securityhub, kms, waf
- ML: sagemaker, bedrock, rekognition, polly, transcribe
- E todos os outros serviços boto3

### 2. `get_compliance_summary`

Obtém scores de compliance com cache inteligente

**Parâmetros**:

- `account_id`: ID da conta AWS
- `framework`: "cis", "soc2", "pci-dss", "multi"

### 3. `get_findings`

Consulta findings com filtros e sumarização automática

**Parâmetros**:

- `account_id`: ID da conta AWS
- `severity`: "CRITICAL", "HIGH", "MEDIUM", "LOW"
- `service`: Serviço AWS específico
- `limit`: Limite máximo (padrão: 100)

### Fase 2 - Tools Avançados ✅

### 4. `analyze_resource`

Análise específica de recursos AWS com compliance detalhado

**Parâmetros**:

- `service`: Serviço AWS (ec2, s3, iam, etc.)
- `resource_type`: Tipo do recurso (instance, bucket, user, etc.)
- `resource_id`: ID do recurso específico
- `force_live_scan`: Força análise live em vez de cache (padrão: False)

### 5. `generate_report`

Geração de relatórios em múltiplos formatos

**Parâmetros**:

- `account_id`: ID da conta AWS
- `report_type`: "pdf", "excel", "csv", "json"
- `compliance_framework`: "cis", "soc2", "pci-dss", "multi"
- `job_id`: ID do scan job específico (opcional)

### 6. `get_account_state`

Estado completo da conta AWS do MongoDB

**Parâmetros**:

- `account_id`: ID da conta AWS
- `service`: Filtrar por serviço AWS específico (opcional)
- `region`: Filtrar por região AWS (opcional)
- `latest_only`: Apenas scan mais recente (padrão: True)

### Fase 3 - Recursos Avançados ✅

### 7. `get_compliance_summary_with_context`

Versão avançada com Context Awareness para LLMs

**Parâmetros**:

- `account_id`: ID da conta AWS
- `framework`: Framework de compliance (cis, soc2, pci-dss, multi)
- `query_context`: Contexto da pergunta do LLM para sumarização personalizada

### 8. `get_findings_with_context`

Findings com Context Awareness e sumarização inteligente

**Parâmetros**:

- `account_id`: ID da conta AWS
- `severity`: Severidade dos findings (CRITICAL, HIGH, MEDIUM, LOW)
- `service`: Serviço AWS específico
- `limit`: Limite máximo de findings
- `query_context`: Contexto da pergunta do LLM

### 9. `analyze_multiple_resources`

Análise em lote de múltiplos recursos usando Batch Operations

**Parâmetros**:

- `resource_requests`: Lista de recursos [{"service": "ec2", "resource_type": "instance", "resource_id": "i-123"}, ...]
- `query_context`: Contexto da pergunta do LLM

## 🧠 **Fase 3 - Recursos Avançados**

### **ResponseSummarizer Inteligente**

- **Context Awareness**: Adapta resposta baseada na pergunta do LLM
- **Sumarização Hierárquica**: Executive Summary, Detailed Breakdown, Critical Focus
- **Controle de Tamanho**: Limita respostas para otimizar uso do LLM

### **Cache Avançado com Prioridades**

- **TTL Dinâmico**: HIGH (3x), MEDIUM (1x), LOW (1/3x)
- **LRU + Prioridade**: Eviction baseada em uso e prioridade
- **Estatísticas Detalhadas**: Hit rate, distribuição por prioridade

### **Batch Operations**

- **Agrupamento Inteligente**: Operações similares agrupadas
- **Execução Paralela**: Controle de concorrência
- **Timeout Protection**: Proteção contra operações longas

## 📋 Exemplo de Uso

```python
from mcp import GuardianAgentMCPServer, MCPConfig

# Configuração
config = MCPConfig(
    guardian_api_url="http://localhost:8000/v1",
    guardian_api_key="local-api-key-1"
)

async with GuardianAgentMCPServer(config) as mcp_server:

    # Compliance Summary
    compliance = await mcp_server.get_compliance_summary(
        account_id="846547320482",
        framework="cis"
    )

    # Critical Findings
    findings = await mcp_server.get_findings(
        account_id="846547320482",
        severity="CRITICAL",
        limit=10
    )

    # Start Scan
    scan = await mcp_server.scan_aws_resources(
        account_id="846547320482",
        services=["ec2", "s3"]
    )

    # Fase 2 - Tools Avançados
    # Analyze Resource
    resource_analysis = await mcp_server.analyze_resource(
        service="ec2", resource_type="instance", resource_id="i-12345"
    )

    # Generate Report
    report = await mcp_server.generate_report(
        account_id="846547320482", report_type="pdf", compliance_framework="cis"
    )

    # Account State
    account_state = await mcp_server.get_account_state(
        account_id="846547320482", latest_only=True
    )

    # Fase 3 - Recursos Avançados
    # Context-Aware Compliance Summary
    compliance_context = await mcp_server.get_compliance_summary_with_context(
        account_id="846547320482",
        framework="cis",
        query_context="I need an executive overview of our compliance status"
    )

    # Context-Aware Findings
    findings_context = await mcp_server.get_findings_with_context(
        account_id="846547320482",
        severity="CRITICAL",
        query_context="Show me critical security issues that need immediate attention"
    )

    # Batch Operations - Multiple Resource Analysis
    resource_requests = [
        {"service": "ec2", "resource_type": "instance", "resource_id": "i-123"},
        {"service": "s3", "resource_type": "bucket", "resource_id": "my-bucket"}
    ]

    batch_analysis = await mcp_server.analyze_multiple_resources(
        resource_requests=resource_requests,
        query_context="Analyze multiple resources and give me a summary"
    )
```

## 🔧 Status das Fases

- ✅ **Fase 1**: Tools principais (scan_aws_resources, get_compliance_summary, get_findings)
- ✅ **Fase 2**: Tools avançados (analyze_resource, generate_report, get_account_state)
- ✅ **Fase 3**: Otimizações avançadas (ResponseSummarizer, Cache hierárquico, Batch Operations)
- ✅ **Fase 4**: Decree Intelligence (8,926 decretos AWS via MCP)

---

## 🏛️ Fase 4 - Decree Intelligence

Acesso a **8,926 decretos AWS** via MCP para enforcement automatizado de políticas de segurança.

### 10. `decree.search`

Busca decretos por diversos critérios

**Parâmetros**:

- `service`: Serviço AWS (s3, ec2, iam, kms, etc.)
- `action`: Tipo de ação (AUTO_REMEDIATE, TERMINATE, BLOCK, FLAG_ONLY)
- `risk_level`: Nível de risco (CRITICAL, HIGH, MEDIUM, LOW)
- `batch`: Categoria batch (01_security_identity, 02_compute, etc.)
- `limit`: Máximo de resultados (padrão: 50)

### 11. `decree.get`

Obtém detalhes de um decreto específico

**Parâmetros**:

- `decree_id`: ID do decreto (ex: "DEC-00100")

### 12. `decree.stats`

Estatísticas completas de todos os decretos

**Retorno**:

- Total de decretos (8,926)
- Distribuição por ação, risco, batch e serviço

### 13. `decree.evaluate`

Avalia um recurso contra decretos aplicáveis

**Parâmetros**:

- `resource_type`: Tipo do recurso (s3_bucket, ec2_instance, etc.)
- `resource_data`: Dados do recurso com ComplianceScore, SecurityIssues, etc.

**Retorno**:

- Decretos aplicáveis
- Violações detectadas
- Ação recomendada

### 14. `decree.apply`

Aplica um decreto a um recurso

**Parâmetros**:

- `decree_id`: ID do decreto
- `resource_id`: ID do recurso alvo
- `dry_run`: Simulação (padrão: True para segurança)

### Exemplo de Uso - Fase 4

```python
from src.mcp.tools import search_decrees, get_decree_stats, evaluate_decree, apply_decree

# Buscar decretos de S3 com ação de remediação
s3_decrees = await search_decrees(
    service="s3",
    action="AUTO_REMEDIATE",
    risk_level="CRITICAL"
)

# Estatísticas gerais
stats = await get_decree_stats()
# {
#   "total_decrees": 8926,
#   "by_action": {"AUTO_REMEDIATE": 4662, "TERMINATE": 2485, ...},
#   "by_risk_level": {"HIGH": 6144, "CRITICAL": 1600, ...}
# }

# Avaliar um bucket S3 contra decretos
violations = await evaluate_decree(
    resource_type="s3_bucket",
    resource_data={
        "ComplianceScore": 30,
        "SecurityIssues": ["PUBLIC_ACCESS", "DISABLED_ENCRYPTION"]
    }
)

# Aplicar decreto (dry-run por segurança)
result = await apply_decree(
    decree_id="DEC-00100",
    resource_id="my-bucket",
    dry_run=True
)
```

### Distribuição dos Decretos

| Categoria | Quantidade |   | Categoria | Quantidade |
| :--- | :--- | :--- | :--- | :--- |
| 99_other | 4,666 | | 02_compute | 687 |
| 05_network | 504 | | 07_ai_ml | 417 |
| 04_database | 406 | | 01_security | 402 |
| manual | 392 | | 08_analytics | 373 |
| 06_governance | 331 | | 10_iot | 253 |
| 03_storage | 244 | | 11_media | 139 |

### Níveis de Risco

| Risco | Quantidade | Descrição |
| :--- | :--- | :--- |
| HIGH | 6,144 | Operações de alto impacto |
| CRITICAL | 1,600 | Operações de segurança crítica |
| MEDIUM | 790 | Operações moderadas |

### Tipos de Ação

| Ação | Quantidade | Descrição |
| :--- | :--- | :--- |
| AUTO_REMEDIATE | 4,662 | Correção automática |
| TERMINATE | 2,485 | Destruição de recurso |
| BLOCK | 939 | Bloqueio de deployment |
| FLAG_ONLY | 840 | Apenas sinalização |

### Arquivos Relacionados

- **Provider**: `src/mcp/tools/decree.py`
- **Schema Base**: `Project_Documentations/17_Decree_Schema/decree_base.schema.json`
- **Gerador**: `Project_Documentations/17_Decree_Schema/generate_all_decrees.py`
- **Loader MongoDB**: `Project_Documentations/17_Decree_Schema/load_all_decrees_to_mongo.py`
