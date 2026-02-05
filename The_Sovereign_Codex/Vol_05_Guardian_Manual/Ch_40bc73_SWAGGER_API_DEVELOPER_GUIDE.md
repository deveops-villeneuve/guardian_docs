---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_40bc73_SWAGGER_API_DEVELOPER_GUIDE"
original_path: "Project_Documentations/09_Guides/SWAGGER_API_DEVELOPER_GUIDE.md"
migration_date: "2026-01-31"
---

# Swagger Api Developer Guide

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/SWAGGER_API_DEVELOPER_GUIDE.md`*

---

# 📚 Guardian Agent Enterprise API - Guia do Swagger para Desenvolvedores

**Versão**: 3.5.2 - **Arquitetura Escalável + Separação de Serviços**
**Status**: Production Ready + Escalável
**Última Atualização**: Janeiro 2025 - **v3.5.2 RELEASE**

---

## 🎯 Visão Geral

Este guia é específico para **desenvolvedores** que precisam integrar com a API do Guardian Agent Enterprise. Aqui você encontrará todas as informações sobre a documentação Swagger/OpenAPI e como utilizá-la efetivamente.

### 📋 O que temos disponível

✅ **Documentação Swagger Completa** - 904 linhas de especificação OpenAPI 3.0.3
✅ **Interface Interativa** - Swagger UI automática via FastAPI
✅ **Especificação OpenAPI** - Arquivo YAML completo para geração de SDKs
✅ **Exemplos de Request/Response** - Para todos os endpoints
✅ **Autenticação Documentada** - JWT + API Keys com exemplos

---

## 🚀 Como Acessar a Documentação Swagger

### 🔗 **URLs de Acesso**

```bash
# Local Development
http://localhost:8000/docs           # Swagger UI interativo
http://localhost:8000/redoc          # ReDoc (documentação alternativa)
http://localhost:8000/openapi.json   # Especificação OpenAPI raw

# Production (após deploy no ECS)
https://your-alb-dns-name/docs       # Swagger UI
https://your-alb-dns-name/openapi.json # OpenAPI spec
```

### 🏃 **Executando Localmente**

#### **Opção 1: Poetry (Desenvolvimento)**
```bash
# 1. Instalar dependências
poetry install

# 2. Configurar variáveis
export SECRET_KEY="your-secret-key"
export REDIS_URL="redis://localhost:6379"

# 3. Executar API
poetry run uvicorn api.gateway.main:app --host 0.0.0.0 --port 8000 --reload

# 4. Acessar Swagger
open http://localhost:8000/docs
```

#### **Opção 2: Arquitetura Escalável (NOVO v3.5.2)**
```bash
# 1. Executar teste da arquitetura escalável
./scripts/test-scalable-architecture.sh

# 2. Testes completos de serviços
./scripts/test-services.sh

# 3. Acessar APIs escaláveis
open http://localhost:8001/docs  # API Gateway 1
open http://localhost:8002/docs  # API Gateway 2
```

#### **Opção 3: Podman Containers**
```bash
# 1. Stack completa via Docker Compose
podman-compose -f docker-compose.podman.yml up -d

# 2. Ou containers individuais
podman start aws-scanner-redis  # Redis (base)
podman run -d --name guardian-api \
  -p 8000:8000 \
  -e REDIS_URL=redis://host.containers.internal:6379/0 \
  api_guardian_agent_enterprise:latest \
  uvicorn api.gateway.main:app --host 0.0.0.0 --port 8000

# 3. Monitorar com Flower
export FLOWER_UNAUTHENTICATED_API=1
poetry run celery -A api.gateway.tasks.scan_tasks flower --port=5555
# Dashboard: http://localhost:5555

