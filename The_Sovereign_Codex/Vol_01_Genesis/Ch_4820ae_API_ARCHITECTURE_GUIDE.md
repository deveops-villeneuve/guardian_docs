---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_4820ae_API_ARCHITECTURE_GUIDE"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ai_agent/API_ARCHITECTURE_GUIDE.md"
migration_date: "2026-01-31"
---

# Api Architecture Guide

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ai_agent/API_ARCHITECTURE_GUIDE.md`*

---

# 🏗️ Guardian Agent Enterprise - API Architecture Guide

**Versão:** 3.5.5
**Status:** Enterprise Production Ready + AI Agent Fase 3 Completa
**Última Atualização:** Janeiro 2025

---

## 📋 Índice

1. [Visão Geral da Arquitetura](#visão-geral-da-arquitetura)
2. [AI Agent Architecture](#ai-agent-architecture)
3. [Estrutura do Projeto](#estrutura-do-projeto)
4. [Proposta de API Gateway + Microsserviços](#proposta-de-api-gateway--microsserviços)
5. [Especificação da API RESTful](#especificação-da-api-restful)
6. [Swagger/OpenAPI Specification](#swaggeropenapi-specification)
7. [Estratégia de Construção](#estratégia-de-construção)
8. [Casos de Uso por Persona](#casos-de-uso-por-persona)

---

## 🎯 Visão Geral da Arquitetura

O Guardian Agent Enterprise é uma plataforma de segurança e compliance AWS que evoluiu de uma ferramenta de linha de comando para uma **plataforma enterprise-grade** com arquitetura de microsserviços e API Gateway unificado.

### Características Principais

- **17 Scanners Nível 4** implementados
- **431+ arquivos** de código + **440 testes**
- **12.000+ linhas** de código
- **ComplianceCalculator** unificado
- **BaseScannerWithErrorHandling** robusto
- **10 testes E2E** automatizados
- **CI/CD** completo

### 🧠 **AI Agent - Advanced Intelligence (v3.5.5)**

- **Advanced Correlation Engine**: Graph Neural Networks para detecção de ataques coordenados
- **Auto-Remediation System**: Sistema inteligente de correção automática com aprovação
- **LLM Integration**: Interface conversacional contextualizada com MCP Server
- **Zero Coupling**: Integração perfeita sem modificações no sistema existente

---

## 🧠 AI Agent Architecture

### **Fase 3 - Advanced Intelligence Components**

#### **1. Advanced Correlation Engine**
```
src/guardian_agent/ai_agent/models/advanced_correlation.py
├── AdvancedCorrelationEngine        # Motor principal de correlação
├── AWSGNN                          # Graph Neural Network
├── AWSResourceGraphBuilder         # Construtor de grafos AWS
├── AttackPatternDetector          # Detector de padrões temporais
└── ComplexCorrelationResult       # Resultado detalhado
```

**Funcionalidades:**
- Detecção de 5 tipos de ataque: privilege escalation, data exfiltration, lateral movement, persistence, defense evasion
- Análise temporal de sequências anômalas
- NetworkX integration para análise de grafos
- Fallback robusto quando dependências ML não disponíveis

#### **2. Auto-Remediation System**
```
src/guardian_agent/ai_agent/auto_remediation/
├── auto_remediation_engine.py      # Motor principal
├── remediation_rules.py            # Engine de regras
├── action_executor.py              # Executor de ações
├── approval_workflow.py            # Sistema de aprovação
└── rollback_manager.py             # Gerenciador de rollback
```

**Funcionalidades:**
- 12 tipos de ações: revoke_permissions, disable_user, remove_public_access, etc.
- 4 níveis de risco com aprovação obrigatória
- Limites de segurança (máx 10 auto-remediações/hora)
- Rollback automático em caso de falhas

#### **3. LLM Integration Enhancement**
```
src/guardian_agent/ai_agent/llm_integration.py
├── AIEnhancedMCPIntegration        # Integração com MCP Server
├── EnhancedComplianceSummary       # Summary com insights AI
├── ConversationalInsights          # Análise contextualizada
└── ConversationMemory              # Gerenciamento de contexto
```

**Funcionalidades:**
- Análise contextual baseada em foco (security, compliance, cost, performance)
- Geração de recomendações específicas por contexto
- Follow-up questions automáticas
- Integração transparente com MCP Server v3.5.3

### **Integração com Sistema Existente**

```
┌─────────────────────────────────────────────────────────────┐
│                    Guardian Agent Enterprise                │
├─────────────────────────────────────────────────────────────┤
│  API Gateway  │  MCP Server  │  Compliance Calculator      │
├─────────────────────────────────────────────────────────────┤
│                    AI Agent Layer (Fase 3)                  │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────┐ │
│  │ Advanced        │  │ Auto-Remediation│  │ LLM         │ │
│  │ Correlation     │  │ System          │  │ Integration │ │
│  │ Engine          │  │                 │  │             │ │
│  └─────────────────┘  └─────────────────┘  └─────────────┘ │
├─────────────────────────────────────────────────────────────┤
│              MongoDB + Redis + Background Workers           │
└─────────────────────────────────────────────────────────────┘
```

---

## 📁 Estrutura do Projeto

```
guardian_agent_enterprise/
├── src/
│   └── guardian_agent/
│       ├── __init__.py
│       ├── main.py                 # Entry point CLI
│       ├── config.py               # Configuration management
│       ├── orchestrator.py         # Core orchestrator (750+ lines)
│       ├── db_manager.py           # MongoDB integration
│       ├── schema_cache.py         # Schema caching system
│       ├── schema_generator.py     # Dynamic schema generation
│       ├── retry_handler.py        # AWS retry logic
│       │
│       ├── analyzer/
│       │   ├── __init__.py
│       │   └── compliance_calculator.py  # 1,750+ lines
│       │                              # - ComplianceCalculator
│       │                              # - CachedComplianceCalculator
│       │                              # - ComplianceRule
│       │                              # - Framework support (CIS, SOC2, PCI-DSS)
│       │
│       ├── scanner/
│       │   ├── __init__.py
│       │   ├── base_scanner.py      # BaseScannerWithErrorHandling
│       │   │
│       │   ├── compute/
│       │   │   ├── __init__.py
│       │   │   └── ec2_scanner.py   # EC2 Scanner (154 methods)
│       │   │
│       │   ├── containers/
│       │   │   ├── __init__.py
│       │   │   └── ecs_scanner.py   # ECS Container Scanner
│       │   │
│       │   ├── storage/
│       │   │   ├── __init__.py
│       │   │   └── s3_scanner.py    # S3 Storage Scanner
│       │   │
│       │   ├── security_identity_compliance/
│       │   │   ├── __init__.py
│       │   │   └── iam_scanner.py   # IAM Security Scanner
│       │   │
│       │   └── management_governance/  # 409+ scanner files
│       │       ├── lambda_scanner.py
│       │       ├── rds_scanner.py
│       │       ├── kms_scanner.py
│       │       ├── cloudtrail_scanner.py
│       │       ├── organizations_scanner.py
│       │       ├── configservice_scanner.py
│       │       ├── ecr_scanner.py
│       │       ├── secretsmanager_scanner.py
│       │       ├── dynamodb_scanner.py
│       │       ├── route53_scanner.py
│       │       ├── apigateway_scanner.py
│       │       └── ... (400+ other AWS service scanners)
│       │
│       └── utils/
│           ├── __init__.py
│           └── parallel_executor.py  # OptimizedExecutor
│
├── tests/
│   ├── e2e/
│   │   └── test_full_pipeline.py    # 10 E2E tests
│   ├── integration/
│   ├── analyzer/
│   ├── db_manager/
│   └── conftest.py                  # Isolated testing setup
│
├── docs/
├── .github/workflows/
│   └── e2e-tests.yml               # CI/CD pipeline
├── pyproject.toml                  # Project dependencies
└── README.md
```

---

## 🏗️ Proposta de API Gateway + Microsserviços

### Arquitetura Recomendada

```
                    ┌─────────────────────────┐
                    │    API Gateway          │
                    │  (nginx/traefik/aws)    │
                    │                         │
                    │  /v1/scans/*            │
                    │  /v1/resources/*        │
                    │  /v1/reports/*          │
                    └─────────┬───────────────┘
                              │
                  ┌───────────┼───────────┐
                  │           │           │
         ┌────────▼───┐ ┌─────▼───┐ ┌─────▼─────┐
         │ scanner-ec2│ │scanner-s3│ │scanner-iam│
         │ Service    │ │ Service  │ │ Service   │
         │            │ │          │ │           │
         │ - 154 EC2  │ │ - S3     │ │ - IAM     │
         │   methods  │ │   buckets│ │   policies│
         │ - Compliance│ │ - ACLs   │ │ - roles   │
         │   calc     │ │ - encryption │ │ - users  │
         └────────────┘ └──────────┘ └───────────┘
```

### Vantagens da Arquitetura Microsserviços

| Aspecto | Monolítica | API Gateway + Microsserviços |
|---------|------------|------------------------------|
| **Escalabilidade** | Difícil - escala tudo junto | ⭐ Independente por serviço |
| **Resiliência** | Frágil - falha afeta tudo | ⭐ Isolada por componente |
| **Desenvolvimento** | Lento - deploy completo | ⭐ Ágil - deploy independente |
| **Manutenção** | Complexa - código massivo | ⭐ Simples - foco por serviço |

---

## 🚀 Especificação da API RESTful

### Base URL
```
https://api.guardianagent.com/v1
```

### Autenticação
```
Authorization: Bearer <jwt_token>
X-API-Key: <api_key>
```

---

## 📊 GRUPO 1: Gerenciamento de Varreduras (Jobs Assíncronos)

### 1.1 Iniciar Nova Varredura
```http
POST /v1/scans
Content-Type: application/json

{
  "account_id": "123456789012",
  "services": ["ec2", "iam", "s3"],
  "regions": ["us-east-1", "sa-east-1", "all"],
  "scan_type": "full_discovery",
  "priority": "normal",
  "compliance_framework": "cis"  // opcional: cis, soc2, pci_dss, multi
}
```

**Resposta (202 Accepted):**
```json
{
  "job_id": "scan-ec2-iam-a1b2c3d4",
  "status": "QUEUED",
  "message": "Scan job queued for account 123456789012.",
  "estimated_duration": "15-25 minutes",
  "_links": {
    "status": "/v1/scans/scan-ec2-iam-a1b2c3d4",
    "cancel": "/v1/scans/scan-ec2-iam-a1b2c3d4/cancel"
  }
}
```

### 1.2 Status da Varredura
```http
GET /v1/scans/{job_id}
```

**Resposta (200 OK):**
```json
{
  "job_id": "scan-ec2-iam-a1b2c3d4",
  "status": "COMPLETED",
  "started_at": "2025-01-19T10:30:00Z",
  "finished_at": "2025-01-19T10:45:15Z",
  "progress": {
    "completed_services": 2,
    "total_services": 3,
    "current_service": "s3",
    "percentage": 85
  },
  "summary": {
    "total_resources_scanned": 4120,
    "critical_findings": 2,
    "high_severity_findings": 10,
    "medium_severity_findings": 35,
    "low_severity_findings": 12
  },
  "performance": {
    "scan_duration": "15m 15s",
    "resources_per_second": 4.5
  },
  "_links": {
    "findings": "/v1/findings?job_id=scan-ec2-iam-a1b2c3d4",
    "download_report": "/v1/reports/scan-ec2-iam-a1b2c3d4/pdf"
  }
}
```

### 1.3 Cancelar Varredura
```http
DELETE /v1/scans/{job_id}
```

---

## ⚡ GRUPO 2: Análise de Recursos (Endpoints Síncronos)

### 2.1 Analisar Recurso Específico
```http
GET /v1/resources/aws/{service}/{resource_type}/{resource_id}?include_raw=true
```

**Exemplos:**
```http
GET /v1/resources/aws/ec2/instance/i-0123abcd
GET /v1/resources/aws/s3/bucket/my-corp-bucket
GET /v1/resources/aws/iam/role/AdminRole
```

**Resposta (200 OK):**
```json
{
  "resource_id": "i-0123abcd",
  "service": "ec2",
  "resource_type": "instance",
  "scan_timestamp": "2025-01-19T11:05:10Z",
  "compliance_status": "NON_COMPLIANT",
  "compliance_score": 65,
  "findings": [
    {
      "finding_id": "FIND-EC2-001",
      "check_id": "EC2-005",
      "severity": "CRITICAL",
      "title": "Boot Failure Detected in Console Output",
      "diagnosis": "Windows Boot Manager failure (0xc000000e)",
      "description": "Instance console output shows boot failure",
      "remediation": "Check root volume attachment or restore from snapshot.",
      "compliance_frameworks": ["CIS-2.2", "PCI-DSS-6.5"]
    },
    {
      "finding_id": "FIND-EC2-002",
      "check_id": "IAM-002",
      "severity": "HIGH",
      "title": "Overly Permissive IAM Instance Profile",
      "description": "IAM role 'AdminRole' has excessive permissions",
      "remediation": "Apply principle of least privilege"
    }
  ],
  "raw_data": {
    "instance_details": { /* describe_instances output */ },
    "console_output": { /* get_console_output ouput */ },
    "security_groups": { /* describe_security_groups */ }
  }
}
```

---

## 📈 GRUPO 3: Consulta de Inteligência e Relatórios

### 3.1 Listar Findings com Filtros
```http
GET /v1/findings?service=ec2&severity=CRITICAL,HIGH&region=us-east-1&compliance_tag=cis&limit=100&offset=0
```

**Resposta (200 OK):**
```json
{
  "pagination": {
    "total_items": 1250,
    "limit": 100,
    "offset": 0,
    "has_next": true
  },
  "findings": [
    {
      "finding_id": "find-a1b2",
      "severity": "CRITICAL",
      "title": "EBS Encryption By Default Disabled",
      "status": "OPEN",
      "first_seen": "2025-01-19T10:45:10Z",
      "last_seen": "2025-01-19T11:30:15Z",
      "region": "us-east-1",
      "service": "ec2",
      "compliance_frameworks": ["CIS-2.8", "PCI-DSS-3.4"],
      "root_cause": "Regional configuration issue",
      "affected_resources_count": 47,
      "_links": {
        "details": "/v1/findings/find-a1b2",
        "affected_resources": "/v1/findings/find-a1b2/resources"
      }
    }
  ]
}
```

### 3.2 Detalhes de Finding Específico
```http
GET /v1/findings/{finding_id}
```

**Resposta (200 OK):**
```json
{
  "finding_id": "find-a1b2",
  "severity": "CRITICAL",
  "title": "EBS Encryption By Default Disabled",
  "status": "OPEN",
  "description": "Verifies if EBS encryption is enabled by default for the region",
  "compliance_frameworks": {
    "cis": "Section 2.8 - Enable EBS encryption by default",
    "pci_dss": "Requirement 3.4 - Render PAN unreadable"
  },
  "details": {
    "impact": "Violates PCI-DSS requirement 3.4. New volumes may be created unencrypted, posing a data leak risk.",
    "remediation": {
      "recommendation": "Enable EBS encryption by default for the region",
      "cli_command": "aws ec2 enable-ebs-encryption-by-default --region us-east-1",
      "terraform": "resource \"aws_ebs_encryption_by_default\" \"default\" { enabled = true }"
    },
    "technical_details": {
      "aws_api_call": "describe_ebs_encryption_by_default",
      "check_method": "api_response_validation"
    }
  },
  "affected_resources": [
    {
      "resource_id": "vol-0abc123",
      "resource_type": "volume",
      "status": "unencrypted, available",
      "detected_at": "2025-01-19T10:45:10Z"
    }
  ],
  "timeline": [
    {
      "timestamp": "2025-01-19T10:45:10Z",
      "event": "First detected",
      "status": "OPEN"
    }
  ]
}
```

### 3.3 Relatório de Compliance
```http
GET /v1/reports/compliance-summary?account_id=123456789012&framework=cis
```

**Resposta (200 OK):**
```json
{
  "account_id": "123456789012",
  "report_generated_at": "2025-01-19T12:00:00Z",
  "overall_compliance_score": 78,
  "framework": "cis",
  "summary": {
    "total_resources": 4120,
    "compliant_resources": 3214,
    "non_compliant_resources": 906,
    "critical_findings": 2,
    "high_findings": 10,
    "medium_findings": 35,
    "low_findings": 12
  },
  "by_service": {
    "ec2": { "score": 85, "findings": 12 },
    "s3": { "score": 72, "findings": 8 },
    "iam": { "score": 65, "findings": 15 }
  },
  "top_risks": [
    {
      "finding_id": "find-a1b2",
      "title": "EBS Encryption By Default Disabled",
      "severity": "CRITICAL",
      "affected_resources": 47
    }
  ]
}
```

---

## 📋 Swagger/OpenAPI Specification

### Estrutura da Especificação OpenAPI 3.0

```yaml
openapi: 3.0.3
info:
  title: Guardian Agent Enterprise API
  version: 3.5.0
  description: |
    AWS Security & Compliance Scanner Enterprise-Grade Platform
    - 17 Scanners Nível 4
    - 431+ arquivos de código + 440 testes
    - 12.000+ linhas de código
    - ComplianceCalculator unificado
    - BaseScannerWithErrorHandling robusto
  contact:
    name: DevOps Team
    email: deveops-villeneuve@github.com
  license:
    name: MIT
    url: https://opensource.org/licenses/MIT

