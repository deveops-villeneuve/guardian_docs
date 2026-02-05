---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_aaf2bf_MCP_ARCHITECTURE_GUIDE"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ai_agent/MCP_ARCHITECTURE_GUIDE.md"
migration_date: "2026-01-31"
---

# Mcp Architecture Guide

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ai_agent/MCP_ARCHITECTURE_GUIDE.md`*

---

# 🏗️ Guardian Agent MCP - Architecture Guide

**Versão**: 3.5.3
**Status**: ✅ Implementação Completa - Todas as 3 Fases
**Data**: Janeiro 2025

---

## 📋 Sumário Executivo

O **Guardian Agent MCP (Model Context Protocol)** é uma implementação completa que permite que LLMs (Large Language Models) interajam diretamente com a infraestrutura de compliance e segurança AWS do Guardian Agent Enterprise.

### 🎯 **Objetivo Principal**
Prover uma interface padronizada para LLMs acessarem dados de compliance AWS, executarem scans, analisarem recursos e gerarem relatórios de forma conversacional e inteligente.

### ✅ **Status da Implementação**
- **Fase 1**: ✅ MCP Server Core + 3 Tools principais
- **Fase 2**: ✅ Tools avançados + Relatórios
- **Fase 3**: ✅ Otimizações + Context Awareness

---

## 🏛️ Arquitetura do Sistema

### **Visão Geral da Arquitetura**

```mermaid
graph TB
    subgraph "LLM Client Layer"
        A[Claude/ChatGPT/Local LLM]
    end

    subgraph "MCP Protocol Layer"
        B[MCP Server]
        C[MCP Tools]
        D[MCP Utils]
    end

    subgraph "Guardian Enterprise API Layer"
        E[FastAPI Gateway]
        F[Celery Workers]
        G[Redis Queue]
    end

    subgraph "Data Layer"
        H[MongoDB]
        I[AWS Services]
        J[Compliance Engine]
    end

    A -->|MCP Protocol| B
    B --> C
    C --> D
    C -->|HTTP/REST| E
    E --> F
    E --> G
    F --> H
    F --> I
    H --> J

    style A fill:#e1f5fe
    style B fill:#f3e5f5
    style E fill:#e8f5e8
    style H fill:#fff3e0
