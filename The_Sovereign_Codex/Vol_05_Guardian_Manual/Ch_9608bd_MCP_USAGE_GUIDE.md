---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_9608bd_MCP_USAGE_GUIDE"
original_path: "Project_Documentations/09_Guides/MCP_USAGE_GUIDE.md"
migration_date: "2026-01-31"
---

# Mcp Usage Guide

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/MCP_USAGE_GUIDE.md`*

---

# 🚀 Guardian Agent MCP Server - Guia de Uso Completo

**Versão**: 3.5.5 - AI Agent Fase 3 Completa
**Status**: ✅ **PRONTO PARA USO**
**Última Atualização**: Janeiro 2025

---

## 📋 **Pré-requisitos para Usar o MCP**

### ✅ **1. Sistema Operacional**
- **Containers**: Guardian Agent API Gateway rodando
- **API**: Respondendo em `http://localhost:8000`
- **Autenticação**: API Keys configuradas

### ✅ **2. Verificação do Status**

```bash
# 1. Verificar se a API está funcionando
curl http://localhost:8000/health

# Resposta esperada:
# {"status":"healthy","version":"3.5.0","service":"guardian-agent-api-gateway"}

# 2. Verificar containers
podman ps | grep guardian

# Containers necessários:
# - guardian-api-gateway-updated (Up)
# - guardian-redis (Up)
# - guardian-celery-worker (Up)
# - guardian-flower (Up)

# 3. Teste rápido do MCP
poetry run python examples/mcp_client_test.py

# Resposta esperada:
# ✅ Health Status: healthy
# ✅ API Guardian: healthy
# ✅ All tests passing
```

### ✅ **3. API Keys Disponíveis**

```bash
# API Keys de desenvolvimento configuradas:
# - local-api-key-1 (permissões completas)
# - local-api-key-2 (permissões completas)
```

---

## 🚀 **Passos para Usar o MCP**

### **Passo 1: Configurar Ambiente**

```bash
# 1. Navegar para o diretório do projeto
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise

# 2. Ativar ambiente virtual (se necessário)
source .venv/bin/activate

# 3. Verificar dependências
poetry install
```

### **Passo 2: Testar MCP Server**

```bash
# Teste básico da Fase 1
poetry run python examples/mcp_client_test.py

# Teste específico de uma ferramenta
poetry run python examples/mcp_client_test.py --tool compliance
poetry run python examples/mcp_client_test.py --tool findings

# Teste da Fase 3 (recursos avançados)
poetry run python examples/mcp_client_test.py --fase3
```

### **Passo 3: Usar MCP Programaticamente**

```python
import asyncio
from mcp import GuardianAgentMCPServer, MCPConfig

async def main():
    # Configuração
    config = MCPConfig(
        guardian_api_url="http://localhost:8000/v1",
        guardian_api_key="local-api-key-1"
    )

    async with GuardianAgentMCPServer(config) as mcp_server:

        # 1. Health Check
        health = await mcp_server.health_check()
        print(f"Status: {health['status']}")

        # 2. Compliance Summary
        compliance = await mcp_server.get_compliance_summary(
            account_id="846547320482",
            framework="cis"
        )
        print(f"Compliance Score: {compliance['overall_score']}")

        # 3. Critical Findings
        findings = await mcp_server.get_findings(
            account_id="846547320482",
            severity="CRITICAL",
            limit=10
        )
        print(f"Critical Findings: {len(findings['findings'])}")

        # 4. AWS Scan
        scan = await mcp_server.scan_aws_resources(
            account_id="846547320482",
            services=["ec2", "s3"]
        )
        print(f"Scan Status: {scan['status']}")

# Executar
asyncio.run(main())
```

---

## 🛠️ **9 Tools MCP Disponíveis**

### **Fase 1 - Tools Principais**

#### **1. `scan_aws_resources`**
```python
scan = await mcp_server.scan_aws_resources(
    account_id="846547320482",
    services=["ec2", "s3", "iam"],
    scan_type="full_discovery"  # ou "focused", "compliance_check"
)
```

#### **2. `get_compliance_summary`**
```python
compliance = await mcp_server.get_compliance_summary(
    account_id="846547320482",
    framework="cis"  # ou "soc2", "pci-dss", "multi"
)
```

#### **3. `get_findings`**
```python
findings = await mcp_server.get_findings(
    account_id="846547320482",
    severity="CRITICAL",  # ou "HIGH", "MEDIUM", "LOW"
    service="ec2",  # opcional
    limit=50
)
```

### **Fase 2 - Tools Avançados**

#### **4. `analyze_resource`**
```python
analysis = await mcp_server.analyze_resource(
    service="ec2",
    resource_type="instance",
    resource_id="i-1234567890abcdef0",
    force_live_scan=False
)
```

