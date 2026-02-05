---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_707dc2_COMPLETE_COMPONENT_INVENTORY"
original_path: "Project_Documentations/00_ROOT/COMPLETE_COMPONENT_INVENTORY.md"
migration_date: "2026-01-31"
---

# Complete Component Inventory

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/COMPLETE_COMPONENT_INVENTORY.md`*

---

# 🏛️ Guardian Agent Enterprise - Complete Component Inventory (100%)

**Version:** 2.0.0  
**Date:** 2026-01-26  
**Coverage:** 100% de todos os componentes do projeto

---

## 📊 Sumário Executivo

O Guardian Agent Enterprise é composto por **16 módulos principais em `src/`**, além de infraestrutura, bibliotecas e utilitários. Este documento apresenta uma cobertura completa de 100%.

### Estatísticas do Projeto

| Categoria | Diretórios | Arquivos | Linhas |
|-----------|------------|----------|--------|
| **src/** | 16 | 2.113+ | 150.000+ |
| **infrastructure/** | 18 | 474+ | - |
| **libs/** | 2 | 34 | - |
| **scripts/** | 11 | 81+ | - |
| **utils/** | 7 | 87+ | - |
| **tests/** | - | 2.112+ | - |

---

## 🏰 PARTE 1: GDS - Guardian Defense System (A Tríade de Poder)

> O GDS é o núcleo constitucional e operacional que governa todos os agentes e scanners.

### A. O Cetro (The Scepter): `guardian-cli`

| Componente | Linguagem | Localização | Status |
|------------|-----------|-------------|--------|
| **guardian-cli (Go)** | Go | `src/guardian_cli_go/` | ✅ DEPLOYED |
| Binários (v1-v16) | Go | `src/guardian_cli_go/guardian-cli*` | ✅ Compilados |
| Comandos CLI | Go | `src/guardian_cli_go/cmd/guardian-cli/` (73 arquivos) | ✅ Completo |
| Internal/Lib | Go | `src/guardian_cli_go/internal/` (285 arquivos) | ✅ Completo |
| Package Lib | Go | `src/guardian_cli_go/pkg/` (9 módulos) | ✅ Completo |

**Comandos Implementados:**

- `architect`, `ascend`, `azure`, `break-glass`, `cloud-suture`
- `compliance`, `dashboard`, `decree`, `dns`, `ec2`, `ecr`, `ecs`
- `fix`, `germinate`, `iam`, `isis`, `ledger`, `list`, `logs`
- `mock-server`, `profile`, `pulse`, `purge`, `rds`, `report`
- `s3`, `scan`, `seal`, `serve`, `shell`, `suture`, `tgw`, `thoth`
- `tier`, `topology`, `tui`, `verify-dna`, `vpc`, `vpn`

---

### B. O Escudo (The Shield): `guardian-sentinel`

| Componente | Linguagem | Localização | Status |
|------------|-----------|-------------|--------|
| **guardian-sentinel** | C++20 | `src/guardian_agent_enterprise/agent_cpp/` | ✅ DEPLOYED |
| CMakeLists | C++ | `agent_cpp/CMakeLists.txt` | ✅ Configurado |
| Include Headers | C++ | `agent_cpp/include/` (3 arquivos) | ✅ |
| Source Files | C++ | `agent_cpp/src/` (4 arquivos) | ✅ |
| Schema | Flatbuffers | `agent_cpp/schema/` | ✅ |

**Funcionalidades Sovereign:**

- **Stealth Gossip**: Tráfego ofuscado (`core/stealth/stealth_gossip.cpp`)
- **Oracle Engine**: IA local de predição de ameaças
- **Self-Healing**: Verificação de integridade autônoma

---

### C. A Lei (The Law): `audit-ledger`

| Componente | Linguagem | Localização | Status |
|------------|-----------|-------------|--------|
| **Hyperledger Core** | Go | `src/guardian_agent_enterprise/core/ledger/` | ✅ DEPLOYED |
| `audit_contract.go` | Go | `core/ledger/audit_contract.go` | ✅ Smart Contract |
| **Audit Module** | Go | `core/audit/` | ✅ |
| **Billing Module** | Go | `core/billing/` | ✅ Crypto Billing |
| **Identity/ZKP** | Go | `core/identity/` | ✅ Zero-Knowledge |
| **Report Generator** | Go | `core/report/generator.go` | ✅ Forensic PDF/A |
| **Security Module** | Go | `core/security/` | ✅ |
| **Stealth Module** | C++ | `core/stealth/stealth_gossip.cpp` | ✅ |

---

## 🔍 PARTE 2: SCANNERS - Os Sentidos

### ISIS (AWS Scanner) - 847 arquivos

| Categoria | Arquivos | Exemplos |
|-----------|----------|----------|
| **analytics/** | 32 | CloudWatch, Athena, QuickSight |
| **app_integration/** | 28 | SNS, SQS, EventBridge |
| **compute/** | 64 | EC2, Lambda, ECS, EKS, Fargate |
| **database/** | 36 | RDS, DynamoDB, Aurora, ElastiCache |
| **storage/** | 48 | S3, EFS, Glacier, Backup |
| **security/** | 77 | IAM, KMS, GuardDuty, SecurityHub |
| **network/** | 30 | VPC, Route53, CloudFront, ELB |
| **machine_learning/** | 73 | SageMaker, Bedrock, Comprehend |
| **management/** | 136 | CloudFormation, SSM, Config |
| **developer_tools/** | 50 | CodePipeline, CodeBuild |
| **gen_ai/** | 8 | Bedrock, Q |
| **containers/** | 6 | ECS, EKS, ECR |
| **iot/** | 19 | IoT Core, Greengrass |
| **media/** | 21 | MediaConvert, Elemental |
| **migration/** | 18 | DMS, MGN |
| **blockchain/** | 8 | Managed Blockchain |
| **business_applications/** | 22 | Connect, Chime |
| **financial/** | 7 | FinSpace |
| **game_tech/** | 7 | GameLift |
| **satellite/** | 4 | Ground Station |
| **location/** | 7 | Location Service |
| **end_user_computing/** | 6 | WorkSpaces |
| **mobile/** | 8 | Amplify, AppSync |
| **marketplace/** | 9 | Marketplace |
| **supply_chain/** | 6 | Supply Chain |
| **resilience/** | 5 | Resilience Hub |

---

### AMON (Azure Scanner) - 31 arquivos

| Componente | Localização | Status |
|------------|-------------|--------|
| **Azure Core** | `src/guardian_agent/scanner/azure/` | ✅ |
| **Scanner Registry** | `scanner/azure/` (31 arquivos) | ✅ |

---

### THOTH (GCP Scanner) - 36 arquivos

| Componente | Localização | Status |
|------------|-------------|--------|
| **GCP Core** | `src/guardian_agent/scanner/gcp/` | ✅ |
| **Scanner Registry** | `scanner/gcp/` (36 arquivos) | ✅ |

---

## 🧠 PARTE 3: AI AGENT - O Cérebro Neural

### Agentes Especializados

| Agente | Arquivo | Função |
|--------|---------|--------|
| **MasterAgent** | `agents/master_agent.py` | Orquestração central |
| **SecurityAgent** | `agents/security_agent.py` | Análise de segurança |
| **ComplianceAgent** | `agents/compliance_agent.py` | Verificação de compliance |
| **RemediationAgent** | `agents/remediation_agent.py` | Auto-remediação |
| **ThreatIntelAgent** | `agents/threat_intel_agent.py` | Intelligence de ameaças |
| **PredictiveAgent** | `agents/predictive_agent.py` | Predição de riscos |

### LLM Integration

| Componente | Arquivo | Função |
|------------|---------|--------|
| **LLM Client** | `llm/client.py` | Cliente para Vertex AI |
| **Context Analyzer** | `llm/context_analyzer.py` | Análise contextual |
| **Insight Generator** | `llm/insight_generator.py` | Geração de insights |
| **Memory** | `llm/memory.py` | Memória de conversação |

### Memory System

| Componente | Arquivo | Função |
|------------|---------|--------|
| **Episodic Memory** | `memory/episodic_memory.py` | Memória episódica |
| **Memory Consolidator** | `memory/memory_consolidator.py` | Consolidação de memória |
| **External Validators** | `memory/external_validators.py` | Validação externa |

### Oracle (Pricing/Cost)

| Componente | Arquivo | Função |
|------------|---------|--------|
| **Cost Predictor** | `oracle/cost_predictor.py` | Predição de custos |
| **Pricing Engine** | `oracle/pricing_engine.py` | Motor de preços |

---

## 🔌 PARTE 4: CELLS - Módulos Funcionais (23 células)

| Cell | Arquivos | Função |
|------|----------|--------|
| **ai/** | 1 | Integração AI |
| **api/** | 1 | API Interna |
| **automation/** | 5 | Automação |
| **billing/** | 2 | Faturamento |
| **correlation/** | 4 | Correlação multicloud |
| **dashboard/** | 4 | Dashboard data |
| **data/** | 2 | Data pipeline |
| **execution/** | 7 | Execução de tarefas |
| **identity/** | 5 | Identidade/ZKP |
| **infrastructure/** | 1 | Infraestrutura |
| **mcp/** | 4 | MCP Integration |
| **network/** | 2 | Network analysis |
| **neural/** | 4 | Neural evolution |
| **observability/** | 6 | Observabilidade |
| **orchestration/** | 6 | Orquestração |
| **rag/** | 6 | RAG/Conhecimento |
| **reporting/** | 4 | Relatórios |
| **resilience/** | 5 | Resiliência |
| **scanners/** | 1 | Scanner cell |
| **security/** | 5 | Security cell |
| **streaming/** | 2 | Streaming data |
| **telegram/** | 1 | Telegram cell |

---

## 🌐 PARTE 5: API GATEWAY

| Componente | Arquivos | Função |
|------------|----------|--------|
| **Routes** | 38 | Endpoints REST |
| **Services** | 33 | Business logic |
| **Middleware** | 8 | Auth, Rate limit, etc. |
| **Tasks (Celery)** | 7 | Background jobs |
| **Schemas** | 1 | Pydantic models |

**Rotas Principais:** auth, billing, compliance, correlation, dashboard, decree, findings, health, ledger, mcp, mesh, oauth, rag, remediation, reports, resources, scan, schemas, tenancy, threat_intel, topology, users

---

## 🤖 PARTE 6: MCP SERVER

| Componente | Arquivos | Função |
|------------|----------|--------|
| **Server** | 4 | Core MCP server |
| **Tools** | 28 | MCP tools/functions |
| **Utils** | 12 | Utilitários |
| **Logic** | 2 | Business logic |

---

## 📱 PARTE 7: TELEGRAM BOT

| Componente | Arquivo | Função |
|------------|---------|--------|
| **Bot Core** | `bot.py` (18KB) | Handler principal |
| **Alerts** | `alerts.py` | Sistema de alertas |
| **Dashboard** | `dashboard.py` | Dashboard no Telegram |
| **Remediation** | `remediation.py` | Remediação via bot |
| **Scheduler** | `scheduler.py` | Agendador de tarefas |
| **Formatter** | `formatter.py` | Formatação de mensagens |

---

## 🖥️ PARTE 8: PANOPTICON (Frontend)

| Componente | Localização | Status |
|------------|-------------|--------|
| **Next.js App** | `src/guardian-panopticon/` | ✅ |
| **Pages** | `src/app/` | Dashboard, Findings, Reports |
| **Components** | `src/components/` | Topology3D, Neural, etc. |
| **API Client** | `src/lib/api.ts` | Cliente HTTP |

---

## 💰 PARTE 9: MONETIZAÇÃO & ECONOMIA

### Monetization Module

| Componente | Arquivos | Função |
|------------|----------|--------|
| **Membership** | 6 | Tiers, subscriptions |
| **Payment** | 7 | Gateway, checkout |

### Economics Module

| Componente | Arquivo | Função |
|------------|---------|--------|
| **Breach Cost** | `breach_cost.py` | Cálculo de custo de breach |
| **Cost Calculator** | `cost_calculator.py` | Calculadora geral |
| **ROI Engine** | `roi_engine.py` | Motor de ROI |
| **ROI Calculator** | `roi_calculator.py` | Calculadora de ROI |

---

## 🔧 PARTE 10: REMEDIATION

| Script | Função |
|--------|--------|
| `1_fix_kms_public_keys.sh` | Fix KMS keys |
| `2_enable_cloudtrail.sh` | Enable CloudTrail |
| `3_enable_aws_config.sh` | Enable AWS Config |
| `4_create_iam_password_policy.sh` | IAM Password Policy |
| `5_fix_dynamodb_tables.sh` | Fix DynamoDB |

---

## 🔐 PARTE 11: THREAT INTELLIGENCE

| Componente | Arquivos | Função |
|------------|----------|--------|
| **Aggregator** | 2 | Agregador de intel |
| **AWS Inspector** | 1 | Cliente Inspector |
| **CISA KEV** | 3 | Known Exploited Vulns |
| **MITRE ATT&CK** | 7 | Tactics, Techniques |
| **NVD/CVE** | 4 | CVE database |
| **Security Hub** | 8 | AWS Security Hub |
| **Caching** | 5 | Cache de intel |

---

## ☸️ PARTE 12: INFRASTRUCTURE

| Diretório | Arquivos | Propósito |
|-----------|----------|-----------|
| **kubernetes/** | 95 | K8s manifests, Helm |
| **podman/** | 178 | Podman configurations |
| **docker/** | 22 | Dockerfiles |
| **aws/** | 30 | AWS resources |
| **terraform/** | 51 | IaC (ISIS, Osiris) |
| **jenkins/** | 29 | CI/CD pipelines |
| **monitoring/** | 3 | Prometheus, Grafana |
| **remediation_scripts/** | 6 | Auto-fix scripts |

---

## 📚 PARTE 13: LIBS (SDKs)

| Biblioteca | Localização | Função |
|------------|-------------|--------|
| **guardian-api** | `libs/guardian-api/` | API wrapper |
| **guardian-sdk-python** | `libs/guardian-sdk-python/` (33 files) | Python SDK |

---

## 🛠️ PARTE 14: SCRIPTS & UTILS

### Scripts Principais (81 arquivos)

| Categoria | Exemplos |
|-----------|----------|
| **Deploy** | deploy-ecs.sh, deploy-remote.sh, deploy-sovereign-v4.sh |
| **Run** | run-api-local.py, run-with-podman.sh, run_e2e_tests.sh |
| **TDI** | tdi_check.py, check_tdi.py |
| **Analysis** | analyze_test_coverage.py, sovereignty_audit.py |
| **Reports** | generate_inventory_report.py, generate_excel_report.py |
| **Migrations** | migrate_tests_colocation.py, migrations/ |

### Utils (87 arquivos)

| Diretório | Arquivos | Função |
|-----------|----------|--------|
| **00_docs/** | 49 | Documentação utils |
| **03_testing/** | 7 | Testing utils |
| **aws/** | 4 | AWS helpers |
| **infrastructure_inventory/** | 8 | Inventory scripts |
| **isis/** | 6 | ISIS utilities |
| **fixes/** | 7 | Fix scripts |

---

## 🔗 PARTE 15: COMPONENTES ADICIONAIS

### Outros em src/

| Diretório | Arquivos | Função |
|-----------|----------|--------|
| **src/antigravity/** | 23 | Integração Antigravity |
| **src/bot/** | 4 | Feature flags (Go) |
| **src/cli/** | 24 | CLI alternativo (Python) |
| **src/finance/** | 1 | Burn rate (Go) |
| **src/frontend/** | 1 | Frontend alternativo |
| **src/web/** | 27 | Web backend/frontend |
| **src/guardian_master_backend/** | 7 | Master backend (Go) |

---

## 📈 PARTE 16: NDS - National Defense System

> Sistema hierárquico de identidade e acesso soberano

### Hierarquia de Luz

| Nível | Papel | Acesso |
|-------|-------|--------|
| **The Architect (Root)** | Possui Genesis Key (2-of-3 Shards) | Total |
| **The Magister (Admin)** | Gerencia OUs | Administrativo |
| **The Sentinel (Machine)** | Agente autônomo (mTLS + ZKP) | Operacional |

### Rituais Criptográficos

| Ritual | Comando | Função |
|--------|---------|--------|
| **Ritual of Ascension** | `guardian ascend` | Criar usuário via ZKP |
| **Key Split** | `guardian key split` | Fragmentar Genesis Key |
| **Admin Decree** | `guardian admin decree` | Política imutável (WORM) |
| **Break Glass** | `guardian break-glass` | Acesso emergencial |

### Topologia Hydra

| Nós | Resiliência | Nível |
|-----|-------------|-------|
| 1 | Frágil | Dev |
| 3 | Byzantine Fault Tolerant (f=1) | Prod |
| 100 | **Hydra Class** | Nation-State |

---

## ✅ RESUMO FINAL - COBERTURA 100%

| Camada | Componentes | Status |
|--------|-------------|--------|
| **GDS Tríade** | guardian-cli, guardian-sentinel, audit-ledger | ✅ |
| **Scanners** | ISIS (847), AMON (31), THOTH (36) | ✅ |
| **AI Agent** | Agents, LLM, Memory, Oracle | ✅ |
| **Cells** | 23 módulos funcionais | ✅ |
| **API Gateway** | Routes, Services, Middleware | ✅ |
| **MCP Server** | Tools, Server, Utils | ✅ |
| **Telegram Bot** | Bot, Alerts, Dashboard | ✅ |
| **Panopticon** | Frontend Next.js | ✅ |
| **Monetização** | Membership, Payment, Economics | ✅ |
| **Remediation** | Scripts de auto-fix | ✅ |
| **Threat Intel** | MITRE, CVE, CISA, SecurityHub | ✅ |
| **Infrastructure** | K8s, Podman, Docker, Terraform | ✅ |
| **Libs/SDKs** | Python SDK, API wrapper | ✅ |
| **Scripts/Utils** | Deploy, Reports, Analysis | ✅ |
| **NDS** | Hierarquia, Rituais, Hydra | ✅ |

---

**TOTAL:** 5.000+ arquivos | 16 módulos src/ | 18 diretórios infra | 100% documentado

---

Gerado em 2026-01-26 | Guardian Agent Enterprise v4.0