servers:
  - url: https://api.guardianagent.com/v1
    description: Production server
  - url: https://staging-api.guardianagent.com/v1
    description: Staging server

security:
  - bearerAuth: []
  - apiKeyAuth: []

paths:
  /scans:
    post:
      summary: Start new scan
      description: Initiates a comprehensive AWS resource scan
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/ScanRequest'
      responses:
        '202':
          description: Scan job queued successfully
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/ScanResponse'

  /scans/{job_id}:
    get:
      summary: Get scan status
      parameters:
        - name: job_id
          in: path
          required: true
          schema:
            type: string
      responses:
        '200':
          description: Scan status retrieved
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/ScanStatus'

  /resources/aws/{service}/{resource_type}/{resource_id}:
    get:
      summary: Analyze specific resource
      parameters:
        - name: service
          in: path
          required: true
          schema:
            type: string
            enum: [ec2, s3, iam, lambda, rds]
        - name: resource_type
          in: path
          required: true
          schema:
            type: string
        - name: resource_id
          in: path
          required: true
          schema:
            type: string
        - name: include_raw
          in: query
          schema:
            type: boolean
            default: false
      responses:
        '200':
          description: Resource analysis completed
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/ResourceAnalysis'

components:
  securitySchemes:
    bearerAuth:
      type: http
      scheme: bearer
      bearerFormat: JWT
    apiKeyAuth:
      type: apiKey
      in: header
      name: X-API-Key

  schemas:
    ScanRequest:
      type: object
      required:
        - account_id
        - services
        - regions
      properties:
        account_id:
          type: string
          pattern: '^[0-9]{12}$'
          example: "123456789012"
        services:
          type: array
          items:
            type: string
            enum: [ec2, s3, iam, lambda, rds, kms, cloudtrail]
          example: ["ec2", "iam"]
        regions:
          type: array
          items:
            type: string
          example: ["us-east-1", "sa-east-1"]
        scan_type:
          type: string
          enum: [full_discovery, compliance_audit, security_scan]
          default: full_discovery
        compliance_framework:
          type: string
          enum: [cis, soc2, pci_dss, multi]
          default: cis

    Finding:
      type: object
      properties:
        finding_id:
          type: string
          example: "find-a1b2c3d4"
        severity:
          type: string
          enum: [CRITICAL, HIGH, MEDIUM, LOW]
        title:
          type: string
        description:
          type: string
        remediation:
          type: object
          properties:
            recommendation:
              type: string
            cli_command:
              type: string
        compliance_frameworks:
          type: array
          items:
            type: string