#### **5. `generate_report`**
```python
report = await mcp_server.generate_report(
    account_id="846547320482",
    report_type="pdf",  # ou "excel", "csv", "json"
    compliance_framework="cis"
)
```

#### **6. `get_account_state`**
```python
state = await mcp_server.get_account_state(
    account_id="846547320482",
    latest_only=True,
    service="ec2"  # opcional
)
```

### **Fase 3 - Recursos Avançados**

#### **7. `get_compliance_summary_with_context`**
```python
compliance_context = await mcp_server.get_compliance_summary_with_context(
    account_id="846547320482",
    framework="cis",
    query_context="I need an executive overview of our compliance status"
)
```

#### **8. `get_findings_with_context`**
```python
findings_context = await mcp_server.get_findings_with_context(
    account_id="846547320482",
    query_context="What are the most critical security issues I need to fix immediately?",
    severity="CRITICAL"
)
```

#### **9. `analyze_multiple_resources`**
```python
batch_analysis = await mcp_server.analyze_multiple_resources(
    account_id="846547320482",
    resources=[
        {"service": "ec2", "resource_type": "instance", "resource_id": "i-12345"},
        {"service": "s3", "resource_type": "bucket", "resource_id": "my-bucket"}
    ]
)
```

---

## 🧠 **Recursos Avançados (Fase 3)**

### **Context Awareness**
O MCP detecta automaticamente o contexto da consulta e adapta a resposta:

```python
# Contexto Executivo
executive_summary = await mcp_server.get_compliance_summary_with_context(
    account_id="846547320482",
    framework="cis",
    query_context="Board meeting tomorrow, need high-level compliance overview"
)

# Contexto Técnico
technical_details = await mcp_server.get_findings_with_context(
    account_id="846547320482",
    query_context="I'm a security engineer, show me detailed technical findings with remediation steps"
)
```

### **Cache Inteligente**
- **TTL Hierárquico**: HIGH (3x), MEDIUM (1x), LOW (1/3x)
- **LRU + Prioridade**: Eviction baseada em uso e prioridade
- **Estatísticas**: Hit rate, distribuição por prioridade

### **Batch Operations**
- **Agrupamento Inteligente**: Operações similares agrupadas
- **Execução Paralela**: Controle de concorrência
- **Timeout Protection**: Proteção contra operações longas

---

## 🔧 **Configuração Avançada**

### **MCPConfig Personalizada**

```python
from mcp.config import MCPConfig

config = MCPConfig(
    # API Guardian
    guardian_api_url="http://localhost:8000/v1",
    guardian_api_key="local-api-key-1",

    # Cache
    cache_ttl_minutes=30,
    cache_max_size=2000,

    # Rate Limiting
    max_concurrent_requests=20,
    request_timeout_seconds=60,

    # Sumarização
    max_findings_unsimplified=100,
    max_response_size_kb=200,

    # Fase 3 - Recursos Avançados
    max_response_items=100,
    batch_max_concurrent=15,
    batch_timeout_seconds=45,
    enable_context_awareness=True
)
```

---

## 📊 **Monitoramento e Health Checks**

### **Health Check Completo**

```python
health = await mcp_server.health_check()

# Resposta:
{
    "status": "healthy",
    "components": {
        "api_guardian": "healthy",
        "cache": "healthy",
        "summarizer": "healthy",
        "batch_manager": "healthy"
    },
    "cache_stats": {
        "cache_size": 45,
        "max_size": 1000,
        "hits": 120,
        "misses": 30,
        "hit_rate_percent": 80.0
    },
    "fase3_features": {
        "hierarchy_enabled": True,
        "summarizer_context_aware": True,
        "batch_manager_ready": True
    }
}
```

### **Estatísticas de Cache**

```python
cache_stats = await mcp_server.get_cache_stats()

# Resposta:
{
    "cache_size": 45,
    "max_size": 1000,
    "hits": 120,
    "misses": 30,
    "evictions": 5,
    "hit_rate_percent": 80.0,
    "priority_distribution": {
        "high": 20,
        "medium": 15,
        "low": 10
    },
    "average_age_seconds": 180
}
```

---

## 🚨 **Troubleshooting**

### **Problemas Comuns**

#### **1. "Not authenticated"**
```bash
# Verificar API key
curl -H "Authorization: Bearer local-api-key-1" http://localhost:8000/health

# Verificar configuração
echo $API_KEYS
```

#### **2. "API Guardian: unhealthy"**
```bash
# Verificar se a API está rodando
curl http://localhost:8000/health

# Verificar containers
podman ps | grep guardian-api-gateway
```

