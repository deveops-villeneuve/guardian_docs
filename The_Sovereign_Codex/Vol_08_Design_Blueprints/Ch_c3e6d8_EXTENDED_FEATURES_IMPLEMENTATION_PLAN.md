---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_c3e6d8_EXTENDED_FEATURES_IMPLEMENTATION_PLAN"
original_path: "Project_Documentations/05_Design/EXTENDED_FEATURES_IMPLEMENTATION_PLAN.md"
migration_date: "2026-01-31"
---

# Extended Features Implementation Plan

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/EXTENDED_FEATURES_IMPLEMENTATION_PLAN.md`*

---

# Guardian Agent - Extended Features Implementation Plans

> Planos detalhados para 16 features adicionais do ecossistema Guardian

---

## Índice

1. [Quick Wins](#-quick-wins)
   - AI Chatbot
   - Slack/Teams Bot
   - Mobile PWA
   - Scheduled Scans
2. [Segurança Avançada](#️-segurança-avançada)
   - Honeypots AWS
   - SBOM Scanner
   - Secrets Detector
   - Lateral Movement Map
3. [Analytics & Insights](#-analytics--insights)
   - Trend Analysis
   - Predictive Risk
   - Anomaly Detection
   - What-If Simulator
4. [Integrações Enterprise](#-integrações-enterprise)
   - ServiceNow
   - Jira Integration
   - CI/CD Gates
   - Terraform Scan

---

## 🔥 Quick Wins

### 1.1 AI Chatbot (MCP Native)

**Objetivo:** Assistente conversacional integrado ao Panopticon via MCP.

**Estimativa:** 2 dias

#### Arquitetura

```
┌─────────────────────────────────────────────────────────────┐
│                     AI CHATBOT FLOW                          │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│   User Input → Frontend Chat UI → API Gateway → MCP Server  │
│                                        ↓                     │
│                              LLM (Claude/GPT) ← Context      │
│                                        ↓                     │
│   Response ← Frontend ← API ← MCP Server ← Tool Results     │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `chat_service.py` | `src/guardian_agent/ai/` | Orquestrador de chat |
| `llm_client.py` | `src/guardian_agent/ai/` | Cliente Claude/OpenAI |
| `chat_api.py` | `src/guardian_agent/api/routes/` | WebSocket endpoint |
| `ChatWidget.tsx` | `guardian-panopticon/src/components/` | UI do chat |
| `chat.py` | `src/mcp/tools/` | MCP chat tools |

#### API Endpoints

```python
CHAT_ENDPOINTS = {
    "WS /api/v1/chat": "WebSocket para streaming",
    "POST /api/v1/chat/message": "Enviar mensagem",
    "GET /api/v1/chat/history": "Histórico de conversas",
    "DELETE /api/v1/chat/session": "Limpar sessão",
}
```

#### Exemplo de Uso

```python
# User: "Quais são meus findings críticos de S3?"
# System: Chama MCP tool get_findings(severity="CRITICAL", service="s3")
# Response: "Você tem 3 findings críticos em S3: 1) Bucket público..."
```

---

### 1.2 Slack/Teams Bot

**Objetivo:** Alertas e comandos diretamente no Slack/Teams.

**Estimativa:** 2 dias

#### Comandos Suportados

| Comando | Ação |
|---------|------|
| `/guardian scan` | Iniciar scan |
| `/guardian status` | Status da conta |
| `/guardian findings` | Listar findings |
| `/guardian decree apply <id>` | Aplicar decreto |
| `/guardian help` | Ajuda |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `slack_bot.py` | `src/guardian_agent/integrations/` | Bot Slack |
| `teams_bot.py` | `src/guardian_agent/integrations/` | Bot Teams |
| `bot_commands.py` | `src/guardian_agent/integrations/` | Command parser |
| `notifications.py` | `src/guardian_agent/integrations/` | Alert sender |

#### Schema - Alert Template

```json
{
  "type": "critical_finding",
  "template": {
    "color": "#ff0000",
    "title": "🚨 Critical Finding Detected",
    "fields": [
      {"title": "Service", "value": "{{service}}"},
      {"title": "Resource", "value": "{{resource_id}}"},
      {"title": "Issue", "value": "{{description}}"}
    ],
    "actions": [
      {"text": "View Details", "url": "{{panopticon_url}}"},
      {"text": "Remediate", "action": "remediate_{{finding_id}}"}
    ]
  }
}
```