```

---

## 🔧 Estratégia de Construção

### Fase 1: API Gateway Base (Recomendado - 2-3 semanas)

1. **Configurar API Gateway Unificado**
   ```bash
   # Usando FastAPI + nginx/traefik
   mkdir api-gateway/
   cd api-gateway/
   poetry init
   poetry add fastapi uvicorn redis
   ```

2. **Estrutura Inicial do Gateway**
   ```
   api-gateway/
   ├── src/
   │   └── gateway/
   │       ├── __init__.py
   │       ├── main.py           # FastAPI app
   │       ├── router/
   │       │   ├── __init__.py
   │       │   ├── scans.py      # /v1/scans endpoints
   │       │   ├── resources.py  # /v1/resources endpoints
   │       │   └── reports.py    # /v1/reports endpoints
   │       ├── middleware/
   │       │   ├── auth.py       # JWT/API Key validation
   │       │   └── rate_limit.py # Rate limiting
   │       └── core/
   │           ├── config.py     # Gateway configuration
   │           └── router.py     # Service discovery/routing
   ```

3. **Primeiro Microsserviço: scanner-ec2**
   ```bash
   # Extrair EC2 scanner existente
   mkdir scanner-ec2/
   cd scanner-ec2/
   # Copiar ec2_scanner.py + compliance_calculator.py
   # Adicionar HTTP wrapper (FastAPI)
   ```

### Fase 2: Microsserviços Escalonáveis (3-4 semanas)

1. **Implementar scanner-s3**
2. **Implementar scanner-iam**
3. **Implementar service discovery**
4. **Adicionar monitoring (Prometheus/Grafana)**

### Fase 3: Funcionalidades Enterprise (2-3 semanas)

1. **Dashboard Web UI**
2. **Relatórios PDF/Excel**
3. **Integração CI/CD plugins**
4. **Advanced compliance frameworks**

---

## 👥 Casos de Uso por Persona

### Auditor de Compliance
```bash
# 1. Iniciar varredura completa
curl -X POST https://api.guardianagent.com/v1/scans \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "account_id": "123456789012",
    "services": ["ec2", "s3", "iam"],
    "compliance_framework": "pci_dss"
  }'