```

### **Componentes Principais (Refatorados)**

#### 1. **MCP Server Core**
- **`mcp/server.py`**: Entry point (HTTP/Demo).
- **`mcp/core_server.py`**: Lógica central e orquestração.
- **`mcp/http_app.py`**: Aplicação FastAPI.
- **Responsabilidade**: Gerenciamento de conexões, roteamento e ciclo de vida.

#### 2. **Lógica de Negócios** (`mcp/logic/`)
- **`advanced.py`**: Implementação de funcionalidades avançadas (Batch, Context Awareness).
- **`health.py`**: Verificação de saúde e diagnósticos.

#### 3. **MCP Tools** (`mcp/tools/`)
- **`scan_aws_resources`**, **`get_compliance_summary`**, **`get_findings`**
- **`analyze_resource`**, **`generate_report`**, **`get_account_state`**
- **Suporte**: `mcp/tools/helpers/` para funções auxiliares.

#### 4. **MCP Utils** (`mcp/utils/`)
- **`client.py`**: Cliente HTTP GuardianAPI.
- **`cache.py`**: `IntelligentCache` com suporte hierárquico.
- **`summarization/`**: Package para `ResponseSummarizer` e estratégias.
- **`batch/`**: Package para `BatchOperationManager` e otimizadores.

#### 5. **Configuration** (`mcp/config.py`)
- **MCPConfig**: Configuração centralizada (Pydantic).

---

## 🛠️ Tools Detalhados

### **Fase 1 - Tools Principais**

#### 1. `scan_aws_resources`
```python
async def scan_aws_resources(
    api_client: GuardianAPIClient,
    account_id: str,
    services: List[str],
    scan_type: str = "full_discovery"
) -> Dict[str, Any]
```

**Funcionalidade**: Executa scans AWS completos ou focados
**Endpoints**: `POST /v1/scans/`
**Cache**: TTL HIGH (1 hora)

#### 2. `get_compliance_summary`
```python
async def get_compliance_summary(
    api_client: GuardianAPIClient,
    account_id: str,
    framework: str = "multi"
) -> Dict[str, Any]
```

**Funcionalidade**: Obtém scores de compliance estruturados
**Endpoints**: `GET /v1/compliance/summary`
**Cache**: TTL MEDIUM (30 minutos)

#### 3. `get_findings`
```python
async def get_findings(
    api_client: GuardianAPIClient,
    account_id: str,
    severity: Optional[str] = None,
    service: Optional[str] = None,
    limit: int = 100
) -> Dict[str, Any]
```

**Funcionalidade**: Consulta findings com filtros avançados
**Endpoints**: `GET /v1/findings/`
**Cache**: TTL LOW (15 minutos)

### **Fase 2 - Tools Avançados**

#### 4. `analyze_resource`
```python
async def analyze_resource(
    api_client: GuardianAPIClient,
    service: str,
    resource_type: str,
    resource_id: str,
    force_live_scan: bool = False
) -> Dict[str, Any]
```

**Funcionalidade**: Análise detalhada de recursos específicos
**Endpoints**: `GET /v1/resources/aws/{service}/{resource_type}/{resource_id}`
**Cache**: TTL MEDIUM com invalidação smart

#### 5. `generate_report`
```python
async def generate_report(
    api_client: GuardianAPIClient,
    account_id: str,
    report_type: str = "pdf",
    framework: Optional[str] = None
) -> Dict[str, Any]
```

**Funcionalidade**: Geração de relatórios PDF/Excel/CSV
**Endpoints**: `GET /v1/reports/compliance-summary`
**Cache**: TTL HIGH para templates

#### 6. `get_account_state`
```python
async def get_account_state(
    api_client: GuardianAPIClient,
    account_id: str,
    service: Optional[str] = None,
    region: Optional[str] = None,
    latest_only: bool = True
) -> Dict[str, Any]
```

**Funcionalidade**: Estado completo da conta AWS
**Endpoints**: `GET /v1/account/{account_id}/state`
**Cache**: TTL HIGH com contexto awareness

### **Fase 3 - Otimizações Avançadas**

#### 7. `get_compliance_summary_with_context`
- **Context Detection**: Detecta automaticamente o tipo de consulta
- **Adaptive Response**: Ajusta resposta baseada no contexto
- **Intelligent Summarization**: Sumarização hierárquica

#### 8. `get_findings_with_context`
- **Query Analysis**: Analisa intent da consulta
- **Smart Filtering**: Filtros automáticos baseados em contexto
- **Priority Ordering**: Ordenação por relevância

#### 9. `analyze_multiple_resources`
- **Batch Operations**: Análise paralela de múltiplos recursos
- **Smart Grouping**: Agrupamento inteligente por serviço/parâmetros
- **Progress Tracking**: Acompanhamento de progresso

---

## ⚡ Sistema de Cache Inteligente

### **IntelligentCache** (`mcp/utils/cache.py`)

#### **Características Principais**
- **TTL Hierárquico**: HIGH (1h), MEDIUM (30m), LOW (15m)
- **LRU Eviction**: Baseado em prioridade e frequência de acesso
- **Statistics**: Métricas detalhadas de performance
- **Size Management**: Controle automático de tamanho

#### **Cache Keys Estruturadas**
```
compliance:{account_id}:{framework}  # TTL: MEDIUM
findings:{account_id}:{severity}:{service}  # TTL: LOW
scans:{account_id}:{services_hash}  # TTL: HIGH
resources:{service}:{resource_type}:{resource_id}  # TTL: MEDIUM
```

#### **Estatísticas de Cache**
```python
{
    "hits": 1250,
    "misses": 180,
    "hit_rate": 0.874,
    "evictions": 45,
    "size_bytes": 2560000,
    "ttl_distribution": {
        "HIGH": 1200,
        "MEDIUM": 800,
        "LOW": 400
    }
}
```

---

## 🧠 Response Summarizer

### **Context Detection Automático**

O `ResponseSummarizer` detecta automaticamente o tipo de consulta e adapta a resposta:

#### **Tipos de Contexto Detectados**
1. **Executive**: Consultas de alto nível para executivos
2. **Detailed**: Consultas técnicas detalhadas
3. **Critical**: Foco em problemas críticos
4. **Compliance**: Foco em compliance e regulamentações

#### **Sumarização Hierárquica**
```python
{
    "executive_summary": "...",
    "detailed_findings": "...",
    "critical_issues": "...",
    "compliance_status": "...",
    "recommendations": "..."
}
```

---

## 🔧 Configuração e Deploy

### **Variáveis de Ambiente Principais**

```bash
# Guardian API Configuration
GUARDIAN_API_URL=http://localhost:8000
GUARDIAN_API_KEY=your_api_key_here