---

### 1.3 Mobile PWA

**Objetivo:** Dashboard mobile como Progressive Web App.

**Estimativa:** 3 dias

#### Features Mobile

| Feature | Prioridade |
|---------|------------|
| Dashboard resumido | P0 |
| Push notifications | P0 |
| Quick scan | P1 |
| Findings list | P1 |
| Approve remediations | P2 |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `manifest.json` | `guardian-panopticon/public/` | PWA manifest |
| `sw.js` | `guardian-panopticon/public/` | Service worker |
| `MobileDashboard.tsx` | `guardian-panopticon/src/pages/` | Mobile layout |
| `PushNotifications.ts` | `guardian-panopticon/src/services/` | Push service |

---

### 1.4 Scheduled Scans

**Objetivo:** Scans automáticos via cron/scheduler.

**Estimativa:** 1 dia

#### Schedule Types

| Tipo | Cron | Descrição |
|------|------|-----------|
| Hourly | `0 * * * *` | Scan rápido |
| Daily | `0 2 * * *` | Scan completo |
| Weekly | `0 3 * * 0` | Scan deep |
| Custom | User defined | Flexível |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `scheduler.py` | `src/guardian_agent/jobs/` | APScheduler integration |
| `scan_jobs.py` | `src/guardian_agent/jobs/` | Job definitions |
| `ScheduleConfig.tsx` | `guardian-panopticon/src/pages/` | Config UI |

#### Schema MongoDB

```json
{
  "collection": "scheduled_scans",
  "document": {
    "account_id": "846547320482",
    "schedule_type": "daily",
    "cron_expression": "0 2 * * *",
    "services": ["s3", "ec2", "iam"],
    "scan_type": "full_discovery",
    "notify_on_complete": true,
    "last_run": "2026-01-02T02:00:00Z",
    "next_run": "2026-01-03T02:00:00Z",
    "enabled": true
  }
}
```

---

## 🛡️ Segurança Avançada

### 2.1 Honeypots AWS

**Objetivo:** Recursos falsos para detectar intrusos.

**Estimativa:** 3 dias

#### Tipos de Honeypot

| Tipo | Recurso AWS | Detecção |
|------|-------------|----------|
| S3 Honey Bucket | Bucket com nome atrativo | Any access = alert |
| EC2 Honey Instance | Instance com SSH aberto | Any login = alert |
| IAM Honey User | User com nome admin | Any API call = alert |
| RDS Honey DB | Database exposto | Any connection = alert |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `honeypot_deployer.py` | `src/guardian_agent/security/` | Deploy honeypots |
| `honeypot_monitor.py` | `src/guardian_agent/security/` | Monitor access |
| `honeypot_alerts.py` | `src/guardian_agent/security/` | Alert on trigger |
| `HoneypotDashboard.tsx` | `guardian-panopticon/src/pages/` | Management UI |
| `honeypot.py` | `src/mcp/tools/` | MCP tools |

---

### 2.2 SBOM Scanner

**Objetivo:** Bill of Materials para Lambda/ECS/ECR.

**Estimativa:** 2 dias

#### Scan Targets

| Target | Método |
|--------|--------|
| Lambda Layers | Unzip + analyze |
| ECR Images | Trivy/Syft |
| ECS Task Definitions | Parse image refs |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `sbom_scanner.py` | `src/guardian_agent/scanner/` | SBOM generator |
| `dependency_analyzer.py` | `src/guardian_agent/analyzer/` | CVE correlation |
| `SBOMViewer.tsx` | `guardian-panopticon/src/pages/` | UI viewer |
| `sbom.py` | `src/mcp/tools/` | MCP tools |

---

### 2.3 Secrets Detector

**Objetivo:** Detectar secrets expostos em configs/código.

**Estimativa:** 2 dias

#### Patterns to Detect