# 2. Monitorar progresso
curl https://api.guardianagent.com/v1/scans/scan-123

# 3. Gerar relatório
curl https://api.guardianagent.com/v1/findings?compliance_tag=pci-dss
```

### Pipeline CI/CD (DevSecOps)
```bash
# Após terraform apply, extrair resource ID
INSTANCE_ID=$(terraform output -raw instance_id)

# Scan imediato do recurso
curl https://api.guardianagent.com/v1/resources/aws/ec2/instance/$INSTANCE_ID

# Se compliance_status != "COMPLIANT", falhar pipeline
```

### Engenheiro SRE (Troubleshooting)
```bash
# Instância com problema - diagnóstico rápido
curl https://api.guardianagent.com/v1/resources/aws/ec2/instance/i-prod-db

# Resposta inclui console output analysis + security findings
# Economiza 15+ minutos de investigação manual
```

---

## 🚀 Próximos Passos

1. **Implementar API Gateway** com FastAPI
2. **Extrair primeiro microsserviço** (EC2 scanner)
3. **Implementar autenticação** JWT + API Keys
4. **Configurar CI/CD** para deploy automatizado
5. **Adicionar monitoring** e observabilidade

Esta arquitetura transformará o Guardian Agent de uma ferramenta em uma **plataforma enterprise** que competir com soluções comerciais como AWS Config, CloudTrail Insights e AWS Security Hub.