# 4. Acessar Swagger
open http://localhost:8000/docs
```

---

## 📖 Estrutura da Documentação Swagger

### 🏷️ **Tags Organizadas**

A API está organizada em **5 categorias principais**:

| Tag | Descrição | Endpoints |
|-----|-----------|-----------|
| **Scans** | Gerenciamento de varreduras assíncronas | `POST /v1/scans`, `GET /v1/scans/{job_id}` |
| **Resources** | Análise síncrona de recursos específicos | `GET /v1/resources/aws/{service}/{type}/{id}` |
| **Findings** | Consulta de findings e intelligence | `GET /v1/findings`, `GET /v1/findings/{id}` |
| **Reports** | Relatórios de compliance e resumos | `GET /v1/reports/compliance-summary`, `GET /v1/reports/download/{type}` |
| **Compliance** | Scores e sumários de compliance | `GET /v1/compliance/summary`, `GET /v1/compliance/scores` |

### 🔐 **Autenticação e Autorização Granular**

A API suporta **2 métodos de autenticação** + **sistema de autorização granular** documentado no Swagger:

#### **1. Bearer Token (JWT)**
```bash
# No Swagger UI, clique em "Authorize" e insira:
Authorization: Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...
```

#### **2. API Key**
```bash
# Header personalizado
X-API-Key: your-api-key-here
```

#### **3. Autorização Granular (NOVO - 100% Enterprise)**
```bash
# Sistema de Roles e Scopes implementado:
Roles: Admin, Auditor, CI/CD, Viewer
Scopes: scan:start, scan:view, scan:cancel, findings:view,
        compliance:view, reports:generate, resources:analyze

# Endpoints protegidos com scopes específicos:
POST /v1/scans     → requires 'scan:start' scope
GET /v1/scans/{id} → requires 'scan:view' scope
DELETE /v1/scans   → requires 'scan:cancel' scope
GET /v1/findings   → requires 'findings:view' scope
GET /v1/compliance → requires 'compliance:view' scope
GET /v1/reports    → requires 'reports:generate' scope
GET /v1/resources  → requires 'resources:analyze' scope
```

---

## 🛠️ Endpoints Principais para Desenvolvedores

### 🔍 **1. Varreduras Assíncronas (`/v1/scans`)**

#### **Iniciar Varredura**
```bash
POST /v1/scans
Content-Type: application/json
Authorization: Bearer {token}

{
  "account_id": "123456789012",
  "services": ["ec2", "s3", "iam"],
  "regions": ["us-east-1"],
  "scan_type": "full_discovery",
  "compliance_framework": "cis"
}
```

**Resposta**:
```json
{
  "job_id": "scan-a1b2c3d4e5f6",
  "status": "QUEUED",
  "message": "Scan job queued for account 123456789012",
  "estimated_duration": "15-25 minutes",
  "_links": {
    "status": "/v1/scans/scan-a1b2c3d4e5f6",
    "cancel": "/v1/scans/scan-a1b2c3d4e5f6/cancel"
  }
}
```

#### **Verificar Status**
```bash
GET /v1/scans/{job_id}
Authorization: Bearer {token}
```

### ⚡ **2. Análise Síncrona (`/v1/resources`)** ⭐ **100% Enterprise Ready**

**Características**:
- ⏱️ **< 5 segundos** garantido para **TODOS os 17 scanners**
- 🔄 **Cache inteligente** para dados recentes (< 1 segundo)
- 🎯 **Otimizado** para CI/CD com análise completa
- 🔐 **Autorização**: Requer `resources:analyze` scope

```bash
GET /v1/resources/aws/ec2/instance/i-0123abcd
Authorization: Bearer {token}
```

**Resposta**:
```json
{
  "resource_id": "i-0123abcd",
  "service": "ec2",
  "resource_type": "instance",
  "compliance_score": 85,
  "status": "COMPLIANT",
  "findings": [
    {
      "finding_id": "find-a1b2c3",
      "title": "EBS Encryption Enabled",
      "severity": "INFO",
      "status": "RESOLVED"
    }
  ],
  "last_scan": "2025-01-19T10:30:00Z",
  "data_source": "cache"
}
```

### 🔎 **3. Consulta de Findings (`/v1/findings`)**

**Filtros Disponíveis**:
```bash
GET /v1/findings?service=ec2&severity=HIGH&region=us-east-1&account_id=123456789012
Authorization: Bearer {token}
```

**Parâmetros**:
- `service`: ec2, s3, iam, lambda, rds, kms, cloudtrail, etc.
- `severity`: CRITICAL, HIGH, MEDIUM, LOW, INFO
- `region`: us-east-1, us-west-2, sa-east-1, etc.
- `compliance_framework`: cis, soc2, pci-dss, multi
- `limit`: 10-100 (padrão: 20)
- `offset`: 0+ (padrão: 0)

### 📊 **4. Compliance (`/v1/compliance`)** ⭐ **100% Real Data Integration**

**NOVO**: Dados reais do ComplianceCalculator integrado

#### **Sumário de Compliance**
```bash
GET /v1/compliance/summary?account_id=123456789012&framework=cis
Authorization: Bearer {token}
# Requires: 'compliance:view' scope
```

#### **Scores por Serviço**
```bash
GET /v1/compliance/scores?service=ec2&region=us-east-1
Authorization: Bearer {token}
# Requires: 'compliance:view' scope
# Real-time: MongoDB aggregation + ComplianceCalculator
```

### 📄 **5. Relatórios (`/v1/reports`)** ⭐ **100% Real Data Integration**

**NOVO**: Relatórios com dados reais do ComplianceCalculator

#### **Relatório de Compliance**
```bash
GET /v1/reports/compliance-summary?account_id=123456789012&format=json
Authorization: Bearer {token}
# Requires: 'reports:generate' scope
```

**Formatos Suportados**: `json`, `pdf`, `excel`, `csv`

---

## 🔧 Geração de SDKs

### 📁 **Especificação OpenAPI Completa**

```bash
# Baixar especificação
curl -o guardian-agent-api.yaml http://localhost:8000/openapi.json