#### **3. "404 Not Found" ou "307 Redirect"**
```bash
# Verificar endpoints disponíveis
curl http://localhost:8000/openapi.json | jq '.paths | keys'

# Testar endpoints específicos
curl -H "Authorization: Bearer local-api-key-1" "http://localhost:8000/v1/findings/?account_id=846547320482&limit=5"
```

#### **4. "422 Unprocessable Entity" (Scans)**
```bash
# Verificar estrutura do endpoint de scans
curl -s http://localhost:8000/openapi.json | jq '.components.schemas.ScanRequest'

# Testar scan com campos obrigatórios
curl -H "Authorization: Bearer local-api-key-1" -X POST http://localhost:8000/v1/scans/ \
  -H "Content-Type: application/json" \
  -d '{"account_id": "846547320482", "services": ["ec2"], "regions": ["us-east-1"]}'
```

### **Logs de Debug**

```python
import logging

# Habilitar logs detalhados
logging.basicConfig(level=logging.DEBUG)

# Ou apenas para o MCP
logging.getLogger('mcp').setLevel(logging.DEBUG)
```

---

## 🎯 **Exemplos Práticos**

### **Exemplo 1: Análise Completa de Conta**

```python
async def analyze_account_complete(account_id: str):
    async with GuardianAgentMCPServer(MCPConfig()) as mcp_server:

        # 1. Health Check
        health = await mcp_server.health_check()
        if health['status'] != 'healthy':
            raise Exception("MCP Server not healthy")

        # 2. Compliance Overview
        compliance = await mcp_server.get_compliance_summary(
            account_id=account_id,
            framework="multi"
        )

        # 3. Critical Issues
        critical_findings = await mcp_server.get_findings(
            account_id=account_id,
            severity="CRITICAL",
            limit=20
        )

        # 4. Generate Report
        report = await mcp_server.generate_report(
            account_id=account_id,
            report_type="pdf",
            compliance_framework="cis"
        )

        return {
            "compliance_score": compliance['overall_score'],
            "critical_issues": len(critical_findings['findings']),
            "report_url": report.get('download_url')
        }
```

### **Exemplo 2: Monitoramento Contínuo**

```python
async def continuous_monitoring(account_id: str, interval_minutes: int = 30):
    import asyncio

    while True:
        try:
            async with GuardianAgentMCPServer(MCPConfig()) as mcp_server:

                # Context-aware analysis
                analysis = await mcp_server.get_compliance_summary_with_context(
                    account_id=account_id,
                    framework="cis",
                    query_context="Continuous monitoring check - any new critical issues?"
                )

                if analysis['critical_issues'] > 0:
                    print(f"🚨 ALERT: {analysis['critical_issues']} critical issues found!")

                    # Get detailed findings
                    findings = await mcp_server.get_findings_with_context(
                        account_id=account_id,
                        query_context="Show me the critical issues that need immediate attention",
                        severity="CRITICAL"
                    )

                    for finding in findings['findings']:
                        print(f"  - {finding['title']}: {finding['description']}")

        except Exception as e:
            print(f"Error in monitoring: {e}")

        await asyncio.sleep(interval_minutes * 60)
```

---

## ✅ **Status de Disponibilidade**

| Componente | Status | Versão | Observações |
|------------|--------|--------|-------------|
| **MCP Server Core** | ✅ Funcionando | 3.5.5 | Todas as 3 fases implementadas |
| **API Guardian** | ✅ Funcionando | 3.5.0 | Autenticação configurada |
| **Cache Inteligente** | ✅ Funcionando | 3.5.5 | TTL hierárquico ativo |
| **Response Summarizer** | ✅ Funcionando | 3.5.5 | Context awareness ativo |
| **Batch Operations** | ✅ Funcionando | 3.5.5 | Processamento paralelo |
| **9 Tools MCP** | ✅ Funcionando | 3.5.5 | Todos os tools disponíveis |

---

## 🎉 **Conclusão**

O **Guardian Agent MCP Server** está **100% funcional** e pronto para uso!

### **Recursos Disponíveis:**
- ✅ **9 Tools MCP** completos (Fases 1, 2, 3)
- ✅ **Context Awareness** para respostas inteligentes
- ✅ **Cache Inteligente** com TTL hierárquico
- ✅ **Batch Operations** para processamento paralelo
- ✅ **Health Checks** e monitoramento completo
- ✅ **Autenticação** via API Keys configurada

### **Próximos Passos:**
1. **Teste básico**: `poetry run python examples/mcp_client_test.py`
2. **Integração**: Use o código de exemplo para integrar com seus LLMs
3. **Personalização**: Configure `MCPConfig` conforme suas necessidades
4. **Monitoramento**: Implemente health checks contínuos

**🚀 O MCP está pronto para revolucionar sua análise de compliance AWS!**