| Secret Type | Regex Pattern |
|-------------|---------------|
| AWS Access Key | `AKIA[0-9A-Z]{16}` |
| AWS Secret Key | `[A-Za-z0-9/+=]{40}` |
| RSA Private Key | `-----BEGIN RSA PRIVATE KEY-----` |
| API Keys | `sk_live_[a-zA-Z0-9]{24}` |
| JWT Tokens | `eyJ[a-zA-Z0-9_-]*\.eyJ[a-zA-Z0-9_-]*\.[a-zA-Z0-9_-]*` |
| Database URLs | `(postgres|mysql|mongodb)://[^\s]+` |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `secrets_scanner.py` | `src/guardian_agent/scanner/` | Pattern matcher |
| `secret_patterns.py` | `src/guardian_agent/scanner/` | Regex patterns |
| `SecretsReport.tsx` | `guardian-panopticon/src/pages/` | Findings UI |
| `secrets.py` | `src/mcp/tools/` | MCP tools |

#### Scan Locations

- Lambda environment variables
- ECS task definitions
- SSM Parameter Store (unencrypted)
- S3 bucket configs
- CloudFormation templates

---

### 2.4 Lateral Movement Map

**Objetivo:** Visualizar possíveis caminhos de propagação de ataque.

**Estimativa:** 3 dias

#### Graph Elements

| Node Type | Representação |
|-----------|---------------|
| EC2 Instance | 🖥️ |
| RDS Database | 🗄️ |
| Lambda Function | λ |
| IAM Role | 👤 |
| S3 Bucket | 📦 |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `lateral_movement_analyzer.py` | `src/guardian_agent/analyzer/` | Graph builder |
| `network_topology.py` | `src/guardian_agent/analyzer/` | Network analysis |
| `LateralMoveGraph.tsx` | `guardian-panopticon/src/components/` | D3.js graph |
| `lateral.py` | `src/mcp/tools/` | MCP tools |

---

## 📊 Analytics & Insights

### 3.1 Trend Analysis

**Objetivo:** Evolução da postura de segurança ao longo do tempo.

**Estimativa:** 2 dias

#### Métricas Trackadas

| Métrica | Agregação |
|---------|-----------|
| Compliance Score | Daily avg |
| Findings count | By severity |
| MTTR | Weekly avg |
| Remediation rate | % success |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `trend_analyzer.py` | `src/guardian_agent/analytics/` | Time series |
| `TrendCharts.tsx` | `guardian-panopticon/src/components/` | Line charts |
| `trends.py` | `src/mcp/tools/` | MCP tools |

---

### 3.2 Predictive Risk

**Objetivo:** ML para prever próximo incidente.

**Estimativa:** 5 dias

#### Features do Modelo

| Feature | Tipo |
|---------|------|
| Histórico de findings | Numeric |
| Tempo desde última remediação | Numeric |
| Tipos de recursos | Categorical |
| Compliance score trend | Numeric |
| Industry baseline | Numeric |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `risk_predictor.py` | `src/guardian_agent/ml/` | ML model |
| `feature_engineer.py` | `src/guardian_agent/ml/` | Feature extraction |
| `model_trainer.py` | `src/guardian_agent/ml/` | Training pipeline |
| `PredictiveRiskWidget.tsx` | `guardian-panopticon/src/components/` | UI widget |
| `predict.py` | `src/mcp/tools/` | MCP tools |

---

### 3.3 Anomaly Detection

**Objetivo:** Detectar comportamento anômalo.

**Estimativa:** 4 dias

#### Tipos de Anomalia

| Tipo | Detecção |
|------|----------|
| Spike em API calls | Statistical |
| Login de região incomum | Geographic |
| Acesso fora de horário | Time-based |
| Resource criado sem tag | Policy |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `anomaly_detector.py` | `src/guardian_agent/ml/` | Detection engine |
| `cloudtrail_analyzer.py` | `src/guardian_agent/analyzer/` | Trail parser |
| `AnomalyAlerts.tsx` | `guardian-panopticon/src/components/` | Alert UI |
| `anomaly.py` | `src/mcp/tools/` | MCP tools |

---

### 3.4 What-If Simulator

**Objetivo:** Simular impacto de mudanças antes de aplicar.

**Estimativa:** 3 dias

#### Simulações Suportadas

| Cenário | Pergunta |
|---------|----------|
| Delete SG Rule | "Quem perde acesso?" |
| Remove IAM Policy | "Quem não consegue mais...?" |
| Enable Encryption | "Qual o custo adicional?" |
| Block Region | "Quantos recursos afetados?" |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `impact_simulator.py` | `src/guardian_agent/analyzer/` | Simulation engine |
| `dependency_graph.py` | `src/guardian_agent/analyzer/` | Resource deps |
| `WhatIfModal.tsx` | `guardian-panopticon/src/components/` | UI wizard |
| `simulate.py` | `src/mcp/tools/` | MCP tools |