# Ou usar o arquivo estático
cp guardian-agent-api-spec.yaml /path/to/your/project/
```

### 🛠️ **Gerando SDKs Automáticos**

#### **Python**
```bash
# Instalar OpenAPI Generator
npm install -g @openapitools/openapi-generator-cli

# Gerar SDK Python
openapi-generator-cli generate \
  -i guardian-agent-api-spec.yaml \
  -g python \
  -o ./guardian-agent-python-sdk \
  --additional-properties=packageName=guardian_agent_sdk,projectName=GuardianAgentSDK
```

#### **JavaScript/TypeScript**
```bash
# Gerar SDK JavaScript
openapi-generator-cli generate \
  -i guardian-agent-api-spec.yaml \
  -g javascript \
  -o ./guardian-agent-js-sdk
```

#### **Go**
```bash
# Gerar SDK Go
openapi-generator-cli generate \
  -i guardian-agent-api-spec.yaml \
  -g go \
  -o ./guardian-agent-go-sdk
```

### 🐍 **Exemplo de Uso com SDK Python**

```python
import guardian_agent_sdk
from guardian_agent_sdk.api import scans_api
from guardian_agent_sdk.model.scan_request import ScanRequest

# Configurar SDK
configuration = guardian_agent_sdk.Configuration(
    host="http://localhost:8000/v1"
)
configuration.api_key['Authorization'] = 'Bearer your-jwt-token'

# Criar client
api_client = guardian_agent_sdk.ApiClient(configuration)
api_instance = scans_api.ScansApi(api_client)

# Fazer requisição
scan_request = ScanRequest(
    account_id="123456789012",
    services=["ec2", "s3"],
    regions=["us-east-1"],
    scan_type="full_discovery",
    compliance_framework="cis"
)

try:
    api_response = api_instance.start_scan(scan_request)
    print(f"Job ID: {api_response.job_id}")
except Exception as e:
    print(f"Error: {e}")
```

---

## 🧪 Testando a API no Swagger UI

### 1️⃣ **Autenticação no Swagger UI**

```bash
# 1. Acesse http://localhost:8000/docs
# 2. Clique no botão "Authorize" (🔒)
# 3. Insira seu token:
   Authorization: Bearer your-jwt-token