# MCP Server Configuration
MCP_MAX_RESPONSE_ITEMS=100
MCP_BATCH_MAX_CONCURRENT=10
MCP_BATCH_TIMEOUT_SECONDS=30
MCP_ENABLE_CONTEXT_AWARENESS=true
MCP_CACHE_MAX_SIZE=100000000

# Cache Configuration
MCP_CACHE_TTL_HIGH=3600
MCP_CACHE_TTL_MEDIUM=1800
MCP_CACHE_TTL_LOW=900
```

### **Arquivo de Configuração** (`mcp/config.py`)

```python
@dataclass
class MCPConfig:
    # Guardian API
    guardian_api_url: str = "http://localhost:8000"
    guardian_api_key: str = ""

    # MCP Server
    max_response_items: int = 100
    batch_max_concurrent: int = 10
    batch_timeout_seconds: int = 30
    enable_context_awareness: bool = True

    # Cache
    cache_max_size: int = 100_000_000
    cache_ttl_high: int = 3600
    cache_ttl_medium: int = 1800
    cache_ttl_low: int = 900
```

---

## 📊 Performance e Monitoramento

### **Métricas Principais**
- **Response Time**: Latência média por tool
- **Cache Hit Rate**: Taxa de acerto do cache
- **Error Rate**: Taxa de erro por endpoint
- **Throughput**: Requests por segundo

### **Health Check** (`mcp/server.py`)
```python
async def health_check(self) -> Dict[str, Any]:
    return {
        "status": "healthy",
        "api_connectivity": True,
        "cache_stats": self.cache.get_stats(),
        "tools_available": len(self.available_tools()),
        "uptime": self.get_uptime()
    }
```

---

## 🔒 Segurança e Autenticação

### **Autenticação com Guardian API**
- **API Key**: Autenticação via header `Authorization: Bearer {api_key}`
- **JWT**: Suporte a tokens JWT para sessões
- **Rate Limiting**: Controle automático de rate limiting

### **Autorização por Tool**
Cada tool possui controles de acesso granular baseados em:
- **Account IDs**: Controle por conta AWS
- **Services**: Limitação por serviços AWS
- **Scopes**: Controle granular por funcionalidade

---

## 🚀 Próximos Passos

### **Melhorias Planejadas**
1. **Persistent Cache**: Cache persistente em Redis/Disk
2. **Metrics Collection**: Integração com Prometheus/Grafana
3. **Auto-scaling**: Auto-scaling baseado em carga
4. **Multi-tenancy**: Suporte a múltiplos tenants

### **Expansão de Tools**
1. **Cost Analysis**: Análise de custos AWS
2. **Security Recommendations**: Recomendações automáticas
3. **Compliance Automation**: Automação de correções
4. **Integration Tools**: Integração com SIEM/SOAR

---

## 📚 Referências

- **MCP Specification**: [Model Context Protocol](https://modelcontextprotocol.io/)
- **Guardian API Docs**: `API_README.md`
- **Implementation Guide**: `MCP_IMPLEMENTATION_PHASES.md`
- **Viability Analysis**: `MCP_VIABILITY_ANALYSIS.md`
