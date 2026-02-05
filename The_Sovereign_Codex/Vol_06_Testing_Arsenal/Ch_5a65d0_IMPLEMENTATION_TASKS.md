---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_5a65d0_IMPLEMENTATION_TASKS"
original_path: "Project_Documentations/03_Testing/Planning/IMPLEMENTATION_TASKS.md"
migration_date: "2026-01-31"
---

# Implementation Tasks

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Planning/IMPLEMENTATION_TASKS.md`*

---

# 📌 Implementation Tasks - Test Coverage Sprint

> Tarefas detalhadas para implementação do plano de cobertura

**Baseado em**: [REFINED_COVERAGE_PLAN.md](./REFINED_COVERAGE_PLAN.md)
**Meta**: 57% → 80% cobertura
**Duração**: 4 Sprints (8 semanas)

---

## 🏃 Sprint 1: CLI Go (Semanas 1-2)

### Epic: CLI Go Test Coverage
**Objetivo**: 14% → 70% | **Testes**: +15 arquivos

---

#### Task 1.1: Setup estrutura de testes Go
- [ ] **1.1.1** Criar diretório `tests/unit/guardian_cli_go/`
- [ ] **1.1.2** Criar `tests/unit/guardian_cli_go/cmd/guardian-cli/`
- [ ] **1.1.3** Criar `tests/unit/guardian_cli_go/internal/`
- [ ] **1.1.4** Configurar `go.mod` para testes
- [ ] **1.1.5** Adicionar dependências de teste (testify, mockgen)

**Estimativa**: 2h | **Prioridade**: P0

---

#### Task 1.2: Testes de Commands
- [ ] **1.2.1** `auth_test.go` - Device Flow command
  - Test login flow
  - Test status check
  - Test logout
  - Mock API responses
- [ ] **1.2.2** `admin_test.go` - Admin commands
  - Test create-user
  - Test set-tier
  - Test list-users
- [ ] **1.2.3** `admin_supreme_test.go` - Supreme commands
  - Test revoke-all (com confirmação)
  - Test decree command
  - Test audit-savings
- [ ] **1.2.4** `simulate_test.go` - Oracle simulation
  - Test currency conversion
  - Test gRPC mock

**Estimativa**: 8h | **Prioridade**: P0

---

#### Task 1.3: Testes de Auth Internal
- [ ] **1.3.1** `device_flow_test.go`
  - Test InitiateDeviceFlow
  - Test PollForToken
  - Test HandleApproval
  - Test timeout handling
- [ ] **1.3.2** `admin_gate_test.go`
  - Test VerifyAdminAccess
  - Test permission denied
  - Test supreme mode activation

**Estimativa**: 4h | **Prioridade**: P0

---

#### Task 1.4: Testes de AWS Internal
- [ ] **1.4.1** `session_manager_test.go`
  - Test GetSovereignConfig para Demo tier
  - Test GetSovereignConfig para Pro tier
  - Test LocalStack endpoint resolution
  - Test real AWS endpoint

**Estimativa**: 3h | **Prioridade**: P1

---

#### Task 1.5: Testes de Resilience
- [ ] **1.5.1** `auto_healing_test.go`
  - Test retry with exponential backoff
  - Test circuit breaker
  - Test recovery

**Estimativa**: 3h | **Prioridade**: P1

---

#### Task 1.6: Testes de Engine
- [ ] **1.6.1** `concurrent_scanner_test.go`
  - Test parallel execution
  - Test result aggregation
  - Test error handling

**Estimativa**: 3h | **Prioridade**: P1

---

#### Task 1.7: Testes de Config
- [ ] **1.7.1** `config_test.go`
  - Test LoadConfig
  - Test environment overrides
- [ ] **1.7.2** `storage_test.go`
  - Test SaveCredentials
  - Test LoadCredentials
  - Test file permissions

**Estimativa**: 2h | **Prioridade**: P2

---

### Sprint 1 Summary
| Task | Arquivos | Horas | Status |
|------|----------|-------|--------|
| 1.1 Setup | 5 | 2h | ⬜ |
| 1.2 Commands | 4 | 8h | ⬜ |
| 1.3 Auth | 2 | 4h | ⬜ |
| 1.4 AWS | 1 | 3h | ⬜ |
| 1.5 Resilience | 1 | 3h | ⬜ |
| 1.6 Engine | 1 | 3h | ⬜ |
| 1.7 Config | 2 | 2h | ⬜ |
| **Total** | **16** | **25h** | |

---

## 🏃 Sprint 2: Scanner Critical Gaps (Semanas 3-4)

### Epic: Scanner Critical Coverage
**Objetivo**: Developer Tools, Management, Compute | **Testes**: +100

---

#### Task 2.1: Developer Tools Scanners (+27 testes)

- [ ] **2.1.1** `test_codebuild_scanner.py` (3 testes)
  - test_scan_projects
  - test_security_findings
  - test_empty_projects
- [ ] **2.1.2** `test_codepipeline_scanner.py` (3 testes)
- [ ] **2.1.3** `test_codecommit_scanner.py` (3 testes)
- [ ] **2.1.4** `test_codedeploy_scanner.py` (3 testes)
- [ ] **2.1.5** `test_codeartifact_scanner.py` (3 testes)
- [ ] **2.1.6** `test_cloud9_scanner.py` (3 testes)
- [ ] **2.1.7** `test_xray_scanner.py` (3 testes)
- [ ] **2.1.8** `test_fis_scanner.py` (3 testes)
- [ ] **2.1.9** `test_appconfig_scanner.py` (3 testes)

**Estimativa**: 12h | **Prioridade**: P0

---

#### Task 2.2: Management Scanners (+50 testes)

##### 2.2.1 Cost Optimization (15 testes)
- [ ] `test_cost_explorer_scanner.py` (5 testes)
- [ ] `test_budgets_scanner.py` (5 testes)
- [ ] `test_savings_plans_scanner.py` (5 testes)

##### 2.2.2 Governance (15 testes)
- [ ] `test_organizations_scanner.py` (5 testes)
- [ ] `test_config_rules_scanner.py` (5 testes)
- [ ] `test_service_catalog_scanner.py` (5 testes)

##### 2.2.3 Operations (20 testes)
- [ ] `test_ssm_scanner.py` (5 testes)
- [ ] `test_cloudwatch_scanner.py` (5 testes)
- [ ] `test_eventbridge_scanner.py` (5 testes)
- [ ] `test_health_scanner.py` (5 testes)

**Estimativa**: 20h | **Prioridade**: P0

---

#### Task 2.3: Compute Scanners (+23 testes)

- [ ] **2.3.1** `test_ec2_instances_scanner.py` (5 testes)
  - test_scan_running_instances
  - test_security_group_analysis
  - test_imdsv2_check
  - test_ebs_encryption
  - test_public_ip_detection
- [ ] **2.3.2** `test_ec2_ami_scanner.py` (3 testes)
- [ ] **2.3.3** `test_autoscaling_scanner.py` (3 testes)
- [ ] **2.3.4** `test_lightsail_scanner.py` (3 testes)
- [ ] **2.3.5** `test_batch_scanner.py` (3 testes)
- [ ] **2.3.6** `test_fargate_scanner.py` (3 testes)
- [ ] **2.3.7** `test_ecr_scanner.py` (3 testes)

**Estimativa**: 10h | **Prioridade**: P0

---

### Sprint 2 Summary
| Task | Testes | Horas | Status |
|------|--------|-------|--------|
| 2.1 Developer Tools | 27 | 12h | ⬜ |
| 2.2 Management | 50 | 20h | ⬜ |
| 2.3 Compute | 23 | 10h | ⬜ |
| **Total** | **100** | **42h** | |

---

## 🏃 Sprint 3: Scanner Secondary Gaps (Semanas 5-6)

### Epic: Scanner Secondary Coverage
**Objetivo**: Gen AI, Financial, ML, Storage | **Testes**: +44

---

#### Task 3.1: Gen AI Scanners (+9 testes)
- [ ] **3.1.1** `test_bedrock_scanner.py` (3 testes)
  - test_scan_models
  - test_provisioned_capacity
  - test_custom_models
- [ ] **3.1.2** `test_bedrock_agent_scanner.py` (3 testes)
- [ ] **3.1.3** `test_bedrock_kb_scanner.py` (3 testes)

**Estimativa**: 4h | **Prioridade**: P1

---

#### Task 3.2: Financial Scanners (+6 testes)
- [ ] **3.2.1** `test_cost_optimization_hub_scanner.py` (3 testes)
- [ ] **3.2.2** `test_billing_scanner.py` (3 testes)

**Estimativa**: 3h | **Prioridade**: P1

---

#### Task 3.3: Game Tech Scanners (+5 testes)
- [ ] **3.3.1** `test_gamelift_scanner.py` (3 testes)
- [ ] **3.3.2** `test_gamesparks_scanner.py` (2 testes)

**Estimativa**: 2h | **Prioridade**: P2

---

#### Task 3.4: Marketplace Scanners (+6 testes)
- [ ] **3.4.1** `test_marketplace_scanner.py` (3 testes)
- [ ] **3.4.2** `test_data_exchange_scanner.py` (3 testes)

**Estimativa**: 3h | **Prioridade**: P2

---

#### Task 3.5: Machine Learning Scanners (+14 testes)
- [ ] **3.5.1** `test_sagemaker_notebook_scanner.py` (5 testes)
- [ ] **3.5.2** `test_forecast_scanner.py` (3 testes)
- [ ] **3.5.3** `test_personalize_scanner.py` (3 testes)
- [ ] **3.5.4** `test_rekognition_scanner.py` (3 testes)

**Estimativa**: 6h | **Prioridade**: P1

---

#### Task 3.6: Storage Scanners (+4 testes)
- [ ] **3.6.1** `test_fsx_scanner.py` (2 testes)
- [ ] **3.6.2** `test_storage_gateway_scanner.py` (2 testes)

**Estimativa**: 2h | **Prioridade**: P2

---

### Sprint 3 Summary
| Task | Testes | Horas | Status |
|------|--------|-------|--------|
| 3.1 Gen AI | 9 | 4h | ⬜ |
| 3.2 Financial | 6 | 3h | ⬜ |
| 3.3 Game Tech | 5 | 2h | ⬜ |
| 3.4 Marketplace | 6 | 3h | ⬜ |
| 3.5 ML | 14 | 6h | ⬜ |
| 3.6 Storage | 4 | 2h | ⬜ |
| **Total** | **44** | **20h** | |

---

## 🏃 Sprint 4: Integration & E2E (Semanas 7-8)

### Epic: Integration & E2E Coverage
**Objetivo**: Fluxos completos | **Testes**: +14

---

#### Task 4.1: CLI ↔ API Integration
- [ ] **4.1.1** `test_device_flow_integration.py`
  - Test full Device Flow cycle
  - Test token exchange
  - Test session persistence
- [ ] **4.1.2** `test_scan_execution_flow.py`
  - Test CLI scan → API → Scanner → DB
  - Test progress updates
  - Test result retrieval

**Estimativa**: 4h | **Prioridade**: P0

---

#### Task 4.2: Scanner ↔ Database Integration
- [ ] **4.2.1** `test_findings_persistence.py`
  - Test bulk insert findings
  - Test upsert logic
  - Test query performance
- [ ] **4.2.2** `test_resource_indexing.py`
  - Test resource discovery → index
  - Test relationship mapping

**Estimativa**: 3h | **Prioridade**: P1

---

#### Task 4.3: MCP ↔ Scanner Integration
- [ ] **4.3.1** `test_mcp_scan_tool.py`
  - Test MCP tool invocation
  - Test async scan handling
- [ ] **4.3.2** `test_mcp_compliance_tool.py`
  - Test compliance check tool
  - Test framework selection

**Estimativa**: 3h | **Prioridade**: P1

---

#### Task 4.4: API ↔ Identity Integration
- [ ] **4.4.1** `test_tier_entitlements.py`
  - Test tier-based access control
  - Test feature flags
- [ ] **4.4.2** `test_session_management.py`
  - Test session creation
  - Test session revocation
  - Test Redis caching

**Estimativa**: 3h | **Prioridade**: P1

---

#### Task 4.5: E2E Workflow Tests
- [ ] **4.5.1** `test_demo_tier_workflow.py`
  - Signup → DeviceFlow → LocalStack Scan → Findings
- [ ] **4.5.2** `test_pro_tier_aws_scan.py`
  - Login → AWS Config → Full Scan → Oracle
- [ ] **4.5.3** `test_enterprise_multicloud.py`
  - mTLS → Organizations → Multi-account
- [ ] **4.5.4** `test_admin_supreme_flow.py`
  - Admin auth → Decree → Revoke-all

**Estimativa**: 6h | **Prioridade**: P0

---

#### Task 4.6: MCP Final Coverage
- [ ] **4.6.1** `test_demo_mode.py` (1 teste)
- [ ] **4.6.2** `test_aws_helpers.py` (1 teste)

**Estimativa**: 1h | **Prioridade**: P2

---

### Sprint 4 Summary
| Task | Testes | Horas | Status |
|------|--------|-------|--------|
| 4.1 CLI↔API | 2 | 4h | ⬜ |
| 4.2 Scanner↔DB | 2 | 3h | ⬜ |
| 4.3 MCP↔Scanner | 2 | 3h | ⬜ |
| 4.4 API↔Identity | 2 | 3h | ⬜ |
| 4.5 E2E | 4 | 6h | ⬜ |
| 4.6 MCP Final | 2 | 1h | ⬜ |
| **Total** | **14** | **20h** | |

---

## 📊 Resumo Geral

| Sprint | Epic | Testes | Horas | Semanas |
|--------|------|--------|-------|---------|
| 1 | CLI Go | 16 | 25h | 1-2 |
| 2 | Scanner Critical | 100 | 42h | 3-4 |
| 3 | Scanner Secondary | 44 | 20h | 5-6 |
| 4 | Integration/E2E | 14 | 20h | 7-8 |
| **Total** | | **174** | **107h** | **8** |

---

## 📋 Backlog Priorizado

### P0 - Must Have
- [ ] CLI Go Commands Tests (Task 1.2)
- [ ] CLI Go Auth Tests (Task 1.3)
- [ ] Developer Tools Scanners (Task 2.1)
- [ ] Management Scanners (Task 2.2)
- [ ] Compute Scanners (Task 2.3)
- [ ] E2E Workflows (Task 4.5)
- [ ] CLI↔API Integration (Task 4.1)

### P1 - Should Have
- [ ] AWS Internal Tests (Task 1.4)
- [ ] Resilience Tests (Task 1.5)
- [ ] Engine Tests (Task 1.6)
- [ ] Gen AI Scanners (Task 3.1)
- [ ] Financial Scanners (Task 3.2)
- [ ] ML Scanners (Task 3.5)
- [ ] Scanner↔DB Integration (Task 4.2)
- [ ] MCP↔Scanner Integration (Task 4.3)
- [ ] API↔Identity Integration (Task 4.4)

### P2 - Nice to Have
- [ ] Config Tests (Task 1.7)
- [ ] Game Tech Scanners (Task 3.3)
- [ ] Marketplace Scanners (Task 3.4)
- [ ] Storage Scanners (Task 3.6)
- [ ] MCP Final Coverage (Task 4.6)

---

## 🔄 Definition of Done

Para cada task:
- [ ] Código de teste implementado
- [ ] Testes passando localmente
- [ ] Coverage ≥80% para o módulo
- [ ] Code review aprovado
- [ ] CI pipeline verde
- [ ] Documentação atualizada

---

*Tasks geradas em 2025-12-27*
