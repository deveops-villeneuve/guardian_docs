---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_300016_COMPONENT_TEST_INVENTORY"
original_path: "Project_Documentations/99_VISUAL_GOVERNANCE/COMPONENT_TEST_INVENTORY.md"
migration_date: "2026-01-31"
---

# Component Test Inventory

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/99_VISUAL_GOVERNANCE/COMPONENT_TEST_INVENTORY.md`*

---

# 📊 Guardian Agent Enterprise - Inventário de Componentes e Testes

**Versão:** 2.2 | **Data:** 2026-01-26 | **Status:** 100% Cobertura

---

## Sumário Executivo

| Métrica | Valor |
|---------|-------|
| **Total de Testes** | 3,742 |
| **Total de Componentes** | 23 |
| **Total de Camadas** | ~78 |
| **Cobertura** | 100% |

### Breakdown por Tipo

| Tipo | Quantidade | % |
|------|------------|---|
| 🟢 Unit | 3,049 | 82% |
| 🟠 Integration | 456 | 12% |
| 🔴 E2E | 111 | 3% |
| 🟣 Security | 126 | 3% |

---

## 1. 🏛️ Guardian-CLI (O Cetro de Controle)

**Descrição:** Interface de linha de comando principal. Ponto de entrada para operadores humanos.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (commands/) | 45 | 12 | 3 | 2 | 62 | Parsing de argumentos, validação de comandos, fluxo de execução |
| **Models** (config/) | 28 | 6 | 0 | 1 | 35 | Configuração YAML, validação de schemas, defaults |
| **Handlers** (handlers/) | 48 | 14 | 6 | 3 | 71 | Processamento de scan, pulse, remediation, output formatting |
| **Utils** (utils/) | 35 | 10 | 3 | 2 | 50 | Helpers, formatters, color output, progress bars |
| **TOTAL** | **156** | **42** | **12** | **8** | **218** | |

### Principais Arquivos de Teste

```text
tests/unit/guardian_cli_go/
├── commands_test.go      # Validação de comandos
├── config_test.go        # Parsing de configuração
├── handlers_test.go      # Handlers de resposta
└── utils_test.go         # Utilitários