# 4. Clique "Authorize"
```

### 2️⃣ **Testando Endpoints**

```bash
# 1. Expanda um endpoint (ex: POST /v1/scans)
# 2. Clique "Try it out"
# 3. Preencha os parâmetros no editor JSON
# 4. Clique "Execute"
# 5. Veja a resposta em tempo real
```

### 3️⃣ **Exemplos Pré-configurados**

Todos os endpoints têm **exemplos pré-configurados** que você pode usar diretamente:

- ✅ **Varredura EC2**: Exemplo completo com EC2
- ✅ **Auditoria Full**: Exemplo com múltiplos serviços
- ✅ **Filtros**: Exemplos para findings com filtros
- ✅ **Compliance**: Exemplos para diferentes frameworks

---

## 📋 Schemas Importantes

### 📊 **Principais Modelos de Dados**

#### **ScanRequest**
```json
{
  "account_id": "string (required)",
  "services": ["ec2", "s3", "iam"],
  "regions": ["us-east-1"],
  "scan_type": "full_discovery | compliance_audit",
  "compliance_framework": "cis | soc2 | pci_dss | multi"
}
```

#### **FindingDetails**
```json
{
  "finding_id": "string",
  "title": "string",
  "severity": "CRITICAL | HIGH | MEDIUM | LOW | INFO",
  "status": "OPEN | RESOLVED | SUPPRESSED",
  "service": "ec2",
  "resource_id": "i-0123abcd",
  "intelligence": {
    "description": "Detailed description",
    "impact": "What this means",
    "remediation": "How to fix",
    "references": ["CIS-2.1", "PCI-3.1"]
  }
}
```

#### **ComplianceSummary**
```json
{
  "account_id": "123456789012",
  "overall_compliance_score": 78,
  "framework": "cis",
  "summary": {
    "total_resources": 4120,
    "compliant_resources": 3214,
    "critical_findings": 2
  },
  "by_service": {
    "ec2": { "score": 85, "findings": 12 }
  }
}
```

---

## ⚠️ Códigos de Erro

### 🔴 **Códigos HTTP e Significados**

| Código | Significado | Ação Recomendada |
|--------|-------------|------------------|
| `400` | Bad Request | Verificar formato dos dados enviados |
| `401` | Unauthorized | Verificar token JWT ou API Key |
| `403` | Forbidden | Falta scope necessário para o endpoint (Granular Authorization) |
| `404` | Not Found | Recurso não encontrado |
| `429` | Too Many Requests | Rate limit excedido - aguardar |
| `500` | Internal Server Error | Erro interno - reportar |

### 📝 **Formato de Erro**

#### **Erro de Validação**
```json
{
  "error": "VALIDATION_ERROR",
  "message": "Invalid account_id format",
  "details": {
    "field": "account_id",
    "expected": "12-digit AWS account ID"
  },
  "timestamp": "2025-01-19T12:00:00Z"
}
```

#### **Erro de Autorização Granular (403)**
```json
{
  "detail": "Insufficient permissions. Required scope: scan:start",
  "headers": {
    "X-Required-Scope": "scan:start"
  }
}
```

---

## 🚀 Integração em Produção

### 🔐 **Configuração de Autenticação**

```python
# Python
import requests

# JWT Token
headers = {
    'Authorization': f'Bearer {jwt_token}',
    'Content-Type': 'application/json'
}

# API Key
headers = {
    'X-API-Key': 'your-api-key',
    'Content-Type': 'application/json'
}

response = requests.post(
    'https://api.guardianagent.com/v1/scans',
    json=scan_data,
    headers=headers
)
```

```javascript
// JavaScript
const response = await fetch('https://api.guardianagent.com/v1/scans', {
  method: 'POST',
  headers: {
    'Authorization': `Bearer ${jwtToken}`,
    'Content-Type': 'application/json',
    // ou 'X-API-Key': apiKey
  },
  body: JSON.stringify(scanRequest)
});
```

### 🌐 **URLs de Produção**

```bash
# Substitua {your-alb-dns} pelo DNS do seu Load Balancer
Production: https://{your-alb-dns}/v1/
Staging:    https://staging-{your-alb-dns}/v1/
OpenAPI:    https://{your-alb-dns}/openapi.json
```

---

## 📞 Suporte e Recursos

### 📚 **Recursos Adicionais**

- 📖 **`API_README.md`**: Guia completo da API
- 🏗️ **[ECS_FARGATE_DEPLOYMENT_GUIDE.md](ECS_FARGATE_DEPLOYMENT_GUIDE.md)**: Deploy no AWS
- 🔧 **`DEVELOPMENT_GUIDE.md`**: Guia de desenvolvimento

### 🐛 **Reportar Problemas**

1. **Teste no Swagger UI** primeiro para isolar o problema
2. **Verifique os logs** no CloudWatch (produção) ou terminal (local)
3. **Use os exemplos** pré-configurados como base
4. **Reporte no GitHub** com detalhes: endpoint, request, response, logs

### 💬 **Contato**

- 📧 **Email**: deveops-villeneuve@github.com
- 🐛 **Issues**: GitHub Issues do repositório
- 📖 **Docs**: `/docs` endpoint sempre atualizado

---

**Status**: ✅ **Production Ready** - Swagger/OpenAPI 100% funcional e documentado