---

## 🔗 Integrações Enterprise

### 4.1 ServiceNow Integration

**Objetivo:** Tickets automáticos no ServiceNow.

**Estimativa:** 2 dias

#### Mapping

| Finding Severity | SNOW Priority |
|-----------------|---------------|
| CRITICAL | P1 - Critical |
| HIGH | P2 - High |
| MEDIUM | P3 - Moderate |
| LOW | P4 - Low |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `servicenow_client.py` | `src/guardian_agent/integrations/` | API client |
| `snow_ticket_mapper.py` | `src/guardian_agent/integrations/` | Field mapping |
| `ServiceNowConfig.tsx` | `guardian-panopticon/src/pages/` | Config UI |

---

### 4.2 Jira Integration

**Objetivo:** Issues de segurança no Jira.

**Estimativa:** 2 dias

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `jira_client.py` | `src/guardian_agent/integrations/` | API client |
| `jira_issue_mapper.py` | `src/guardian_agent/integrations/` | Issue templates |
| `JiraConfig.tsx` | `guardian-panopticon/src/pages/` | Config UI |

---

### 4.3 CI/CD Gates

**Objetivo:** Bloquear deploy se não compliance.

**Estimativa:** 2 dias

#### Supported CI/CD

| Platform | Integration Method |
|----------|-------------------|
| GitHub Actions | Action + API |
| GitLab CI | Template + API |
| Jenkins | Plugin + API |
| Azure DevOps | Task + API |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `cicd_gate.py` | `src/guardian_agent/integrations/` | Gate logic |
| `action.yml` | `.github/actions/guardian-gate/` | GitHub Action |
| `gate_api.py` | `src/guardian_agent/api/routes/` | Gate endpoint |

#### Gate Rules

```yaml
# guardian-gate.yml
rules:
  block_on:
    - severity: CRITICAL
      count: 0
    - severity: HIGH
      count: 5
  warn_on:
    - compliance_score_below: 70
```

---

### 4.4 Terraform Scan

**Objetivo:** Validar IaC antes de deploy.

**Estimativa:** 3 dias

#### Checks Implementados

| Check | Descrição |
|-------|-----------|
| S3 public access | Block public buckets |
| Encryption disabled | Require encryption |
| Open security groups | No 0.0.0.0/0 |
| Missing tags | Require tags |
| Hardcoded secrets | Pattern match |

#### Arquivos a Criar

| Arquivo | Localização | Descrição |
|---------|-------------|-----------|
| `terraform_scanner.py` | `src/guardian_agent/scanner/` | HCL parser |
| `tf_rules.py` | `src/guardian_agent/scanner/` | Validation rules |
| `TerraformReport.tsx` | `guardian-panopticon/src/pages/` | Scan results UI |
| `terraform.py` | `src/mcp/tools/` | MCP tools |

---

## 📅 Timeline Consolidado Total

| Categoria | Features | Dias |
|-----------|----------|------|
| Quick Wins | 4 | 8 |
| Segurança Avançada | 4 | 10 |
| Analytics & Insights | 4 | 14 |
| Integrações Enterprise | 4 | 9 |
| **Total** | **16** | **41 dias** |

---

## 🎯 Priorização Recomendada

### Sprint 1 (Week 1-2): Quick Wins

1. Scheduled Scans (1d)
2. AI Chatbot (2d)
3. Slack Bot (2d)
4. Secrets Detector (2d)

### Sprint 2 (Week 3-4): Security

1. CI/CD Gates (2d)
2. Terraform Scan (3d)
3. SBOM Scanner (2d)
4. Honeypots (3d)

### Sprint 3 (Week 5-6): Analytics

1. Trend Analysis (2d)
2. Anomaly Detection (4d)
3. What-If Simulator (3d)

### Sprint 4 (Week 7-8): Enterprise

1. Jira Integration (2d)
2. ServiceNow (2d)
3. Predictive Risk (5d)

### Sprint 5 (Week 9): Polish

1. Mobile PWA (3d)
2. Lateral Movement Map (3d)

---

*Documento: Guardian Agent Extended Features v1.0*
*Data: 2026-01-03*