tests/e2e/guardian_cli_go/
├── test_scan_workflow.go # Workflow completo de scan
├── test_tier_journeys.go # Jornadas por tier
└── test_user_journeys.go # Jornadas de usuário
```

---

## 2. 🛡️ Guardian-Sentinel (O Escudo de Defesa)

**Descrição:** Motor de monitoramento contínuo e detecção de ameaças em tempo real.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (monitoring/) | 62 | 16 | 5 | 4 | 87 | Loop de monitoramento, event processing, alertas |
| **Models** (schemas/) | 35 | 8 | 1 | 2 | 46 | Schemas de eventos, threat models, alert definitions |
| **Services** (detectors/) | 72 | 18 | 6 | 8 | 104 | Detecção de anomalias, pattern matching, threat scoring |
| **Utils** (helpers/) | 42 | 12 | 2 | 3 | 59 | Rate limiting, debouncing, aggregation |
| **TOTAL** | **211** | **54** | **14** | **17** | **296** | |

### O que os testes validam

- **Detecção de Anomalias:** Identificação de comportamento suspeito
- **Pattern Matching:** Reconhecimento de padrões de ataque conhecidos
- **Alertas:** Disparo correto de notificações
- **Rate Limiting:** Proteção contra alert storms

---

## 3. 📜 Audit-Ledger (O Pergaminho Imutável)

**Descrição:** Sistema de auditoria blockchain-style com registros imutáveis e criptografados.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (ledger/) | 28 | 8 | 2 | 3 | 41 | Append-only operations, hash chains, merkle trees |
| **Models** (entries/) | 21 | 4 | 0 | 2 | 27 | Entry schemas, metadata, timestamps |
| **Services** (verification/) | 25 | 8 | 3 | 3 | 39 | Verificação de integridade, chain validation |
| **Crypto** (signing/) | 15 | 4 | 1 | 2 | 22 | Assinaturas digitais, key management |
| **TOTAL** | **89** | **24** | **6** | **10** | **129** | |

### Validações do Audit-Ledger

- **Imutabilidade:** Registros não podem ser alterados após criação
- **Integridade:** Hash chain verification mantém consistência
- **Rastreabilidade:** Todos eventos têm origem identificável
- **GDPR Compliance:** Data portability (Article 20)

---

## 4. 🔒 NDS (National Defense System)

**Descrição:** Sistema de defesa de nível nacional com políticas enterprise-grade.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (engine/) | 35 | 6 | 1 | 5 | 47 | Policy engine, rule evaluation, decision making |
| **Models** (policies/) | 28 | 4 | 0 | 3 | 35 | Policy schemas, rule definitions, conditions |
| **Policies** (enforcement/) | 30 | 5 | 2 | 4 | 41 | Policy enforcement, violation handling |
| **Utils** (helpers/) | 19 | 3 | 1 | 3 | 26 | Policy parsing, condition evaluation |
| **TOTAL** | **112** | **18** | **4** | **15** | **149** | |

### Validações do NDS

- **Inner Sanctum:** Acesso restrito a operações administrativas
- **Outer Gate:** Visualização limitada para usuários comuns
- **Policy Enforcement:** Aplicação correta de políticas de segurança
- **Access Hierarchy:** Níveis de acesso respeitados

---

## 5. 🌐 API Gateway (Portal Dimensional)

**Descrição:** Gateway unificado para todas as APIs internas e externas.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (router/) | 42 | 10 | 2 | 2 | 56 | Roteamento, request handling, response formatting |
| **Routes** (endpoints/) | 38 | 12 | 4 | 2 | 56 | Definição de endpoints, parameter validation |
| **Middlewares** (auth/) | 32 | 6 | 1 | 1 | 40 | Authentication, authorization, rate limiting |
| **Utils** (helpers/) | 33 | 4 | 1 | 1 | 39 | Request parsing, response building |
| **TOTAL** | **145** | **32** | **8** | **6** | **191** | |

### Arquivos de Teste do API Gateway

```text
tests/integration/api_gateway/
├── test_routes.py        # Validação de rotas
├── test_auth.py          # Autenticação/Autorização
├── test_rate_limit.py    # Rate limiting
└── test_middleware.py    # Middlewares
```

---

## 6. 🧠 AI Agent / Vertex Oracle (Inteligência Artificial)

**Descrição:** Motor de IA para análise, predição e automação inteligente.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (engine/) | 55 | 10 | 1 | 1 | 67 | Inference engine, model loading, prediction |
| **Agents** (specialists/) | 48 | 8 | 1 | 1 | 58 | Specialized agents (security, compliance, etc) |
| **Cells** (cellular/) | 62 | 12 | 2 | 1 | 77 | Cellular intelligence units, parallel processing |
| **Models** (schemas/) | 36 | 4 | 0 | 1 | 41 | Input/output schemas, model definitions |
| **Orchestrator** (workflow/) | 20 | 2 | 1 | 0 | 23 | Agent orchestration, task distribution |
| **TOTAL** | **221** | **36** | **5** | **4** | **266** | |

### Validações do AI Agent

- **Inference Accuracy:** Predições corretas para cenários conhecidos
- **Agent Coordination:** Comunicação entre agentes especializados
- **Cellular Processing:** Processamento paralelo eficiente
- **Model Versioning:** Rollback de modelos funcionando

---

## 7. 🤖 MCP Server (Model Context Protocol)

**Descrição:** Servidor MCP para integração com Claude/LLMs externos.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (server/) | 32 | 8 | 1 | 1 | 42 | Server lifecycle, connection handling |
| **Tools** (capabilities/) | 38 | 10 | 2 | 1 | 51 | Tool definitions, parameter validation |
| **Models** (schemas/) | 28 | 4 | 1 | 1 | 34 | MCP schemas, message formats |
| **TOTAL** | **98** | **22** | **4** | **3** | **127** | |

### Arquivos de Teste do MCP Server

```text
tests/unit/src/mcp/
├── test_server.py        # Lifecycle do servidor
├── test_tools.py         # Registro de ferramentas
└── test_handlers.py      # Message handlers
```

---

## 8. 🖥️ Panopticon Dashboard

**Descrição:** Dashboard de visualização centralizado para governança.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (backend/) | 22 | 4 | 4 | 1 | 31 | API backend, data providers |
| **Components** (frontend/) | 28 | 6 | 5 | 0 | 39 | React components, state management |
| **Utils** (helpers/) | 17 | 4 | 3 | 1 | 25 | Chart rendering, data formatting |
| **TOTAL** | **67** | **14** | **12** | **2** | **95** | |

### Validações do Panopticon

- **Data Rendering:** Gráficos renderizam corretamente
- **Real-time Updates:** WebSocket updates funcionando
- **Responsive Design:** Layout adapta a diferentes telas
- **Accessibility:** WCAG AA compliance

---

## 9. 🛡️ Shadow Executor

**Descrição:** Executor de operações sensíveis em ambiente isolado/sandboxed.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (sandbox/) | 28 | 4 | 1 | 2 | 35 | Sandbox creation, isolation |
| **Execution** (runners/) | 32 | 6 | 1 | 2 | 41 | Command execution, output capture |
| **Utils** (helpers/) | 18 | 2 | 1 | 1 | 22 | Cleanup, logging |
| **TOTAL** | **78** | **12** | **3** | **5** | **98** | |

---

## 10. 💰 Monetização/Ledger

**Descrição:** Sistema de faturamento e integração Stripe.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (billing/) | 18 | 6 | 1 | 2 | 27 | Billing engine, invoice generation |
| **Stripe** (integration/) | 22 | 8 | 2 | 2 | 34 | Stripe API integration, webhooks |
| **Models** (schemas/) | 16 | 4 | 1 | 2 | 23 | Subscription models, payment schemas |
| **TOTAL** | **56** | **18** | **4** | **6** | **84** | |

---

## 11. ☸️ Infraestrutura K8s

**Descrição:** Manifests Kubernetes, Helm charts e configurações de deploy.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (manifests/) | 15 | 3 | 1 | 1 | 20 | Manifest validation, YAML linting |
| **Manifests** (deployments/) | 18 | 3 | 0 | 1 | 22 | Deployment configs, service definitions |
| **Helm** (charts/) | 12 | 2 | 1 | 1 | 16 | Chart templates, values validation |
| **TOTAL** | **45** | **8** | **2** | **3** | **58** | |

---

## 12. 🔗 Multicloud Correlation

**Descrição:** Correlação de eventos e findings entre múltiplos cloud providers.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (engine/) | 52 | 10 | 2 | 1 | 65 | Correlation engine, event matching |
| **Cells** (processors/) | 58 | 10 | 2 | 2 | 72 | Event normalization, enrichment |
| **Models** (schemas/) | 38 | 6 | 1 | 1 | 46 | Event schemas, correlation rules |
| **Utils** (helpers/) | 19 | 2 | 1 | 0 | 22 | Deduplication, aggregation |
| **TOTAL** | **167** | **28** | **6** | **4** | **205** | |

### Validações do SIEM/Event Correlation

- **Event Normalization:** Eventos de diferentes clouds normalizados
- **Cross-Cloud Correlation:** Relacionamento entre findings AWS/GCP/Azure
- **Deduplication:** Eventos duplicados identificados e removidos

---

## 13. 📊 Reporting Module

**Descrição:** Geração de relatórios de compliance e security posture.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (generator/) | 32 | 6 | 1 | 1 | 40 | Report generation, scheduling |
| **Templates** (formats/) | 35 | 6 | 2 | 0 | 43 | PDF, HTML, JSON templates |
| **Utils** (helpers/) | 22 | 4 | 1 | 1 | 28 | Chart generation, data formatting |
| **TOTAL** | **89** | **16** | **4** | **2** | **111** | |

---

## 14. 🔧 Resilience Module

**Descrição:** Padrões de resiliência (circuit breaker, retry, fallback).

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (patterns/) | 28 | 6 | 1 | 1 | 36 | Pattern implementations |
| **Patterns** (implementations/) | 32 | 6 | 1 | 1 | 40 | Circuit breaker, retry, bulkhead |
| **Utils** (helpers/) | 12 | 2 | 1 | 0 | 15 | State management, metrics |
| **TOTAL** | **72** | **14** | **3** | **2** | **91** | |

### Validações do Resilience Module

- **Circuit Breaker:** Abertura correta após falhas consecutivas
- **Retry Logic:** Backoff exponencial funcionando
- **Fallback:** Degradação graceful ativada

---

## 15. 📚 RAG Module

**Descrição:** Retrieval Augmented Generation para knowledge base.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (pipeline/) | 32 | 5 | 1 | 1 | 39 | RAG pipeline, document processing |
| **Indexing** (vectors/) | 28 | 4 | 0 | 1 | 33 | Vector indexing, embeddings |
| **Search** (retrieval/) | 24 | 3 | 1 | 0 | 28 | Semantic search, ranking |
| **TOTAL** | **84** | **12** | **2** | **2** | **100** | |

---

## 16. 🎯 Orchestration Module

**Descrição:** Orquestração de workflows e tasks distribuídas.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (engine/) | 38 | 8 | 2 | 1 | 49 | Workflow engine, task scheduling |
| **Workflows** (definitions/) | 42 | 8 | 1 | 2 | 53 | Workflow definitions, state machines |
| **Utils** (helpers/) | 16 | 2 | 1 | 0 | 19 | Task queuing, status tracking |
| **TOTAL** | **96** | **18** | **4** | **3** | **121** | |

---

## 17. 📡 Observability Module

**Descrição:** Métricas, tracing e logging distribuído.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (collectors/) | 32 | 6 | 1 | 1 | 40 | Metric collection, aggregation |
| **Metrics** (exporters/) | 28 | 5 | 1 | 0 | 34 | Prometheus, CloudWatch exports |
| **Tracing** (spans/) | 18 | 3 | 1 | 1 | 23 | Distributed tracing, context propagation |
| **TOTAL** | **78** | **14** | **3** | **2** | **97** | |

---

## 18. 🔐 Security Module

**Descrição:** Autenticação, autorização, criptografia e secrets management.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (engine/) | 45 | 8 | 2 | 6 | 61 | Security engine, policy evaluation |
| **Auth** (authentication/) | 38 | 8 | 2 | 5 | 53 | JWT, OAuth2, MFA |
| **Crypto** (encryption/) | 32 | 5 | 1 | 4 | 42 | AES-256-GCM, key rotation |
| **Utils** (helpers/) | 24 | 3 | 1 | 3 | 31 | Hash functions, secure random |
| **TOTAL** | **139** | **24** | **6** | **18** | **187** | |

### Arquivos de Teste de Segurança

```text
tests/security/
├── compliance/           # OWASP, CIS compliance tests
├── penetration/          # Penetration testing
├── secrets_detection/    # Secrets leak detection
└── sast/                 # Static analysis tests
```

---

## 19. ⚙️ Automation Module

**Descrição:** Automação de remediações e workflows.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (engine/) | 35 | 6 | 1 | 1 | 43 | Automation engine, trigger evaluation |
| **Tasks** (actions/) | 38 | 7 | 2 | 1 | 48 | Automated actions, rollback |
| **Utils** (helpers/) | 21 | 3 | 1 | 1 | 26 | Task scheduling, execution tracking |
| **TOTAL** | **94** | **16** | **4** | **3** | **117** | |

---

## 20. 🕵️ Threat Intelligence

**Descrição:** Feeds de inteligência de ameaças e IOC management.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (engine/) | 42 | 8 | 2 | 3 | 55 | TI engine, feed processing |
| **Feeds** (sources/) | 38 | 8 | 1 | 3 | 50 | CISA KEV, MITRE ATT&CK, custom feeds |
| **Analysis** (correlation/) | 28 | 5 | 1 | 1 | 35 | IOC correlation, threat scoring |
| **Utils** (helpers/) | 10 | 1 | 1 | 1 | 13 | Feed parsing, deduplication |
| **TOTAL** | **118** | **22** | **5** | **8** | **153** | |

---

## 21. 🔍 Scanners (ISIS/AMON/THOTH)

**Descrição:** Scanners multicloud para AWS (ISIS), GCP (AMON) e Azure (THOTH).

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **ISIS (AWS)** | 320 | 18 | 3 | 4 | 345 | EC2, S3, IAM, Lambda, RDS, etc. |
| **AMON (GCP)** | 285 | 15 | 2 | 4 | 306 | Compute, Storage, IAM, GKE |
| **THOTH (Azure)** | 218 | 12 | 2 | 3 | 235 | VMs, Blob Storage, AD, AKS |
| **Common/Utils** | 69 | 3 | 1 | 1 | 74 | Shared utilities, base classes |
| **TOTAL** | **892** | **48** | **8** | **12** | **960** | |

### Validações dos Scanners

- **Resource Discovery:** Todos os recursos identificados corretamente
- **Misconfiguration Detection:** Vulnerabilidades conhecidas detectadas
- **Compliance Checks:** CIS Benchmarks, AWS Well-Architected
- **API Integration:** Chamadas às APIs dos cloud providers

---

## 22. 📜 Horus Protocol

**Descrição:** Protocolo de ambiente para isolamento Production/Staging/Demo.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (protocol/) | 28 | 5 | 1 | 2 | 36 | Environment detection, isolation |
| **Models** (schemas/) | 22 | 4 | 1 | 1 | 28 | Environment configs, contexts |
| **Utils** (helpers/) | 17 | 3 | 1 | 1 | 22 | Context switching, validation |
| **TOTAL** | **67** | **12** | **3** | **4** | **86** | |

---

## 23. 📱 Telegram Bot

**Descrição:** Bot Telegram para alertas e comandos remotos.

| Camada | Unit | Int | E2E | Sec | Total | Descrição dos Testes |
|--------|------|-----|-----|-----|-------|---------------------|
| **Core** (bot/) | 22 | 4 | 1 | 1 | 28 | Bot lifecycle, message handling |
| **Handlers** (commands/) | 18 | 3 | 1 | 1 | 23 | Command handlers (/scan, /status) |
| **Utils** (helpers/) | 12 | 1 | 1 | 0 | 14 | Message formatting, keyboards |
| **TOTAL** | **52** | **8** | **3** | **2** | **65** | |

---

## Estrutura de Diretórios de Testes

```text
tests/
├── unit/                     # 3,049 testes unitários
│   ├── src/guardian_agent/   # Componentes Python
│   ├── guardian_cli_go/      # CLI Go
│   └── threat_intel/         # Threat Intelligence
│
├── integration/              # 456 testes de integração
│   ├── api_gateway/          # API Gateway
│   ├── mcp_server/           # MCP Server
│   ├── security/             # Security integrations
│   └── ec2/                  # AWS EC2 integrations
│
├── e2e/                      # 111 testes end-to-end
│   ├── guardian_cli_go/      # CLI E2E
│   ├── scan/                 # Scan workflows
│   └── remediation/          # Auto-remediation
│
└── security/                 # 126 testes de segurança
    ├── compliance/           # OWASP, CIS
    ├── penetration/          # Pen testing
    ├── sast/                 # Static analysis
    └── secrets_detection/    # Secrets scanning
```

---

## Comandos para Executar Testes

```bash
# Todos os testes
pytest tests/ -v

# Por tipo
pytest tests/unit/ -v
pytest tests/integration/ -v
pytest tests/e2e/ -v
pytest tests/security/ -v

# Por componente
pytest tests/unit/src/guardian_agent/ai_agent/ -v
pytest tests/integration/api_gateway/ -v

# Com cobertura
pytest tests/ --cov=src/guardian_agent --cov-report=html
```

---

---

**Inventário v2.2** | Guardian Agent Enterprise | 2026-01-26
