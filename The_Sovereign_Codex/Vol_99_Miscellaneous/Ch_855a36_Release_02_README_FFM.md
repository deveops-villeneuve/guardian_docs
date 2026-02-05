---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_855a36_Release_02_README_FFM"
original_path: "Project_Documentations/01_FOLDERS_FILES_MANAGEMENT/Release_02_README_FFM.md"
migration_date: "2026-01-31"
---

# Release 02 Readme Ffm

> *From 📁 Miscellaneous | Source: `Project_Documentations/01_FOLDERS_FILES_MANAGEMENT/Release_02_README_FFM.md`*

---

# Guardian Agent Enterprise - Project Structure Map
## Release 02 - 2025-12-27 04:58

> Auto-generated file structure map after Matrix Demo implementation

## Statistics
- Generated: 2025-12-27T04:58:40.195796
- Excludes: backups, cache, logs, venv

## Structure

```
guardian_agent_enterprise/
├── Podman/
│   ├── infrastructure/
│   │   ├── Podman_containers/
│   │   │   ├── AI_Interfaces/
│   │   │   │   └── MCP_Server/
│   │   │   │       ├── README.md
│   │   │   │       ├── deploy.sh
│   │   │   │       └── guardian-mcp-pod.yaml
│   │   │   ├── Data_Bases/
│   │   │   │   ├── Mongodb_4.4/
│   │   │   │   │   ├── README.md
│   │   │   │   │   └── guardian-mongodb-pod.yaml
│   │   │   │   ├── Postgres/
│   │   │   │   │   ├── README.md
│   │   │   │   │   └── guardian-postgres-pod.yaml
│   │   │   │   ├── Redis/
│   │   │   │   │   ├── README.md
│   │   │   │   │   └── guardian-redis-pod.yaml
│   │   │   │   ├── README.md
│   │   │   │   ├── deploy.sh
│   │   │   │   ├── status.sh
│   │   │   │   └── teardown.sh
│   │   │   ├── Full/
│   │   │   │   ├── Config/
│   │   │   │   │   └── .env.podman
│   │   │   │   ├── Pods/
│   │   │   │   │   └── guardian-full-pod.yaml
│   │   │   │   ├── Scripts/
│   │   │   │   │   ├── deploy.sh
│   │   │   │   │   ├── remote-deploy.sh
│   │   │   │   │   ├── status.sh
│   │   │   │   │   └── teardown.sh
│   │   │   │   └── README.md
│   │   │   ├── GA_Light/
│   │   │   │   ├── Config/
│   │   │   │   │   └── .env.podman
│   │   │   │   ├── Pods/
│   │   │   │   │   └── guardian-light-pod.yaml
│   │   │   │   └── Scripts/
│   │   │   │       ├── deploy.sh
│   │   │   │       ├── status.sh
│   │   │   │       └── teardown.sh
│   │   │   ├── Jenkins/
│   │   │   │   ├── Master/
│   │   │   │   │   ├── README.md
│   │   │   │   │   ├── deploy.sh
│   │   │   │   │   ├── guardian-jenkins-master-pod.yaml
│   │   │   │   │   └── jenkins.yaml
│   │   │   │   ├── Slave_1/
│   │   │   │   │   ├── README.md
│   │   │   │   │   ├── deploy.sh
│   │   │   │   │   └── guardian-jenkins-slave-1.yaml
│   │   │   │   ├── Slave_2/
│   │   │   │   │   ├── README.md
│   │   │   │   │   ├── deploy.sh
│   │   │   │   │   └── guardian-jenkins-slave-2.yaml
│   │   │   │   └── Slave_3/
│   │   │   │       ├── README.md
│   │   │   │       ├── deploy.sh
│   │   │   │       └── guardian-jenkins-slave-3.yaml
│   │   │   └── Observability/
│   │   │       ├── Devlake/
│   │   │       │   ├── README.md
│   │   │       │   ├── deploy.sh
│   │   │       │   └── guardian-devlake-pod.yaml
│   │   │       ├── Flower/
│   │   │       │   ├── README.md
│   │   │       │   ├── deploy.sh
│   │   │       │   └── guardian-flower-pod.yaml
│   │   │       ├── Grafana/
│   │   │       │   ├── README.md
│   │   │       │   ├── deploy.sh
│   │   │       │   └── guardian-grafana-pod.yaml
│   │   │       └── Prometheus/
│   │   │           ├── README.md
│   │   │           ├── deploy.sh
│   │   │           ├── guardian-prometheus-pod.yaml
│   │   │           └── prometheus.yml
│   │   ├── docker/
│   │   │   ├── Dockerfile.api
│   │   │   └── Dockerfile.mcp
│   │   ├── examples/
│   │   │   ├── README_LLM_INTEGRATION.md
│   │   │   ├── claude_assistant.py
│   │   │   ├── gemini_assistant.py
│   │   │   ├── gpt4_assistant.py
│   │   │   └── mcp_client_test.py
│   │   ├── networks/
│   │   │   └── create-network.sh
│   │   ├── remediation_scripts/
│   │   │   ├── 1_fix_kms_public_keys.sh
│   │   │   ├── 2_enable_cloudtrail.sh
│   │   │   ├── 3_enable_aws_config.sh
│   │   │   ├── 4_create_iam_password_policy.sh
│   │   │   ├── 5_fix_dynamodb_tables.sh
│   │   │   └── README.md
│   │   ├── scripts/
│   │   │   ├── analyze_test_coverage.py
│   │   │   ├── deploy-ecs.sh
│   │   │   ├── export_mongodb_to_powerbi.py
│   │   │   ├── export_to_excel.py
│   │   │   ├── generate_reports.py
│   │   │   ├── init_venv.sh
│   │   │   ├── list_gemini_models.py
│   │   │   ├── reorganize_by_aws_categories.py
│   │   │   ├── run-api-local.py
│   │   │   ├── run-with-podman.sh
│   │   │   ├── run_e2e_tests.sh
│   │   │   ├── run_isolated_tests.sh
│   │   │   ├── run_real_test.sh
│   │   │   ├── start-celery-worker.sh
│   │   │   ├── start-flower.sh
│   │   │   ├── start_mcp_podman.sh
│   │   │   ├── test-services.sh
│   │   │   ├── test_gemini_quick.py
│   │   │   ├── validate_environment.py
│   │   │   └── validate_results.py
│   │   ├── terraform/
│   │   │   └── ecs-fargate/
│   │   │       ├── README_SCALABLE_ARCHITECTURE.md
│   │   │       ├── ecs.tf
│   │   │       ├── main.tf
│   │   │       ├── outputs.tf
│   │   │       ├── terraform.tfvars.example
│   │   │       └── variables.tf
│   │   ├── volumes/
│   │   │   └── create-volumes.sh
│   │   ├── .env
│   │   ├── README.md
│   │   ├── docker-compose.api.yml
│   │   ├── docker-compose.ecs-fargate.yml
│   │   ├── docker-compose.mcp.yml
│   │   ├── docker-compose.podman.yml
│   │   ├── playground-1.mongodb.js
│   │   ├── poetry.lock
│   │   ├── pytest_isolated.ini
│   │   └── run_api.py
│   ├── Containerfile
│   ├── README.md
│   ├── guardian-pod.yaml
│   └── setup_podman.sh
├── Project_Documentations/
│   ├── 01_Folders_Files_Maps_FFM/
│   │   ├── Release_00_README_FFM.md
│   │   └── Release_01_README_FFM.md
│   ├── 02_Testing/
│   │   ├── Mocks/
│   │   │   ├── DATA_SEEDING_STRATEGY.md
│   │   │   ├── LOCALSTACK_GUIDE.md
│   │   │   ├── MATRIX_ARCHITECTURE.md
│   │   │   ├── PRISM_SCENARIOS.md
│   │   │   └── README.md
│   │   ├── e2e/
│   │   │   ├── ATDD.md
│   │   │   └── README.md
│   │   ├── integration/
│   │   │   └── ATDD.md
│   │   ├── performance/
│   │   │   └── README.md
│   │   ├── security/
│   │   │   └── README.md
│   │   ├── stress/
│   │   │   └── README.md
│   │   ├── unit/
│   │   │   ├── ATDD_API.md
│   │   │   ├── ATDD_CLI.md
│   │   │   ├── ATDD_GUARDIAN_AGENT.md
│   │   │   ├── ATDD_GUARDIAN_CLI_GO.md
│   │   │   └── ATDD_MCP.md
│   │   ├── PIRAMIDE_TESTES_EC2.md
│   │   ├── README.md
│   │   ├── README_TESTES_AWS_REAL.md
│   │   ├── TESTE_PRATICO_INTELLIGENCE.sh
│   │   ├── TESTING_INVENTORY.md
│   │   ├── TESTING_ISOLATED_SOLUTION.md
│   │   └── TEST_PYRAMID.md
│   ├── AS-IS/
│   │   └── README.md
│   ├── Historical/
│   │   ├── PHASE_2_1_MIGRATION_REPORT.md
│   │   ├── PHASE_2_2_IMPLEMENTATION_PLAN.md
│   │   ├── PHASE_2_2_WALKTHROUGH.md
│   │   ├── SESSION_2025_12_20_COMPLETE_WALKTHROUGH.md
│   │   ├── SESSION_2025_12_20_EPIC_WALKTHROUGH.md
│   │   ├── SESSION_2025_12_20_FINAL_WALKTHROUGH.md
│   │   ├── SESSION_2025_12_20_WALKTHROUGH.md
│   │   ├── WORK_LOG_PHASE2.md
│   │   └── worklogs_tasks_fases.md
│   ├── NotebookLM/
│   │   ├── 01_PROJECT_OVERVIEW.md
│   │   ├── 02_CODE_STRUCTURE.md
│   │   ├── 03_CODING_RULES.md
│   │   ├── 04_TESTING_GUIDE.md
│   │   ├── 05_SCANNER_PATTERNS.md
│   │   ├── 06_IDENTITY_MODULE.md
│   │   ├── 07_MEMORY_MODULE.md
│   │   ├── 08_MATRIX_CORE.md
│   │   ├── 09_EXECUTION_CLI.md
│   │   ├── 10_INFRA_DEPLOYMENT.md
│   │   ├── 11_TEST_LAYERS.md
│   │   ├── 12_PLATFORM_IDENTITY.md
│   │   ├── 13_VISUAL_SOVEREIGNTY.md
│   │   └── README.md
│   ├── PENDENCIAS/
│   │   └── README.md
│   ├── TO-BE/
│   │   └── README.md
│   ├── Technical/
│   │   ├── BOTO3_COVERAGE_ANALYSIS.md
│   │   ├── BOTO3_COVERAGE_REPORT.md
│   │   ├── CI_CD_DOCUMENTATION.md
│   │   ├── coding_standards.md
│   │   ├── jenkins_documentation.md
│   │   └── poetry_requirements_sync.md
│   ├── architecture/
│   │   ├── AI_AGENT_ARCHITECTURE_GUIDE.md
│   │   ├── API_ARCHITECTURE_GUIDE.md
│   │   ├── ARQUITETURA_COMPLETA_v3.0.md
│   │   ├── CONTAINER_ARCHITECTURE.md
│   │   ├── EC2_ARCHITECTURE_DIAGRAMS.md
│   │   ├── MCP_ARCHITECTURE_GUIDE.md
│   │   ├── ORGANIZATIONS_ARCHITECTURE.md
│   │   ├── SCALABLE_ARCHITECTURE_GUIDE.md
│   │   ├── SCANNER_ARCHITECTURE.md
│   │   ├── WORKFLOW_CI_CD.md
│   │   ├── total_reference_architecture.md
│   │   └── total_reference_architecture_v3.5.md
│   ├── components/
│   │   └── MEMORY_MODULE.md
│   ├── design/
│   │   ├── 01_REFERENCE_ARCHITECTURE.md
│   │   ├── 02_ASSESSMENT_GAPS.md
│   │   ├── 03_IMPLEMENTATION_PLAN_MATURITY.md
│   │   ├── 04_CI_QA_CD_STRATEGY.md
│   │   ├── 04_COMPONENT_ARCHITECTURE.md
│   │   ├── 05_MATRIX_ARCHITECTURE_PHASE4.md
│   │   ├── 05_SOLID_ADHERENCE_REPORT.md
│   │   ├── 06_IDENTITY_CONTROLLER_ANALYSIS.md
│   │   ├── 06_SOLID_REFATORING_PLAN.md
│   │   ├── 07_PULL_REQUEST_SOLID.md
│   │   ├── 07_STS_BREAKGLASS_PROTOCOL.md
│   │   ├── 08_PHASE4_IMPLEMENTATION_STATUS.md
│   │   ├── 09_PHASE4_WALKTHROUGH.md
│   │   ├── 10_MATRIX_SCRIBE_MANUAL.md
│   │   ├── 11_PLATFORM_IDENTITY.md
│   │   ├── 13_OPTIMIZATION_GRPC.md
│   │   ├── 14_ADMIN_SOVEREIGNTY.md
│   │   ├── 15_CLI_SUPREME_COMMAND.md
│   │   ├── 16_VISUAL_SOVEREIGNTY.md
│   │   ├── BOTO3_COVERAGE_ANALYSIS.md
│   │   ├── BOTO3_COVERAGE_REPORT.md
│   │   ├── BOTO3_IMPLEMENTATION_TASKS.md
│   │   ├── TEST_COVERAGE_IMPROVEMENT_PLAN.md
│   │   ├── WORK_LOG_PHASE1.md
│   │   ├── WORK_LOG_PHASE2.md
│   │   ├── uncategorized_inventory.md
│   │   └── worklogs_tasks_fases.md
│   ├── guides/
│   │   ├── API_README.md
│   │   ├── CELERY_PODMAN_OPTIONS.md
│   │   ├── COMO_ACESSAR_DADOS_GUARDIAN.md
│   │   ├── DEVELOPMENT_GUIDE.md
│   │   ├── ECS_FARGATE_DEPLOYMENT_GUIDE.md
│   │   ├── ENV_TEMPLATE.txt
│   │   ├── EXEMPLO_COMPLETO_LIST_USER_TAGS.md
│   │   ├── EXPLICACAO_BUILD_MCP.md
│   │   ├── FRAMEWORK_COMPLIANCE_EXAMPLE.md
│   │   ├── GEMINI_QUICKSTART.md
│   │   ├── GUIA_REFATORACAO_HELPERS.md
│   │   ├── Guardian_Agent_API_Postman_Collection.json
│   │   ├── MCP_LLM_INTEGRATION_GUIDE.md
│   │   ├── MCP_OPERATIONS_MANUAL.md
│   │   ├── MCP_PODMAN_GUIDE.md
│   │   ├── MCP_TROUBLESHOOTING_GUIDE.md
│   │   ├── MCP_USAGE_GUIDE.md
│   │   ├── MONGODB_CONNECTION_GUIDE.md
│   │   ├── ONDE_SAO_ARMAZENADOS_RECURSOS_EC2.md
│   │   ├── PERFORMANCE_OPTIMIZATION_GUIDE.md
│   │   ├── PODMAN_LOCAL_SETUP.md
│   │   ├── REPORTS_TROUBLESHOOTING.md
│   │   ├── START_HERE.md
│   │   └── SWAGGER_API_DEVELOPER_GUIDE.md
│   ├── planning/
│   │   ├── CHECKLIST_IMPLEMENTACAO_FINAL.md
│   │   ├── IAM_REFACTORING_PLAN.md
│   │   ├── IMPLEMENTATION_PHASES_DETAILED.md
│   │   ├── ORGANIZATIONS_REFACTORING_PLAN.md
│   │   ├── PLANO_IMPLEMENTACAO_FASE1_CONSOLIDACAO_REFINAMENTO.md
│   │   ├── PROPOSTA_ESTRUTURA_CATEGORIAS.md
│   │   ├── PROPOSTA_IMPLEMENTACAO_GET_METHODS.md
│   │   ├── PROXIMOS_SCANNERS_FILA.md
│   │   └── TAREFAS_IMPLEMENTACAO_FASE1_SEQUENCIAL.md
│   ├── reports/
│   │   ├── ANALISE_CLOUDTRAIL_DESCRIBE_VIABILIDADE.md
│   │   ├── ANALISE_ECS_ECR_CONTAINERS_VIABILIDADE.md
│   │   ├── ANALISE_EKS_KUBERNETES_VIABILIDADE.md
│   │   ├── ANALISE_IAM_LIST_GET_INTELLIGENCE.md
│   │   ├── ANALISE_IMPACTO_SISTEMICO.md
│   │   ├── ANALISE_KMS_LIST_GET_VIABILIDADE.md
│   │   ├── ANALISE_KMS_VIABILIDADE_COMPLETA.md
│   │   ├── ANALISE_LAMBDA_LIST_GET_VIABILIDADE.md
│   │   ├── ANALISE_ORGANIZATIONS_VIABILIDADE.md
│   │   ├── ANALISE_PROFUNDA_SERVICOS_CRITICOS.md
│   │   ├── ANALISE_PROXIMOS_SCANNERS_VIABILIDADE.md
│   │   ├── ANALISE_RDS_DESCRIBE_GET_VIABILIDADE.md
│   │   ├── ANALISE_S3_LIST_GET_VIABILIDADE.md
│   │   ├── ANALISE_SECURITY_HUB_VIABILIDADE.md
│   │   ├── ANALISE_VIABILIDADE_FASE1_CONSOLIDACAO_REFINAMENTO.md
│   │   ├── ANALISE_VIABILIDADE_FASE2_APROFUNDAMENTO_INTELIGENCIA.md
│   │   ├── ANALISE_VIABILIDADE_PROXIMOS_SCANNERS_FASE2.md
│   │   ├── COMPARACAO_EC2_IAM_INTELLIGENCE.md
│   │   ├── DELIVERABLES_SUMMARY.md
│   │   ├── DEMONSTRACAO_INTELLIGENCE_PATTERN.md
│   │   ├── DUAL_WRITE_IMPLEMENTATION_REPORT.md
│   │   ├── EC2_REFACTORING.md
│   │   ├── EXEMPLO_REAL_INTELLIGENCE_GUARDIAN_AGENT.md
│   │   ├── FASE1_IMPLEMENTATION_REPORT.md
│   │   ├── GEMINI_INTEGRATION_CHANGELOG.md
│   │   ├── GUARDIAN_AGENT_SCAN_COMPLETO.xlsx
│   │   ├── IMPLEMENTACAO_ANALISE_10_COMPLETA.md
│   │   ├── IMPLEMENTACAO_ANALISE_7_COMPLETA.md
│   │   ├── IMPLEMENTACAO_ANALISE_8_COMPLETA.md
│   │   ├── IMPLEMENTACAO_ANALISE_9_COMPLETA.md
│   │   ├── IMPLEMENTACAO_API_GATEWAY_SCANNER.md
│   │   ├── IMPLEMENTACAO_CLOUDTRAIL_DESCRIBE_METHODS.md
│   │   ├── IMPLEMENTACAO_COMPLETA_33_METODOS.md
│   │   ├── IMPLEMENTACAO_CONFIG_SCANNER.md
│   │   ├── IMPLEMENTACAO_DYNAMODB_SCANNER.md
│   │   ├── IMPLEMENTACAO_ECS_ECR_CONTAINERS_METHODS.md
│   │   ├── IMPLEMENTACAO_EKS_KUBERNETES_METHODS.md
│   │   ├── IMPLEMENTACAO_GET_METHODS_COMPLETA.md
│   │   ├── IMPLEMENTACAO_IAM_GET_METHODS.md
│   │   ├── IMPLEMENTACAO_KMS_LIST_GET_METHODS.md
│   │   ├── IMPLEMENTACAO_LAMBDA_LIST_GET_METHODS.md
│   │   ├── IMPLEMENTACAO_ORGANIZATIONS_METHODS.md
│   │   ├── IMPLEMENTACAO_RDS_DESCRIBE_METHODS.md
│   │   ├── IMPLEMENTACAO_ROUTE53_SCANNER.md
│   │   ├── IMPLEMENTACAO_S3_GET_METHODS.md
│   │   ├── IMPLEMENTACAO_SECRETS_MANAGER_SCANNER.md
│   │   ├── IMPLEMENTACAO_SECURITY_HUB_METHODS.md
│   │   ├── INDEX_SCAN_COMPLETO.md
│   │   ├── NIVEL_ATUAL_SCANNER_INTELLIGENCE.md
│   │   ├── RELATORIO_CONSOLIDADO_9_ANALISES.md
│   │   ├── RELATORIO_FINAL_7_ANALISES.md
│   │   ├── RELATORIO_FINAL_8_ANALISES_COMPLETO.md
│   │   ├── RESUMO_FINAL_SESSAO_v3.2.md
│   │   ├── SCANNER_REFACTORING_SUMMARY.md
│   │   ├── SCAN_COMPLETO_REPORT.md
│   │   ├── SUMARIO_3_ANALISES_EC2.md
│   │   ├── SUMARIO_3_SCANNERS_NIVEL_4.md
│   │   ├── SUMARIO_4_SCANNERS_NIVEL_4.md
│   │   ├── SUMARIO_5_SCANNERS_NIVEL_4.md
│   │   ├── SUMARIO_6_SCANNERS_NIVEL_4.md
│   │   ├── SUMARIO_7_SCANNERS_NIVEL_4.md
│   │   ├── SUMARIO_9_SCANNERS_NIVEL_4.md
│   │   ├── SUMARIO_ANALISES_TIER2.md
│   │   ├── SUMARIO_FINAL_COMPLETO.md
│   │   ├── SUMARIO_FINAL_TODAS_IMPLEMENTACOES.md
│   │   ├── SUMARIO_SESSAO_COMPLETA_2025-10-23.md
│   │   ├── VALIDATION_SUMMARY.md
│   │   ├── VERIFICACAO_VPC_METODOS_IMPLEMENTADOS.md
│   │   └── data_analysis.xlsx
│   ├── schemas/
│   │   ├── ec2_instance_schema.json
│   │   ├── ec2_security_group_schema.json
│   │   ├── ec2_snapshot_schema.json
│   │   ├── ec2_subnet_schema.json
│   │   ├── ec2_volume_schema.json
│   │   ├── ec2_vpc_schema.json
│   │   ├── guardian-agent-api-spec.yaml
│   │   ├── iam_group_schema.json
│   │   ├── iam_instance_profile_schema.json
│   │   ├── iam_oidc_provider_schema.json
│   │   ├── iam_policy_schema.json
│   │   ├── iam_role_schema.json
│   │   ├── iam_saml_provider_schema.json
│   │   ├── iam_server_certificate_schema.json
│   │   ├── iam_user_schema.json
│   │   ├── iam_virtual_mfa_device_schema.json
│   │   └── s3_bucket_schema.json
│   ├── standards/
│   │   ├── GOLANG_CODING_STANDARDS.md
│   │   └── PYTHON_CODING_STANDARDS.md
│   ├── vcomp/
│   │   ├── cmd/
│   │   │   └── vcomp/
│   │   │       └── main.go
│   │   ├── pkg/
│   │   │   ├── compiler/
│   │   │   │   ├── compiler.go
│   │   │   │   └── runtime.go
│   │   │   ├── gen/
│   │   │   │   └── codegen.go
│   │   │   ├── lex/
│   │   │   │   └── lexer.go
│   │   │   └── parse/
│   │   │       └── parser.go
│   │   ├── go.mod
│   │   ├── lineuve
│   │   ├── lineuve.lin
│   │   ├── lineuve.ll
│   │   ├── lineuve.s
│   │   ├── lineuve_arm
│   │   ├── lineuve_x86
│   │   ├── runtime.o
│   │   └── vcomp
│   ├── CHANGELOG.md
│   ├── INDEX.md
│   ├── PROJECT_STRUCTURE.md
│   ├── README_AI.md
│   └── ROOT.md
├── certs/
│   ├── ca.crt
│   ├── ca.key
│   ├── ca.srl
│   ├── client.crt
│   ├── client.csr
│   ├── client.key
│   ├── server.crt
│   ├── server.csr
│   └── server.key
├── examples/
│   ├── README_LLM_INTEGRATION.md
│   ├── claude_assistant.py
│   ├── gemini_assistant.py
│   ├── gpt4_assistant.py
│   └── mcp_client_test.py
├── infrastructure/
│   ├── AWS/
│   │   ├── AWS_CLI/
│   │   ├── Cloudformation/
│   │   └── Terraform/
│   │       ├── Categories/
│   │       ├── S3/
│   │       └── ecs-fargate/
│   │           ├── README_SCALABLE_ARCHITECTURE.md
│   │           ├── ecs.tf
│   │           ├── main.tf
│   │           ├── outputs.tf
│   │           ├── terraform.tfvars.example
│   │           └── variables.tf
│   ├── Monitoring/
│   │   ├── Grafana/
│   │   └── Prometheus/
│   ├── docker/
│   │   ├── compose/
│   │   │   └── docker-compose.yml
│   │   ├── docker/
│   │   │   ├── Dockerfile.api
│   │   │   ├── Dockerfile.mcp
│   │   │   ├── Dockerfile.worker
│   │   │   ├── docker-compose.api.yml
│   │   │   ├── docker-compose.ci.yml
│   │   │   ├── docker-compose.e2e-override.yml
│   │   │   ├── docker-compose.ecs-fargate.yml
│   │   │   ├── docker-compose.full.yml
│   │   │   ├── docker-compose.mcp.yml
│   │   │   └── docker-compose.podman.yml
│   │   ├── dockerfiles/
│   │   │   ├── Dockerfile.api
│   │   │   ├── Dockerfile.matrix
│   │   │   ├── Dockerfile.mcp
│   │   │   └── Dockerfile.worker
│   │   ├── docs/
│   │   │   ├── QUICK_START.md
│   │   │   └── README.md
│   │   └── scripts/
│   │       ├── build.sh
│   │       ├── start.sh
│   │       └── stop.sh
│   ├── kubernetes/
│   │   ├── docs/
│   │   │   ├── QUICK_START.md
│   │   │   └── README.md
│   │   ├── manifests/
│   │   │   ├── deployments/
│   │   │   │   ├── api-gateway.yaml
│   │   │   │   ├── celery-worker.yaml
│   │   │   │   ├── mcp-server.yaml
│   │   │   │   ├── mongodb.yaml
│   │   │   │   └── redis.yaml
│   │   │   ├── ingress/
│   │   │   ├── services/
│   │   │   │   ├── api-gateway-svc.yaml
│   │   │   │   ├── mcp-server-svc.yaml
│   │   │   │   ├── mongodb-svc.yaml
│   │   │   │   └── redis-svc.yaml
│   │   │   ├── configmap.yaml
│   │   │   ├── namespace.yaml
│   │   │   └── secrets.yaml
│   │   └── scripts/
│   │       ├── deploy.sh
│   │       └── undeploy.sh
│   ├── monitoring/
│   │   └── grafana/
│   │       └── dashboards/
│   │           ├── README.md
│   │           └── test-dashboard.json
│   └── podman/
│       ├── compose/
│       ├── docs/
│       │   ├── PODMAN_DEPLOYMENT.md
│       │   ├── QUICK_START.md
│       │   └── README.md
│       ├── pod/
│       └── scripts/
│           ├── build.sh
│           ├── start.sh
│           └── stop.sh
├── jenkins/
│   ├── Templates/
│   │   ├── Guardian_API_Tests/
│   │   │   ├── config.xml
│   │   │   └── metadata.txt
│   │   └── configs/
│   │       ├── all_units_config.xml
│   │       ├── clean_config.xml
│   │       └── core_config.xml
│   ├── Jenkinsfile.ai_agent
│   ├── Jenkinsfile.all_units
│   ├── Jenkinsfile.analyzer
│   ├── Jenkinsfile.api
│   ├── Jenkinsfile.e2e
│   ├── Jenkinsfile.e2e.ecs
│   ├── Jenkinsfile.e2e.podman
│   ├── Jenkinsfile.integration
│   ├── Jenkinsfile.mcp
│   ├── Jenkinsfile.scanner
│   ├── bootstrap_builds.py
│   ├── config.e2e.ecs.xml
│   ├── config.e2e.podman.xml
│   ├── config.e2e.xml
│   ├── create_jobs.sh
│   ├── create_modular_jobs.py
│   └── trigger_test.py
├── scripts/
│   ├── analysis/
│   │   └── boto3_coverage_checker.py
│   ├── ops/
│   │   └── matrix_health_check.py
│   ├── performance/
│   │   ├── flight_oracle.py
│   │   ├── flight_secure.py
│   │   ├── flight_supreme.py
│   │   ├── flight_test.py
│   │   └── generate_cost_load.py
│   ├── analyze_test_coverage.py
│   ├── deploy-ecs.sh
│   ├── deploy_job.py
│   ├── deploy_remote_jenkins_job.py
│   ├── export_mongodb_to_powerbi.py
│   ├── export_to_excel.py
│   ├── generate_e2e_config.py
│   ├── generate_e2e_ecs_config.py
│   ├── generate_e2e_podman_config.py
│   ├── generate_reports.py
│   ├── init_venv.sh
│   ├── list_gemini_models.py
│   ├── migrate_tests_colocation.py
│   ├── pilot_migration.py
│   ├── pre-commit.sh
│   ├── remote_sync.sh
│   ├── reorganize_by_aws_categories.py
│   ├── run-api-local.py
│   ├── run-with-podman.sh
│   ├── run_api.py
│   ├── run_coverage.sh
│   ├── run_e2e_podman.sh
│   ├── run_e2e_tests.sh
│   ├── run_isolated_tests.sh
│   ├── run_real_test.sh
│   ├── start-celery-worker.sh
│   ├── start-flower.sh
│   ├── start_mcp_podman.sh
│   ├── test-services.sh
│   ├── test_gemini_quick.py
│   ├── trigger_remote_build.py
│   ├── update_job.py
│   ├── validate_environment.py
│   └── validate_results.py
├── src/
│   ├── api/
│   │   ├── core/
│   │   │   ├── __init__.py
│   │   │   └── config.py
│   │   ├── middleware/
│   │   │   ├── __init__.py
│   │   │   ├── auth.py
│   │   │   ├── authorization.py
│   │   │   ├── rate_limit.py
│   │   │   └── security.py
│   │   ├── routes/
│   │   │   ├── __init__.py
│   │   │   ├── admin.py
│   │   │   ├── auth.py
│   │   │   ├── compliance.py
│   │   │   ├── findings.py
│   │   │   ├── reports.py
│   │   │   ├── resources.py
│   │   │   └── scans.py
│   │   ├── services/
│   │   │   ├── __init__.py
│   │   │   ├── auth_service.py
│   │   │   ├── ca_service.py
│   │   │   ├── findings_service.py
│   │   │   ├── jwt_handler.py
│   │   │   ├── resource_analyzer.py
│   │   │   ├── resource_analyzer_factory.py
│   │   │   └── scan_orchestrator.py
│   │   ├── tasks/
│   │   │   ├── __init__.py
│   │   │   └── scan_tasks.py
│   │   ├── __init__.py
│   │   └── main.py
│   ├── cli/
│   │   ├── commands/
│   │   │   ├── __init__.py
│   │   │   ├── compliance.py
│   │   │   ├── config.py
│   │   │   ├── list_cmd.py
│   │   │   ├── report.py
│   │   │   └── scan.py
│   │   ├── docs/
│   │   │   ├── CATEGORIES.md
│   │   │   ├── COMMANDS.md
│   │   │   ├── README.md
│   │   │   ├── SCANNERS_TABLE.md
│   │   │   └── WALKTHROUGH.md
│   │   ├── utils/
│   │   │   ├── __init__.py
│   │   │   ├── categories.py
│   │   │   └── output.py
│   │   ├── __init__.py
│   │   ├── agent_interactive_shell.py
│   │   ├── main.py
│   │   └── scanners.py
│   ├── guardian_agent/
│   │   ├── ai_agent/
│   │   │   ├── arbitration/
│   │   │   │   ├── __init__.py
│   │   │   │   └── conflict_arbiter.py
│   │   │   ├── auto_remediation/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── action_executor.py
│   │   │   │   ├── approval_workflow.py
│   │   │   │   ├── auto_remediation_engine.py
│   │   │   │   ├── remediation_rules.py
│   │   │   │   └── rollback_manager.py
│   │   │   ├── cells/
│   │   │   │   ├── data/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   └── data_cell_controller.py
│   │   │   │   ├── execution/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   └── shadow_executor.py
│   │   │   │   ├── identity/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── break_glass_protocol.py
│   │   │   │   │   ├── identity_controller.py
│   │   │   │   │   ├── profile_registry.py
│   │   │   │   │   └── sts_token_manager.py
│   │   │   │   ├── network/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   └── network_cell_controller.py
│   │   │   │   ├── __init__.py
│   │   │   │   └── cell_controller.py
│   │   │   ├── core/
│   │   │   │   └── ai_agent_core.py
│   │   │   ├── data_pipeline/
│   │   │   │   ├── label_generator.py
│   │   │   │   └── ml_data_pipeline.py
│   │   │   ├── fast_path/
│   │   │   │   ├── __init__.py
│   │   │   │   └── fast_path_detector.py
│   │   │   ├── infrastructure/
│   │   │   │   └── ml_infrastructure.py
│   │   │   ├── memory/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── episodic_memory.py
│   │   │   │   ├── external_validators.py
│   │   │   │   ├── memory_consolidator.py
│   │   │   │   └── validation_types.py
│   │   │   ├── models/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── advanced_correlation.py
│   │   │   │   ├── ai_enhanced_compliance_calculator.py
│   │   │   │   ├── anomaly_detector.py
│   │   │   │   ├── baseline_models.py
│   │   │   │   ├── intelligent_correlator.py
│   │   │   │   └── predictive_compliance.py
│   │   │   ├── oracle/
│   │   │   │   ├── cost_predictor.py
│   │   │   │   └── pricing_engine.py
│   │   │   ├── orchestrator/
│   │   │   │   └── ml_orchestrator.py
│   │   │   ├── proto/
│   │   │   │   ├── matrix.proto
│   │   │   │   ├── matrix_pb2.py
│   │   │   │   └── matrix_pb2_grpc.py
│   │   │   ├── remediation/
│   │   │   │   └── preventive_rollback.py
│   │   │   ├── workers/
│   │   │   │   └── ml_background_workers.py
│   │   │   ├── TESTING_STRUCTURE.md
│   │   │   ├── __init__.py
│   │   │   ├── conftest.py
│   │   │   ├── llm_integration.py
│   │   │   ├── matrix_grpc_server.py
│   │   │   ├── matrix_pb2.py
│   │   │   ├── matrix_pb2_grpc.py
│   │   │   └── matrix_service.py
│   │   ├── analytics/
│   │   │   ├── __init__.py
│   │   │   └── compliance_engine.py
│   │   ├── analyzer/
│   │   │   ├── compliance/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── core.py
│   │   │   │   └── rules_factory.py
│   │   │   ├── __init__.py
│   │   │   └── compliance_calculator.py
│   │   ├── config/
│   │   │   ├── __init__.py
│   │   │   └── aws_categories.py
│   │   ├── core/
│   │   │   └── identity/
│   │   │       ├── cache.py
│   │   │       └── models.py
│   │   ├── interfaces/
│   │   │   ├── __init__.py
│   │   │   └── persistence.py
│   │   ├── middleware/
│   │   │   └── chaos_monkey.py
│   │   ├── scanner/
│   │   │   ├── analytics/
│   │   │   │   ├── search_and_data/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── cloudsearch.py
│   │   │   │   │   ├── cloudsearch_domain.py
│   │   │   │   │   ├── datazone.py
│   │   │   │   │   ├── firehose.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── omics.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── athena_scanner.py
│   │   │   │   ├── cleanroomsml_scanner.py
│   │   │   │   ├── cleanroomsservice_scanner.py
│   │   │   │   ├── dataexchange_scanner.py
│   │   │   │   ├── datapipeline_scanner.py
│   │   │   │   ├── elasticsearchservice_scanner.py
│   │   │   │   ├── glue_scanner.py
│   │   │   │   ├── gluedatabrew_scanner.py
│   │   │   │   ├── kafka_scanner.py
│   │   │   │   ├── kafkaconnect_scanner.py
│   │   │   │   ├── kinesis_scanner.py
│   │   │   │   ├── kinesisanalytics_scanner.py
│   │   │   │   ├── kinesisanalyticsv2_scanner.py
│   │   │   │   ├── kinesisvideo_scanner.py
│   │   │   │   ├── kinesisvideoarchivedmedia_scanner.py
│   │   │   │   ├── kinesisvideomedia_scanner.py
│   │   │   │   ├── kinesisvideosignalingchannels_scanner.py
│   │   │   │   ├── kinesisvideowebrtcstorage_scanner.py
│   │   │   │   ├── lakeformation_scanner.py
│   │   │   │   ├── opensearchingestion_scanner.py
│   │   │   │   ├── opensearchservice_scanner.py
│   │   │   │   ├── opensearchserviceserverless_scanner.py
│   │   │   │   └── quicksight_scanner.py
│   │   │   ├── app_integration/
│   │   │   │   ├── connectors/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── app_integrations.py
│   │   │   │   │   ├── appfabric.py
│   │   │   │   │   ├── appflow.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── eventbridge/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── buses.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── pipes.py
│   │   │   │   │   ├── scheduler.py
│   │   │   │   │   └── schemas.py
│   │   │   │   ├── sns/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── topics.py
│   │   │   │   ├── sqs/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── queues.py
│   │   │   │   └── workflow/
│   │   │   │       ├── __init__.py
│   │   │   │       ├── active_mq.py
│   │   │   │       ├── base_sub_scanner.py
│   │   │   │       ├── main.py
│   │   │   │       ├── mwaa.py
│   │   │   │       ├── step_functions.py
│   │   │   │       └── swf.py
│   │   │   ├── azure/
│   │   │   │   ├── network/
│   │   │   │   │   └── vnet_scanner.py
│   │   │   │   └── resource_groups.py
│   │   │   ├── blockchain/
│   │   │   │   ├── managed_blockchain/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── monitors.py
│   │   │   │   └── managed_blockchain_query/
│   │   │   │       ├── __init__.py
│   │   │   │       ├── base_sub_scanner.py
│   │   │   │       ├── main.py
│   │   │   │       └── queries.py
│   │   │   ├── business_applications/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── chime_scanner.py
│   │   │   │   ├── chimesdkidentity_scanner.py
│   │   │   │   ├── chimesdkmediapipelines_scanner.py
│   │   │   │   ├── chimesdkmeetings_scanner.py
│   │   │   │   ├── chimesdkmessaging_scanner.py
│   │   │   │   ├── chimesdkvoice_scanner.py
│   │   │   │   ├── codeconnections_scanner.py
│   │   │   │   ├── connect_scanner.py
│   │   │   │   ├── connectcampaignservice_scanner.py
│   │   │   │   ├── connectcampaignservicev2_scanner.py
│   │   │   │   ├── connectcases_scanner.py
│   │   │   │   ├── connectcontactlens_scanner.py
│   │   │   │   ├── connectparticipant_scanner.py
│   │   │   │   ├── connectwisdomservice_scanner.py
│   │   │   │   ├── mediaconnect_scanner.py
│   │   │   │   ├── pcaconnectorad_scanner.py
│   │   │   │   ├── privatecaconnectorforscep_scanner.py
│   │   │   │   ├── qconnect_scanner.py
│   │   │   │   ├── workdocs_scanner.py
│   │   │   │   ├── workmail_scanner.py
│   │   │   │   └── workmailmessageflow_scanner.py
│   │   │   ├── business_productivity/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   ├── customer_profiles.py
│   │   │   │   ├── end_user_messaging.py
│   │   │   │   ├── entity_resolution.py
│   │   │   │   ├── mail_manager.py
│   │   │   │   ├── main.py
│   │   │   │   ├── ses_v1.py
│   │   │   │   └── ses_v2.py
│   │   │   ├── compute/
│   │   │   │   ├── autoscaling/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── groups.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── containers/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── app_registry.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── ecr.py
│   │   │   │   │   ├── ecr_public.py
│   │   │   │   │   ├── image_builder.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── parallel_computing.py
│   │   │   │   │   └── serverless_repo.py
│   │   │   │   ├── ec2/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── advanced_compute.py
│   │   │   │   │   ├── advanced_network.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── capacity.py
│   │   │   │   │   ├── global_config.py
│   │   │   │   │   ├── hosts.py
│   │   │   │   │   ├── images.py
│   │   │   │   │   ├── import_export.py
│   │   │   │   │   ├── instances.py
│   │   │   │   │   ├── ipam.py
│   │   │   │   │   ├── mac.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── metadata.py
│   │   │   │   │   ├── network.py
│   │   │   │   │   ├── network_detailed.py
│   │   │   │   │   ├── network_insights.py
│   │   │   │   │   ├── network_security.py
│   │   │   │   │   ├── security.py
│   │   │   │   │   ├── snapshots.py
│   │   │   │   │   ├── storage_management.py
│   │   │   │   │   ├── tags.py
│   │   │   │   │   ├── verified_access.py
│   │   │   │   │   ├── volumes.py
│   │   │   │   │   └── vpc_advanced.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── applicationautoscaling_scanner.py
│   │   │   │   ├── apprunner_scanner.py
│   │   │   │   ├── autoscaling_scanner.py
│   │   │   │   ├── autoscalingplans_scanner.py
│   │   │   │   ├── batch_scanner.py
│   │   │   │   ├── ec2instanceconnect_scanner.py
│   │   │   │   ├── eks_scanner.py
│   │   │   │   ├── eksauth_scanner.py
│   │   │   │   ├── elasticbeanstalk_scanner.py
│   │   │   │   ├── emr_scanner.py
│   │   │   │   ├── emrcontainers_scanner.py
│   │   │   │   ├── emrserverless_scanner.py
│   │   │   │   ├── lambda_scanner.py
│   │   │   │   └── lightsail_scanner.py
│   │   │   ├── containers/
│   │   │   │   ├── ecs/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── clusters_services.py
│   │   │   │   │   ├── legacy_ecs_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── task_definitions.py
│   │   │   │   └── __init__.py
│   │   │   ├── database/
│   │   │   │   ├── aurora_dsql/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── clusters.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── odb/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── instances.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── billingandcostmanagementdashboards_scanner.py
│   │   │   │   ├── dax_scanner.py
│   │   │   │   ├── docdb_scanner.py
│   │   │   │   ├── docdbelastic_scanner.py
│   │   │   │   ├── dynamodb_scanner.py
│   │   │   │   ├── dynamodbstreams_scanner.py
│   │   │   │   ├── elasticache_scanner.py
│   │   │   │   ├── keyspaces_scanner.py
│   │   │   │   ├── keyspacesstreams_scanner.py
│   │   │   │   ├── memorydb_scanner.py
│   │   │   │   ├── neptune_scanner.py
│   │   │   │   ├── neptunedata_scanner.py
│   │   │   │   ├── neptunegraph_scanner.py
│   │   │   │   ├── qldb_scanner.py
│   │   │   │   ├── qldbsession_scanner.py
│   │   │   │   ├── rds_scanner.py
│   │   │   │   ├── rdsdataservice_scanner.py
│   │   │   │   ├── redshift_scanner.py
│   │   │   │   ├── redshiftdataapiservice_scanner.py
│   │   │   │   ├── redshiftserverless_scanner.py
│   │   │   │   ├── simpledb_scanner.py
│   │   │   │   ├── timestreaminfluxdb_scanner.py
│   │   │   │   ├── timestreamquery_scanner.py
│   │   │   │   └── timestreamwrite_scanner.py
│   │   │   ├── developer_tools/
│   │   │   │   ├── cloud9/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── environments.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── codeartifact/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── domains.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── codebuild/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── projects.py
│   │   │   │   ├── codecatalyst/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── spaces.py
│   │   │   │   ├── codecommit/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── repositories.py
│   │   │   │   ├── codedeploy/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── applications.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── codepipeline/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── pipelines.py
│   │   │   │   ├── observability/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── app_insights.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── devops_guru.py
│   │   │   │   │   ├── grafana.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── prometheus.py
│   │   │   │   ├── platform/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── proton.py
│   │   │   │   │   └── robomaker.py
│   │   │   │   ├── testing/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── canaries.py
│   │   │   │   │   ├── fault_injection.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── resilience_hub.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── codestarconnections_scanner.py
│   │   │   │   ├── codestarnotifications_scanner.py
│   │   │   │   └── xray_scanner.py
│   │   │   ├── end_user_computing/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── appstream_scanner.py
│   │   │   │   ├── workspaces_scanner.py
│   │   │   │   ├── workspacesinstances_scanner.py
│   │   │   │   ├── workspacesthinclient_scanner.py
│   │   │   │   └── workspacesweb_scanner.py
│   │   │   ├── financial/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   ├── finspace.py
│   │   │   │   ├── finspace_data.py
│   │   │   │   ├── main.py
│   │   │   │   ├── payment_crypto_control.py
│   │   │   │   └── payment_crypto_data.py
│   │   │   ├── game_tech/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   ├── deadline_cloud.py
│   │   │   │   ├── gamelift.py
│   │   │   │   ├── gamelift_streams.py
│   │   │   │   ├── main.py
│   │   │   │   └── simspace_weaver.py
│   │   │   ├── gcp/
│   │   │   │   └── network/
│   │   │   │       └── vpc_scanner.py
│   │   │   ├── gen_ai/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── a2i.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   ├── chatbot.py
│   │   │   │   ├── legacy_ml.py
│   │   │   │   ├── main.py
│   │   │   │   ├── qapps.py
│   │   │   │   └── qbusiness.py
│   │   │   ├── iot/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── greengrass_scanner.py
│   │   │   │   ├── greengrassv2_scanner.py
│   │   │   │   ├── iot1clickdevices_scanner.py
│   │   │   │   ├── iot1clickprojects_scanner.py
│   │   │   │   ├── iot_scanner.py
│   │   │   │   ├── iotanalytics_scanner.py
│   │   │   │   ├── iotdataplane_scanner.py
│   │   │   │   ├── iotdeviceadvisor_scanner.py
│   │   │   │   ├── iotevents_scanner.py
│   │   │   │   ├── ioteventsdata_scanner.py
│   │   │   │   ├── iotfleethub_scanner.py
│   │   │   │   ├── iotfleetwise_scanner.py
│   │   │   │   ├── iotjobsdataplane_scanner.py
│   │   │   │   ├── iotsitewise_scanner.py
│   │   │   │   ├── iotthingsgraph_scanner.py
│   │   │   │   ├── iottwinmaker_scanner.py
│   │   │   │   ├── iotwireless_scanner.py
│   │   │   │   └── managedintegrationsforiotdevicemanagement_scanner.py
│   │   │   ├── location/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   ├── location_base.py
│   │   │   │   ├── main.py
│   │   │   │   ├── maps_v2.py
│   │   │   │   ├── places_v2.py
│   │   │   │   └── routes_v2.py
│   │   │   ├── machine_learning/
│   │   │   │   ├── bedrock/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── custom_models.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── braket/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── devices.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── comprehend/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── entity_recognizers.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── polly/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── lexicons.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── rekognition/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── collections.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── transcribe/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── transcription_jobs.py
│   │   │   │   ├── translate/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── text_translation_jobs.py
│   │   │   │   ├── voiceid/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── domains.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── agentsforbedrock_scanner.py
│   │   │   │   ├── agentsforbedrockruntime_scanner.py
│   │   │   │   ├── bedrockagentcorecontrolplanefrontinglayer_scanner.py
│   │   │   │   ├── bedrockagentcoredataplanefrontinglayer_scanner.py
│   │   │   │   ├── bedrockruntime_scanner.py
│   │   │   │   ├── codeguruprofiler_scanner.py
│   │   │   │   ├── codegurureviewer_scanner.py
│   │   │   │   ├── comprehendmedical_scanner.py
│   │   │   │   ├── dataautomationforbedrock_scanner.py
│   │   │   │   ├── elasticinference_scanner.py
│   │   │   │   ├── forecast_scanner.py
│   │   │   │   ├── forecastquery_scanner.py
│   │   │   │   ├── forecastqueryservice_scanner.py
│   │   │   │   ├── forecastservice_scanner.py
│   │   │   │   ├── frauddetector_scanner.py
│   │   │   │   ├── kendra_scanner.py
│   │   │   │   ├── kendraranking_scanner.py
│   │   │   │   ├── lexmodelsv2_scanner.py
│   │   │   │   ├── lexruntimeservice_scanner.py
│   │   │   │   ├── lexruntimev2_scanner.py
│   │   │   │   ├── lookoutequipment_scanner.py
│   │   │   │   ├── lookoutforvision_scanner.py
│   │   │   │   ├── lookoutmetrics_scanner.py
│   │   │   │   ├── lookoutvision_scanner.py
│   │   │   │   ├── personalize_scanner.py
│   │   │   │   ├── personalizeevents_scanner.py
│   │   │   │   ├── personalizeruntime_scanner.py
│   │   │   │   ├── polly_scanner.py
│   │   │   │   ├── rekognition_scanner.py
│   │   │   │   ├── runtimeforbedrockdataautomation_scanner.py
│   │   │   │   ├── sagemaker_scanner.py
│   │   │   │   ├── sagemakeredgemanager_scanner.py
│   │   │   │   ├── sagemakerfeaturestoreruntime_scanner.py
│   │   │   │   ├── sagemakergeospatial_scanner.py
│   │   │   │   ├── sagemakergeospatialcapabilities_scanner.py
│   │   │   │   ├── sagemakermetrics_scanner.py
│   │   │   │   ├── sagemakerruntime_scanner.py
│   │   │   │   ├── textract_scanner.py
│   │   │   │   ├── transcribe_scanner.py
│   │   │   │   └── translate_scanner.py
│   │   │   ├── management/
│   │   │   │   ├── account/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── settings.py
│   │   │   │   ├── audit_manager/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── assessments.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── billing/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── data.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── billing_conductor/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── groups.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── cloudtrail/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── legacy_cloudtrail_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── trails.py
│   │   │   │   ├── configservice/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── delivery_channels.py
│   │   │   │   │   ├── legacy_configservice_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── recorder_status.py
│   │   │   │   │   ├── recorders.py
│   │   │   │   │   └── statistics.py
│   │   │   │   ├── cost_explorer/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── costs.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── cost_optimization/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── app_cost_profiler.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── compute_optimizer.py
│   │   │   │   │   ├── data_exports.py
│   │   │   │   │   ├── free_tier.py
│   │   │   │   │   ├── hub.py
│   │   │   │   │   ├── invoicing.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── pricing_api.py
│   │   │   │   │   ├── pricing_calculator.py
│   │   │   │   │   ├── recommended_actions.py
│   │   │   │   │   └── tax_settings.py
│   │   │   │   ├── cur/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── reports.py
│   │   │   │   ├── governance/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── control_catalog.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── notification_contacts.py
│   │   │   │   │   ├── notifications.py
│   │   │   │   │   ├── resource_groups.py
│   │   │   │   │   ├── ssm_quick_setup.py
│   │   │   │   │   └── tagging.py
│   │   │   │   ├── license_manager/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── licenses.py
│   │   │   │   │   ├── linux_subscriptions.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── user_subscriptions.py
│   │   │   │   ├── operations/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── aiops.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── import_export.py
│   │   │   │   │   ├── launch_wizard.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── mturk.py
│   │   │   │   │   ├── multiparty_approval.py
│   │   │   │   │   ├── network_flow_monitor.py
│   │   │   │   │   ├── outposts.py
│   │   │   │   │   ├── partner_central.py
│   │   │   │   │   ├── performance_insights.py
│   │   │   │   │   ├── repost.py
│   │   │   │   │   ├── resource_explorer.py
│   │   │   │   │   └── telco_network_builder.py
│   │   │   │   ├── organizations/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── accounts.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── legacy_organizations_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── organization_info.py
│   │   │   │   │   ├── organizational_units.py
│   │   │   │   │   ├── policy_targets.py
│   │   │   │   │   ├── roots.py
│   │   │   │   │   ├── service_control_policies.py
│   │   │   │   │   └── statistics.py
│   │   │   │   ├── savings_plans/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── plans.py
│   │   │   │   ├── service_quotas/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── quotas.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── appconfig_scanner.py
│   │   │   │   ├── appconfigdata_scanner.py
│   │   │   │   ├── budgets_scanner.py
│   │   │   │   ├── cloudcontrolapi_scanner.py
│   │   │   │   ├── cloudformation_scanner.py
│   │   │   │   ├── cloudtraildataservice_scanner.py
│   │   │   │   ├── cloudwatch_scanner.py
│   │   │   │   ├── cloudwatchapplicationsignals_scanner.py
│   │   │   │   ├── cloudwatchevidently_scanner.py
│   │   │   │   ├── cloudwatchinternetmonitor_scanner.py
│   │   │   │   ├── cloudwatchlogs_scanner.py
│   │   │   │   ├── cloudwatchnetworkmonitor_scanner.py
│   │   │   │   ├── cloudwatchobservabilityaccessmanager_scanner.py
│   │   │   │   ├── cloudwatchobservabilityadminservice_scanner.py
│   │   │   │   ├── cloudwatchrum_scanner.py
│   │   │   │   ├── codegurusecurity_scanner.py
│   │   │   │   ├── controltower_scanner.py
│   │   │   │   ├── health_scanner.py
│   │   │   │   ├── healthimaging_scanner.py
│   │   │   │   ├── healthlake_scanner.py
│   │   │   │   ├── iotsecuretunneling_scanner.py
│   │   │   │   ├── license_manager_scanner.py
│   │   │   │   ├── migrationhubconfig_scanner.py
│   │   │   │   ├── opsworks_scanner.py
│   │   │   │   ├── opsworkscm_scanner.py
│   │   │   │   ├── securityincidentresponse_scanner.py
│   │   │   │   ├── securitylake_scanner.py
│   │   │   │   ├── servicecatalog_scanner.py
│   │   │   │   ├── ssm_scanner.py
│   │   │   │   ├── ssmcontacts_scanner.py
│   │   │   │   ├── ssmguiconnect_scanner.py
│   │   │   │   ├── ssmincidents_scanner.py
│   │   │   │   ├── ssmsap_scanner.py
│   │   │   │   ├── support_scanner.py
│   │   │   │   ├── supportapp_scanner.py
│   │   │   │   ├── trustedadvisorpublicapi_scanner.py
│   │   │   │   └── wellarchitected_scanner.py
│   │   │   ├── marketplace/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   ├── catalog.py
│   │   │   │   ├── commerce_analytics.py
│   │   │   │   ├── deployment.py
│   │   │   │   ├── entitlement.py
│   │   │   │   ├── main.py
│   │   │   │   ├── metering.py
│   │   │   │   └── reporting.py
│   │   │   ├── media/
│   │   │   │   ├── ivs/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── channels.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── mediaconvert/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── queues.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── elastictranscoder_scanner.py
│   │   │   │   ├── ivs_scanner.py
│   │   │   │   ├── ivschat_scanner.py
│   │   │   │   ├── ivsrealtime_scanner.py
│   │   │   │   ├── mediaconvert_scanner.py
│   │   │   │   ├── medialive_scanner.py
│   │   │   │   ├── mediapackage_scanner.py
│   │   │   │   ├── mediapackagev2_scanner.py
│   │   │   │   ├── mediapackagevod_scanner.py
│   │   │   │   ├── mediastore_scanner.py
│   │   │   │   ├── mediastoredata_scanner.py
│   │   │   │   └── mediatailor_scanner.py
│   │   │   ├── migration/
│   │   │   │   ├── dms/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── tasks.py
│   │   │   │   ├── drs/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── recovery_instances.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── applicationdiscoveryservice_scanner.py
│   │   │   │   ├── mgn_scanner.py
│   │   │   │   ├── migrationhub_scanner.py
│   │   │   │   ├── migrationhuborchestrator_scanner.py
│   │   │   │   ├── migrationhubrefactorspaces_scanner.py
│   │   │   │   ├── migrationhubstrategyrecommendations_scanner.py
│   │   │   │   ├── pinpointsmsvoice_scanner.py
│   │   │   │   ├── pinpointsmsvoicev2_scanner.py
│   │   │   │   └── sms_scanner.py
│   │   │   ├── mobile/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── amplify_scanner.py
│   │   │   │   ├── amplifybackend_scanner.py
│   │   │   │   ├── amplifyuibuilder_scanner.py
│   │   │   │   ├── appsync_scanner.py
│   │   │   │   ├── devicefarm_scanner.py
│   │   │   │   ├── pinpoint_scanner.py
│   │   │   │   └── pinpointemail_scanner.py
│   │   │   ├── network/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── apigateway_scanner.py
│   │   │   │   ├── apigatewaymanagementapi_scanner.py
│   │   │   │   ├── apigatewayv2_scanner.py
│   │   │   │   ├── appmesh_scanner.py
│   │   │   │   ├── cloudfront_scanner.py
│   │   │   │   ├── cloudfrontkeyvaluestore_scanner.py
│   │   │   │   ├── directconnect_scanner.py
│   │   │   │   ├── elasticloadbalancing_scanner.py
│   │   │   │   ├── elasticloadbalancingv2_scanner.py
│   │   │   │   ├── globalaccelerator_scanner.py
│   │   │   │   ├── lexmodelbuildingservice_scanner.py
│   │   │   │   ├── networkfirewall_scanner.py
│   │   │   │   ├── networkmanager_scanner.py
│   │   │   │   ├── route53_scanner.py
│   │   │   │   ├── route53domains_scanner.py
│   │   │   │   ├── route53profiles_scanner.py
│   │   │   │   ├── route53recoverycluster_scanner.py
│   │   │   │   ├── route53recoverycontrolconfig_scanner.py
│   │   │   │   ├── route53recoveryreadiness_scanner.py
│   │   │   │   ├── route53resolver_scanner.py
│   │   │   │   ├── servicediscovery_scanner.py
│   │   │   │   └── vpclattice_scanner.py
│   │   │   ├── resilience/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── arc_region_switch.py
│   │   │   │   ├── arc_zonal_shift.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   └── main.py
│   │   │   ├── satellite/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   ├── ground_station.py
│   │   │   │   └── main.py
│   │   │   ├── security/
│   │   │   │   ├── cloudhsm/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── clusters.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── cloudhsmv2/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── clusters_v2.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── securityhub/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── findings_analyzer.py
│   │   │   │   │   ├── findings_collector.py
│   │   │   │   │   ├── legacy_securityhub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── statistics.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── acm_scanner.py
│   │   │   │   ├── acmpca_scanner.py
│   │   │   │   ├── clouddirectory_scanner.py
│   │   │   │   ├── cognitoidentity_scanner.py
│   │   │   │   ├── cognitoidentityprovider_scanner.py
│   │   │   │   ├── cognitosync_scanner.py
│   │   │   │   ├── detective_scanner.py
│   │   │   │   ├── directoryservice_scanner.py
│   │   │   │   ├── directoryservicedata_scanner.py
│   │   │   │   ├── fms_scanner.py
│   │   │   │   ├── guardduty_scanner.py
│   │   │   │   ├── iamrolesanywhere_scanner.py
│   │   │   │   ├── inspector2_scanner.py
│   │   │   │   ├── inspector_scanner.py
│   │   │   │   ├── inspectorscan_scanner.py
│   │   │   │   ├── kms_scanner.py
│   │   │   │   ├── macie2_scanner.py
│   │   │   │   ├── mainframemodernization_scanner.py
│   │   │   │   ├── mainframemodernizationapplicationtesting_scanner.py
│   │   │   │   ├── panorama_scanner.py
│   │   │   │   ├── ram_scanner.py
│   │   │   │   ├── secretsmanager_scanner.py
│   │   │   │   ├── shield_scanner.py
│   │   │   │   ├── signer_scanner.py
│   │   │   │   ├── sso_scanner.py
│   │   │   │   ├── ssoadmin_scanner.py
│   │   │   │   ├── ssooidc_scanner.py
│   │   │   │   ├── voiceid_scanner.py
│   │   │   │   ├── waf_scanner.py
│   │   │   │   ├── wafregional_scanner.py
│   │   │   │   └── wafv2_scanner.py
│   │   │   ├── security_identity_compliance/
│   │   │   │   ├── access_analyzer/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── analyzers.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── artifact/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── reports.py
│   │   │   │   ├── iam/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── account_settings.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── credential_report.py
│   │   │   │   │   ├── groups.py
│   │   │   │   │   ├── identity_providers.py
│   │   │   │   │   ├── instance_profiles.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   ├── mfa_devices.py
│   │   │   │   │   ├── policies.py
│   │   │   │   │   ├── roles.py
│   │   │   │   │   ├── server_certificates.py
│   │   │   │   │   └── users.py
│   │   │   │   ├── identity_store/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── groups.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── sts/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── caller_identity.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── verified_permissions/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── policies.py
│   │   │   │   ├── __init__.py
│   │   │   │   └── iam_scanner.py
│   │   │   ├── storage/
│   │   │   │   ├── dlm/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── policies.py
│   │   │   │   ├── recycle_bin/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── main.py
│   │   │   │   │   └── rules.py
│   │   │   │   ├── snow_device_management/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── devices.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── snowball/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── base_sub_scanner.py
│   │   │   │   │   ├── jobs.py
│   │   │   │   │   └── main.py
│   │   │   │   ├── __init__.py
│   │   │   │   ├── backup_scanner.py
│   │   │   │   ├── backupgateway_scanner.py
│   │   │   │   ├── backupsearch_scanner.py
│   │   │   │   ├── datasync_scanner.py
│   │   │   │   ├── ebs_scanner.py
│   │   │   │   ├── efs_scanner.py
│   │   │   │   ├── fsx_scanner.py
│   │   │   │   ├── glacier_scanner.py
│   │   │   │   ├── s3_scanner.py
│   │   │   │   ├── s3control_scanner.py
│   │   │   │   ├── s3outposts_scanner.py
│   │   │   │   ├── s3tables_scanner.py
│   │   │   │   ├── s3vectors_scanner.py
│   │   │   │   ├── storagegateway_scanner.py
│   │   │   │   └── transfer_scanner.py
│   │   │   ├── supply_chain/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── agreement_service.py
│   │   │   │   ├── b2bi.py
│   │   │   │   ├── base_sub_scanner.py
│   │   │   │   ├── main.py
│   │   │   │   └── supply_chain.py
│   │   │   ├── uncategorized/
│   │   │   │   └── __init__.py
│   │   │   ├── README.md
│   │   │   ├── __init__.py
│   │   │   ├── base_scanner.py
│   │   │   ├── composite_scanner.py
│   │   │   └── scanner_registry.py
│   │   ├── utils/
│   │   │   ├── __init__.py
│   │   │   └── parallel_executor.py
│   │   ├── __init__.py
│   │   ├── db_manager.py
│   │   ├── main.py
│   │   ├── orchestrator.py
│   │   ├── retry_handler.py
│   │   ├── schema_cache.py
│   │   ├── schema_generator.py
│   │   └── settings.py
│   ├── guardian_cli_go/
│   │   ├── bin/
│   │   │   ├── guardian-cli-darwin-amd64
│   │   │   ├── guardian-cli-darwin-arm64
│   │   │   ├── guardian-cli-linux-amd64
│   │   │   ├── guardian-cli-linux-arm64
│   │   │   └── guardian-cli-windows-amd64.exe
│   │   ├── cmd/
│   │   │   ├── flight-test/
│   │   │   │   └── main.go
│   │   │   ├── guardian-cli/
│   │   │   │   ├── commands/
│   │   │   │   │   ├── admin.go
│   │   │   │   │   ├── admin_supreme.go
│   │   │   │   │   ├── auth.go
│   │   │   │   │   └── simulate.go
│   │   │   │   ├── compliance_cmd.go
│   │   │   │   ├── guardian-cli
│   │   │   │   ├── list_cmd.go
│   │   │   │   ├── main.go
│   │   │   │   ├── main_test.go
│   │   │   │   ├── misc_cmds.go
│   │   │   │   ├── profile.go
│   │   │   │   ├── report_cmd.go
│   │   │   │   └── scan_cmd.go
│   │   │   └── audit_savings.go
│   │   ├── config/
│   │   │   └── config.go
│   │   ├── docs/
│   │   │   ├── NotebookLM/
│   │   │   │   └── Project_Context.md
│   │   │   ├── CATEGORIES.md
│   │   │   ├── QUICKREF.md
│   │   │   ├── README.md
│   │   │   └── TESTING.md
│   │   ├── internal/
│   │   │   ├── auth/
│   │   │   │   ├── admin_gate.go
│   │   │   │   ├── device_flow.go
│   │   │   │   └── device_flow_test.go
│   │   │   ├── aws/
│   │   │   │   ├── session_manager.go
│   │   │   │   └── session_manager_test.go
│   │   │   ├── client/
│   │   │   │   └── matrix_grpc.go
│   │   │   ├── cmd/
│   │   │   │   ├── auth_status.go
│   │   │   │   └── dashboard.go
│   │   │   ├── config/
│   │   │   │   └── storage.go
│   │   │   ├── engine/
│   │   │   │   ├── concurrent_scanner.go
│   │   │   │   ├── flight_verification_test.go
│   │   │   │   └── multicloud_scanner.go
│   │   │   ├── governance/
│   │   │   │   └── policy_engine.go
│   │   │   ├── middleware/
│   │   │   │   └── entitlements.go
│   │   │   ├── resilience/
│   │   │   │   ├── auto_healing.go
│   │   │   │   └── auto_healing_test.go
│   │   │   ├── sandbox/
│   │   │   │   └── mock_provider.go
│   │   │   └── ui/
│   │   │       └── renderer.go
│   │   ├── pkg/
│   │   │   └── grpc/
│   │   │       ├── matrix.pb.go
│   │   │       └── matrix_grpc.pb.go
│   │   ├── tests/
│   │   ├── build.sh
│   │   ├── build_all.sh
│   │   ├── config.yaml
│   │   ├── go.mod
│   │   ├── go.sum
│   │   ├── guardian-cli
│   │   ├── scanners.go
│   │   ├── scanners_bench_test.go
│   │   ├── scanners_impl.go
│   │   └── scanners_test.go
│   ├── mcp/
│   │   ├── data/
│   │   │   └── aws_categories.py
│   │   ├── logic/
│   │   │   ├── advanced.py
│   │   │   └── health.py
│   │   ├── tools/
│   │   │   ├── helpers/
│   │   │   │   └── account_helpers.py
│   │   │   ├── __init__.py
│   │   │   ├── account_state.py
│   │   │   ├── analyze_resource.py
│   │   │   ├── compliance.py
│   │   │   ├── findings.py
│   │   │   ├── generate_report.py
│   │   │   └── scanner.py
│   │   ├── utils/
│   │   │   ├── batch/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── helpers.py
│   │   │   │   ├── manager.py
│   │   │   │   ├── models.py
│   │   │   │   └── optimizer.py
│   │   │   ├── summarization/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── core.py
│   │   │   │   ├── helpers.py
│   │   │   │   └── strategies.py
│   │   │   ├── __init__.py
│   │   │   ├── cache.py
│   │   │   └── client.py
│   │   ├── README.md
│   │   ├── __init__.py
│   │   ├── config.py
│   │   ├── core_server.py
│   │   ├── demo.py
│   │   ├── http_app.py
│   │   └── server.py
│   └── remediation/
│       ├── 1_fix_kms_public_keys.sh
│       ├── 2_enable_cloudtrail.sh
│       ├── 3_enable_aws_config.sh
│       ├── 4_create_iam_password_policy.sh
│       ├── 5_fix_dynamodb_tables.sh
│       ├── README.md
│       └── __init__.py
├── terraform/
├── tests/
│   ├── e2e/
│   │   ├── guardian_cli/
│   │   │   └── __init__.py
│   │   ├── terraform/
│   │   │   ├── main.tf
│   │   │   └── variables.tf
│   │   ├── ATDD.md
│   │   ├── JENKINS_SETUP.md
│   │   ├── README.md
│   │   ├── __init__.py
│   │   ├── cleanup_e2e_infrastructure.sh
│   │   ├── pytest.ini
│   │   ├── setup_e2e_infrastructure.sh
│   │   ├── test_ecs_fargate.py
│   │   ├── test_full_pipeline.py
│   │   ├── test_infrastructure.py
│   │   └── test_user_journeys.py
│   ├── integration/
│   │   ├── ai_agent/
│   │   │   ├── __init__.py
│   │   │   └── test_ai_integration.py
│   │   ├── api_gateway/
│   │   │   ├── __init__.py
│   │   │   ├── test_api_integration.py
│   │   │   ├── test_api_integration_core.py
│   │   │   └── test_api_integration_helpers.py
│   │   ├── cli_api/
│   │   │   ├── __init__.py
│   │   │   └── test_cli_api.py
│   │   ├── guardian_cli_go/
│   │   │   ├── __init__.py
│   │   │   └── test_api_integration.py
│   │   ├── guardian_cli_python/
│   │   │   └── __init__.py
│   │   ├── mcp_server/
│   │   │   ├── __init__.py
│   │   │   ├── test_mcp_integration.py
│   │   │   ├── test_mcp_integration_a.py
│   │   │   └── test_mcp_integration_b.py
│   │   ├── scanner_database/
│   │   │   ├── __init__.py
│   │   │   ├── test_scanner_db.py
│   │   │   ├── test_scanner_db_core.py
│   │   │   └── test_scanner_db_helpers.py
│   │   ├── src/
│   │   │   ├── guardian_agent/
│   │   │   │   ├── ai_agent/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   └── test_compliance_calculator_integration.py
│   │   │   │   ├── api/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── test_integration_api_worker_core.py
│   │   │   │   │   ├── test_integration_api_worker_helpers.py
│   │   │   │   │   └── test_scans_endpoint_integration.py
│   │   │   │   ├── scanner/
│   │   │   │   │   ├── __init__.py
│   │   │   │   │   ├── test_ec2_integration.py
│   │   │   │   │   └── test_mcp_scanner_integration.py
│   │   │   │   ├── __init__.py
│   │   │   │   └── test_ec2_integration.py
│   │   │   └── __init__.py
│   │   ├── ATDD.md
│   │   ├── __init__.py
│   │   ├── test_contracts.py
│   │   └── test_scanner_integration.py
│   ├── mocks/
│   │   ├── localstack/
│   │   │   ├── docker-compose.localstack.yml
│   │   │   └── init-aws.sh
│   │   ├── prism/
│   │   │   ├── README.md
│   │   │   └── start-prism.sh
│   │   └── seeders/
│   │       ├── seed_all.py
│   │       ├── seed_mongodb.py
│   │       └── seed_redis.py
│   ├── performance/
│   │   ├── ai_agent/
│   │   │   ├── __init__.py
│   │   │   └── test_ai_perf.py
│   │   ├── api_gateway/
│   │   │   ├── __init__.py
│   │   │   ├── test_advanced_performance.py
│   │   │   └── test_api_perf.py
│   │   ├── database/
│   │   │   ├── __init__.py
│   │   │   └── test_db_perf.py
│   │   ├── guardian_cli_go/
│   │   │   ├── __init__.py
│   │   │   └── test_cli_perf.py
│   │   ├── mcp_server/
│   │   │   ├── __init__.py
│   │   │   └── test_mcp_perf.py
│   │   ├── scanner/
│   │   │   ├── __init__.py
│   │   │   └── test_scanner_perf.py
│   │   ├── README.md
│   │   ├── baselines.json
│   │   └── conftest.py
│   ├── security/
│   │   ├── compliance/
│   │   │   ├── __init__.py
│   │   │   ├── test_compliance.py
│   │   │   ├── test_compliance_a.py
│   │   │   └── test_compliance_b.py
│   │   ├── dast/
│   │   │   ├── __init__.py
│   │   │   ├── test_advanced_security.py
│   │   │   └── test_dast.py
│   │   ├── dependencies/
│   │   │   ├── __init__.py
│   │   │   └── test_deps.py
│   │   ├── penetration/
│   │   │   ├── __init__.py
│   │   │   └── test_pentest.py
│   │   ├── sast/
│   │   │   ├── __init__.py
│   │   │   └── test_sast.py
│   │   ├── secrets_detection/
│   │   │   ├── __init__.py
│   │   │   └── test_secrets.py
│   │   ├── README.md
│   │   └── conftest.py
│   ├── stress/
│   │   ├── api_gateway/
│   │   │   ├── __init__.py
│   │   │   ├── stress_test_legacy.py
│   │   │   ├── test_advanced_stress.py
│   │   │   └── test_api_stress.py
│   │   ├── database/
│   │   │   ├── __init__.py
│   │   │   └── test_db_stress.py
│   │   ├── guardian_cli_go/
│   │   │   ├── __init__.py
│   │   │   └── test_cli_stress.py
│   │   ├── mcp_server/
│   │   │   ├── __init__.py
│   │   │   └── test_mcp_stress.py
│   │   ├── scanner/
│   │   │   ├── __init__.py
│   │   │   └── test_scanner_stress.py
│   │   ├── README.md
│   │   └── conftest.py
│   ├── unit/
│   │   ├── guardian_cli_go/
│   │   │   └── __init__.py
│   │   ├── guardian_cli_python/
│   │   │   └── __init__.py
│   │   └── src/
│   │       ├── Jenkins_Github_Pipeline/
│   │       ├── Jenkins_Local_Pipeline/
│   │       │   ├── README.md
│   │       │   ├── auto_sync.py
│   │       │   ├── create_pipeline.py
│   │       │   ├── debug_logs.py
│   │       │   ├── setup_jenkins_env.py
│   │       │   ├── sync_to_jenkins.sh
│   │       │   └── trigger_build.py
│   │       ├── api/
│   │       │   ├── middleware/
│   │       │   │   ├── test_auth_rate_limit_core.py
│   │       │   │   └── test_auth_rate_limit_helpers.py
│   │       │   ├── routes/
│   │       │   │   └── test_scans.py
│   │       │   ├── services/
│   │       │   │   ├── test_findings_service_a.py
│   │       │   │   └── test_findings_service_b.py
│   │       │   ├── ATDD.md
│   │       │   ├── test_auth.py
│   │       │   ├── test_compliance.py
│   │       │   ├── test_findings.py
│   │       │   ├── test_main.py
│   │       │   └── test_scan_api.py
│   │       ├── cli/
│   │       │   └── test_scanners.py
│   │       ├── guardian_agent/
│   │       │   ├── ai_agent/
│   │       │   │   ├── arbitration/
│   │       │   │   │   ├── __init__.py
│   │       │   │   │   └── test_conflict_arbiter.py
│   │       │   │   ├── auto_remediation/
│   │       │   │   │   ├── ATDD.md
│   │       │   │   │   ├── test_auto_remediation.py
│   │       │   │   │   └── test_auto_remediation_engine.py
│   │       │   │   ├── cells/
│   │       │   │   │   ├── data/
│   │       │   │   │   ├── execution/
│   │       │   │   │   ├── identity/
│   │       │   │   │   ├── network/
│   │       │   │   │   ├── __init__.py
│   │       │   │   │   └── test_cell_controller.py
│   │       │   │   ├── data_pipeline/
│   │       │   │   │   └── test_data_pipeline.py
│   │       │   │   ├── fast_path/
│   │       │   │   │   ├── __init__.py
│   │       │   │   │   └── test_fast_path_detector.py
│   │       │   │   ├── memory/
│   │       │   │   │   ├── ATDD.md
│   │       │   │   │   ├── __init__.py
│   │       │   │   │   ├── test_episodic_memory.py
│   │       │   │   │   └── test_memory_consolidator.py
│   │       │   │   ├── models/
│   │       │   │   │   ├── ATDD.md
│   │       │   │   │   ├── test_advanced_correlation_core.py
│   │       │   │   │   ├── test_advanced_correlation_helpers.py
│   │       │   │   │   ├── test_advanced_correlation_training.py
│   │       │   │   │   ├── test_anomaly_detector.py
│   │       │   │   │   ├── test_calculator_database.py
│   │       │   │   │   ├── test_calculator_enrichment.py
│   │       │   │   │   ├── test_calculator_init.py
│   │       │   │   │   ├── test_calculator_scores.py
│   │       │   │   │   ├── test_correlator_core.py
│   │       │   │   │   ├── test_correlator_dataclasses.py
│   │       │   │   │   ├── test_correlator_helpers_a.py
│   │       │   │   │   ├── test_correlator_helpers_b.py
│   │       │   │   │   ├── test_predictive_core.py
│   │       │   │   │   ├── test_predictive_dataclasses.py
│   │       │   │   │   └── test_predictive_training.py
│   │       │   │   ├── remediation/
│   │       │   │   │   └── test_preventive_rollback.py
│   │       │   │   ├── workers/
│   │       │   │   │   ├── ATDD.md
│   │       │   │   │   └── test_ml_background_workers.py
│   │       │   │   ├── conftest.py
│   │       │   │   └── test_matrix_service.py
│   │       │   ├── analytics/
│   │       │   │   └── test_compliance_engine.py
│   │       │   ├── analyzer/
│   │       │   │   ├── compliance/
│   │       │   │   │   ├── test_compliance_core_core.py
│   │       │   │   │   ├── test_compliance_core_helpers.py
│   │       │   │   │   ├── test_rules_factory_core.py
│   │       │   │   │   └── test_rules_factory_helpers.py
│   │       │   │   ├── test_compliance_calculator_core.py
│   │       │   │   └── test_compliance_calculator_helpers.py
│   │       │   ├── scanner/
│   │       │   │   ├── analytics/
│   │       │   │   │   ├── search_and_data/
│   │       │   │   │   ├── test_athena_scanner.py
│   │       │   │   │   ├── test_cleanroomsml_scanner.py
│   │       │   │   │   ├── test_cleanroomsservice_scanner.py
│   │       │   │   │   ├── test_dataexchange_scanner.py
│   │       │   │   │   ├── test_datapipeline_scanner.py
│   │       │   │   │   ├── test_elasticsearchservice_scanner.py
│   │       │   │   │   ├── test_glue_scanner.py
│   │       │   │   │   ├── test_gluedatabrew_scanner.py
│   │       │   │   │   ├── test_kafka_scanner.py
│   │       │   │   │   ├── test_kafkaconnect_scanner.py
│   │       │   │   │   ├── test_kinesis_scanner.py
│   │       │   │   │   ├── test_kinesisanalytics_scanner.py
│   │       │   │   │   ├── test_kinesisanalyticsv2_scanner.py
│   │       │   │   │   ├── test_kinesisvideo_scanner.py
│   │       │   │   │   ├── test_kinesisvideoarchivedmedia_scanner.py
│   │       │   │   │   ├── test_kinesisvideomedia_scanner.py
│   │       │   │   │   ├── test_kinesisvideosignalingchannels_scanner.py
│   │       │   │   │   ├── test_kinesisvideowebrtcstorage_scanner.py
│   │       │   │   │   ├── test_lakeformation_scanner.py
│   │       │   │   │   ├── test_opensearchingestion_scanner.py
│   │       │   │   │   ├── test_opensearchservice_scanner.py
│   │       │   │   │   ├── test_opensearchserviceserverless_scanner.py
│   │       │   │   │   └── test_quicksight_scanner.py
│   │       │   │   ├── app_integration/
│   │       │   │   │   ├── connectors/
│   │       │   │   │   ├── eventbridge/
│   │       │   │   │   ├── sns/
│   │       │   │   │   ├── sqs/
│   │       │   │   │   └── workflow/
│   │       │   │   ├── blockchain/
│   │       │   │   │   ├── managed_blockchain/
│   │       │   │   │   └── managed_blockchain_query/
│   │       │   │   ├── business_applications/
│   │       │   │   │   ├── test_chime_scanner.py
│   │       │   │   │   ├── test_chimesdkidentity_scanner.py
│   │       │   │   │   ├── test_chimesdkmediapipelines_scanner.py
│   │       │   │   │   ├── test_chimesdkmeetings_scanner.py
│   │       │   │   │   ├── test_chimesdkmessaging_scanner.py
│   │       │   │   │   ├── test_chimesdkvoice_scanner.py
│   │       │   │   │   ├── test_codeconnections_scanner.py
│   │       │   │   │   ├── test_connect_scanner.py
│   │       │   │   │   ├── test_connectcampaignservice_scanner.py
│   │       │   │   │   ├── test_connectcampaignservicev2_scanner.py
│   │       │   │   │   ├── test_connectcases_scanner.py
│   │       │   │   │   ├── test_connectcontactlens_scanner.py
│   │       │   │   │   ├── test_connectparticipant_scanner.py
│   │       │   │   │   ├── test_connectwisdomservice_scanner.py
│   │       │   │   │   ├── test_mediaconnect_scanner.py
│   │       │   │   │   ├── test_pcaconnectorad_scanner.py
│   │       │   │   │   ├── test_privatecaconnectorforscep_scanner.py
│   │       │   │   │   ├── test_qconnect_scanner.py
│   │       │   │   │   ├── test_workdocs_scanner.py
│   │       │   │   │   ├── test_workmail_scanner.py
│   │       │   │   │   └── test_workmailmessageflow_scanner.py
│   │       │   │   ├── business_productivity/
│   │       │   │   │   └── test_business_productivity_composite.py
│   │       │   │   ├── compute/
│   │       │   │   │   ├── autoscaling/
│   │       │   │   │   ├── containers/
│   │       │   │   │   ├── ec2/
│   │       │   │   │   ├── test_applicationautoscaling_scanner.py
│   │       │   │   │   ├── test_apprunner_scanner.py
│   │       │   │   │   ├── test_autoscaling_scanner.py
│   │       │   │   │   ├── test_autoscalingplans_scanner.py
│   │       │   │   │   ├── test_batch_scanner.py
│   │       │   │   │   ├── test_compute_scanners.py
│   │       │   │   │   ├── test_ec2instanceconnect_scanner.py
│   │       │   │   │   ├── test_eks_comprehensive.py
│   │       │   │   │   ├── test_eks_scanner.py
│   │       │   │   │   ├── test_eksauth_scanner.py
│   │       │   │   │   ├── test_elasticbeanstalk_scanner.py
│   │       │   │   │   ├── test_emr_scanner.py
│   │       │   │   │   ├── test_emrcontainers_scanner.py
│   │       │   │   │   ├── test_emrserverless_scanner.py
│   │       │   │   │   ├── test_lambda_comprehensive.py
│   │       │   │   │   ├── test_lambda_scanner.py
│   │       │   │   │   └── test_lightsail_scanner.py
│   │       │   │   ├── containers/
│   │       │   │   │   └── ecs/
│   │       │   │   ├── database/
│   │       │   │   │   ├── aurora_dsql/
│   │       │   │   │   ├── odb/
│   │       │   │   │   ├── test_billingandcostmanagementdashboards_scanner.py
│   │       │   │   │   ├── test_database_scanners.py
│   │       │   │   │   ├── test_dax_scanner.py
│   │       │   │   │   ├── test_docdb_scanner.py
│   │       │   │   │   ├── test_docdbelastic_scanner.py
│   │       │   │   │   ├── test_dynamodb_comprehensive.py
│   │       │   │   │   ├── test_dynamodb_scanner.py
│   │       │   │   │   ├── test_dynamodbstreams_scanner.py
│   │       │   │   │   ├── test_elasticache_comprehensive.py
│   │       │   │   │   ├── test_elasticache_scanner.py
│   │       │   │   │   ├── test_keyspaces_scanner.py
│   │       │   │   │   ├── test_keyspacesstreams_scanner.py
│   │       │   │   │   ├── test_memorydb_scanner.py
│   │       │   │   │   ├── test_neptune_scanner.py
│   │       │   │   │   ├── test_neptunedata_scanner.py
│   │       │   │   │   ├── test_neptunegraph_scanner.py
│   │       │   │   │   ├── test_qldb_scanner.py
│   │       │   │   │   ├── test_qldbsession_scanner.py
│   │       │   │   │   ├── test_rds_comprehensive.py
│   │       │   │   │   ├── test_rds_scanner.py
│   │       │   │   │   ├── test_rdsdataservice_scanner.py
│   │       │   │   │   ├── test_redshift_scanner.py
│   │       │   │   │   ├── test_redshiftdataapiservice_scanner.py
│   │       │   │   │   ├── test_redshiftserverless_scanner.py
│   │       │   │   │   ├── test_simpledb_scanner.py
│   │       │   │   │   ├── test_timestreaminfluxdb_scanner.py
│   │       │   │   │   ├── test_timestreamquery_scanner.py
│   │       │   │   │   └── test_timestreamwrite_scanner.py
│   │       │   │   ├── developer_tools/
│   │       │   │   │   ├── cloud9/
│   │       │   │   │   ├── codeartifact/
│   │       │   │   │   ├── codebuild/
│   │       │   │   │   ├── codecatalyst/
│   │       │   │   │   ├── codecommit/
│   │       │   │   │   ├── codedeploy/
│   │       │   │   │   ├── codepipeline/
│   │       │   │   │   ├── observability/
│   │       │   │   │   ├── platform/
│   │       │   │   │   ├── testing/
│   │       │   │   │   ├── test_codestarconnections_scanner.py
│   │       │   │   │   ├── test_codestarnotifications_scanner.py
│   │       │   │   │   └── test_xray_scanner.py
│   │       │   │   ├── end_user_computing/
│   │       │   │   │   ├── test_appstream_scanner.py
│   │       │   │   │   ├── test_workspaces_scanner.py
│   │       │   │   │   ├── test_workspacesinstances_scanner.py
│   │       │   │   │   ├── test_workspacesthinclient_scanner.py
│   │       │   │   │   └── test_workspacesweb_scanner.py
│   │       │   │   ├── financial/
│   │       │   │   │   └── test_financial_composite.py
│   │       │   │   ├── game_tech/
│   │       │   │   │   └── test_game_tech_composite.py
│   │       │   │   ├── gen_ai/
│   │       │   │   │   └── test_gen_ai_composite.py
│   │       │   │   ├── iot/
│   │       │   │   │   ├── test_greengrass_scanner.py
│   │       │   │   │   ├── test_greengrassv2_scanner.py
│   │       │   │   │   ├── test_iot1clickdevices_scanner.py
│   │       │   │   │   ├── test_iot1clickprojects_scanner.py
│   │       │   │   │   ├── test_iot_scanner.py
│   │       │   │   │   ├── test_iotanalytics_scanner.py
│   │       │   │   │   ├── test_iotdataplane_scanner.py
│   │       │   │   │   ├── test_iotdeviceadvisor_scanner.py
│   │       │   │   │   ├── test_iotevents_scanner.py
│   │       │   │   │   ├── test_ioteventsdata_scanner.py
│   │       │   │   │   ├── test_iotfleethub_scanner.py
│   │       │   │   │   ├── test_iotfleetwise_scanner.py
│   │       │   │   │   ├── test_iotjobsdataplane_scanner.py
│   │       │   │   │   ├── test_iotsitewise_scanner.py
│   │       │   │   │   ├── test_iotthingsgraph_scanner.py
│   │       │   │   │   ├── test_iottwinmaker_scanner.py
│   │       │   │   │   ├── test_iotwireless_scanner.py
│   │       │   │   │   └── test_managedintegrationsforiotdevicemanagement_scanner.py
│   │       │   │   ├── location/
│   │       │   │   │   └── test_location_composite.py
│   │       │   │   ├── machine_learning/
│   │       │   │   │   ├── bedrock/
│   │       │   │   │   ├── braket/
│   │       │   │   │   ├── comprehend/
│   │       │   │   │   ├── polly/
│   │       │   │   │   ├── rekognition/
│   │       │   │   │   ├── transcribe/
│   │       │   │   │   ├── translate/
│   │       │   │   │   ├── voiceid/
│   │       │   │   │   ├── test_agentsforbedrock_scanner.py
│   │       │   │   │   ├── test_agentsforbedrockruntime_scanner.py
│   │       │   │   │   ├── test_bedrockagentcorecontrolplanefrontinglayer_scanner.py
│   │       │   │   │   ├── test_bedrockagentcoredataplanefrontinglayer_scanner.py
│   │       │   │   │   ├── test_bedrockruntime_scanner.py
│   │       │   │   │   ├── test_codeguruprofiler_scanner.py
│   │       │   │   │   ├── test_codegurureviewer_scanner.py
│   │       │   │   │   ├── test_comprehendmedical_scanner.py
│   │       │   │   │   ├── test_dataautomationforbedrock_scanner.py
│   │       │   │   │   ├── test_elasticinference_scanner.py
│   │       │   │   │   ├── test_forecastqueryservice_scanner.py
│   │       │   │   │   ├── test_forecastservice_scanner.py
│   │       │   │   │   ├── test_frauddetector_scanner.py
│   │       │   │   │   ├── test_kendra_scanner.py
│   │       │   │   │   ├── test_kendraranking_scanner.py
│   │       │   │   │   ├── test_lexmodelsv2_scanner.py
│   │       │   │   │   ├── test_lexruntimeservice_scanner.py
│   │       │   │   │   ├── test_lexruntimev2_scanner.py
│   │       │   │   │   ├── test_lookoutequipment_scanner.py
│   │       │   │   │   ├── test_lookoutforvision_scanner.py
│   │       │   │   │   ├── test_lookoutmetrics_scanner.py
│   │       │   │   │   ├── test_lookoutvision_scanner.py
│   │       │   │   │   ├── test_personalize_scanner.py
│   │       │   │   │   ├── test_personalizeevents_scanner.py
│   │       │   │   │   ├── test_personalizeruntime_scanner.py
│   │       │   │   │   ├── test_polly_scanner.py
│   │       │   │   │   ├── test_rekognition_scanner.py
│   │       │   │   │   ├── test_runtimeforbedrockdataautomation_scanner.py
│   │       │   │   │   ├── test_sagemaker_scanner.py
│   │       │   │   │   ├── test_sagemakeredgemanager_scanner.py
│   │       │   │   │   ├── test_sagemakerfeaturestoreruntime_scanner.py
│   │       │   │   │   ├── test_sagemakergeospatialcapabilities_scanner.py
│   │       │   │   │   ├── test_sagemakermetrics_scanner.py
│   │       │   │   │   ├── test_sagemakerruntime_scanner.py
│   │       │   │   │   ├── test_textract_scanner.py
│   │       │   │   │   └── test_translate_scanner.py
│   │       │   │   ├── management/
│   │       │   │   │   ├── account/
│   │       │   │   │   ├── audit_manager/
│   │       │   │   │   ├── billing/
│   │       │   │   │   ├── billing_conductor/
│   │       │   │   │   ├── cloudtrail/
│   │       │   │   │   ├── configservice/
│   │       │   │   │   ├── cost_explorer/
│   │       │   │   │   ├── cost_optimization/
│   │       │   │   │   ├── cur/
│   │       │   │   │   ├── governance/
│   │       │   │   │   ├── license_manager/
│   │       │   │   │   ├── operations/
│   │       │   │   │   ├── organizations/
│   │       │   │   │   ├── savings_plans/
│   │       │   │   │   ├── service_quotas/
│   │       │   │   │   ├── test_appconfig_scanner.py
│   │       │   │   │   ├── test_appconfigdata_scanner.py
│   │       │   │   │   ├── test_budgets_scanner.py
│   │       │   │   │   ├── test_cloudcontrolapi_scanner.py
│   │       │   │   │   ├── test_cloudformation_scanner.py
│   │       │   │   │   ├── test_cloudtraildataservice_scanner.py
│   │       │   │   │   ├── test_cloudwatch_comprehensive.py
│   │       │   │   │   ├── test_cloudwatch_scanner.py
│   │       │   │   │   ├── test_cloudwatchapplicationsignals_scanner.py
│   │       │   │   │   ├── test_cloudwatchevidently_scanner.py
│   │       │   │   │   ├── test_cloudwatchinternetmonitor_scanner.py
│   │       │   │   │   ├── test_cloudwatchlogs_scanner.py
│   │       │   │   │   ├── test_cloudwatchnetworkmonitor_scanner.py
│   │       │   │   │   ├── test_cloudwatchobservabilityaccessmanager_scanner.py
│   │       │   │   │   ├── test_cloudwatchobservabilityadminservice_scanner.py
│   │       │   │   │   ├── test_cloudwatchrum_scanner.py
│   │       │   │   │   ├── test_codegurusecurity_scanner.py
│   │       │   │   │   ├── test_controltower_scanner.py
│   │       │   │   │   ├── test_health_scanner.py
│   │       │   │   │   ├── test_healthimaging_scanner.py
│   │       │   │   │   ├── test_healthlake_scanner.py
│   │       │   │   │   ├── test_iotsecuretunneling_scanner.py
│   │       │   │   │   ├── test_migrationhubconfig_scanner.py
│   │       │   │   │   ├── test_opsworks_scanner.py
│   │       │   │   │   ├── test_opsworkscm_scanner.py
│   │       │   │   │   ├── test_securityincidentresponse_scanner.py
│   │       │   │   │   ├── test_securitylake_scanner.py
│   │       │   │   │   ├── test_servicecatalog_scanner.py
│   │       │   │   │   ├── test_ssm_scanner.py
│   │       │   │   │   ├── test_ssmcontacts_scanner.py
│   │       │   │   │   ├── test_ssmguiconnect_scanner.py
│   │       │   │   │   ├── test_ssmincidents_scanner.py
│   │       │   │   │   ├── test_ssmsap_scanner.py
│   │       │   │   │   ├── test_support_scanner.py
│   │       │   │   │   ├── test_supportapp_scanner.py
│   │       │   │   │   ├── test_trustedadvisorpublicapi_scanner.py
│   │       │   │   │   └── test_wellarchitected_scanner.py
│   │       │   │   ├── marketplace/
│   │       │   │   │   └── test_marketplace_main.py
│   │       │   │   ├── media/
│   │       │   │   │   ├── ivs/
│   │       │   │   │   ├── mediaconvert/
│   │       │   │   │   ├── test_elastictranscoder_scanner.py
│   │       │   │   │   ├── test_ivs_scanner.py
│   │       │   │   │   ├── test_ivschat_scanner.py
│   │       │   │   │   ├── test_ivsrealtime_scanner.py
│   │       │   │   │   ├── test_mediaconvert_scanner.py
│   │       │   │   │   ├── test_medialive_scanner.py
│   │       │   │   │   ├── test_mediapackage_scanner.py
│   │       │   │   │   ├── test_mediapackagev2_scanner.py
│   │       │   │   │   ├── test_mediapackagevod_scanner.py
│   │       │   │   │   ├── test_mediastore_scanner.py
│   │       │   │   │   ├── test_mediastoredata_scanner.py
│   │       │   │   │   └── test_mediatailor_scanner.py
│   │       │   │   ├── migration/
│   │       │   │   │   ├── dms/
│   │       │   │   │   ├── drs/
│   │       │   │   │   ├── test_applicationdiscoveryservice_scanner.py
│   │       │   │   │   ├── test_mgn_scanner.py
│   │       │   │   │   ├── test_migrationhub_scanner.py
│   │       │   │   │   ├── test_migrationhuborchestrator_scanner.py
│   │       │   │   │   ├── test_migrationhubrefactorspaces_scanner.py
│   │       │   │   │   ├── test_migrationhubstrategyrecommendations_scanner.py
│   │       │   │   │   ├── test_pinpointsmsvoice_scanner.py
│   │       │   │   │   └── test_pinpointsmsvoicev2_scanner.py
│   │       │   │   ├── mobile/
│   │       │   │   │   ├── test_amplify_scanner.py
│   │       │   │   │   ├── test_amplifybackend_scanner.py
│   │       │   │   │   ├── test_amplifyuibuilder_scanner.py
│   │       │   │   │   ├── test_appsync_scanner.py
│   │       │   │   │   ├── test_devicefarm_scanner.py
│   │       │   │   │   ├── test_pinpoint_scanner.py
│   │       │   │   │   └── test_pinpointemail_scanner.py
│   │       │   │   ├── network/
│   │       │   │   │   ├── test_apigateway_comprehensive.py
│   │       │   │   │   ├── test_apigateway_scanner.py
│   │       │   │   │   ├── test_apigatewaymanagementapi_scanner.py
│   │       │   │   │   ├── test_apigatewayv2_scanner.py
│   │       │   │   │   ├── test_appmesh_scanner.py
│   │       │   │   │   ├── test_cloudfront_comprehensive.py
│   │       │   │   │   ├── test_cloudfront_scanner.py
│   │       │   │   │   ├── test_cloudfrontkeyvaluestore_scanner.py
│   │       │   │   │   ├── test_directconnect_scanner.py
│   │       │   │   │   ├── test_elasticloadbalancing_scanner.py
│   │       │   │   │   ├── test_elasticloadbalancingv2_scanner.py
│   │       │   │   │   ├── test_globalaccelerator_scanner.py
│   │       │   │   │   ├── test_lexmodelbuildingservice_scanner.py
│   │       │   │   │   ├── test_network_scanners.py
│   │       │   │   │   ├── test_networkfirewall_scanner.py
│   │       │   │   │   ├── test_networkmanager_scanner.py
│   │       │   │   │   ├── test_route53_scanner.py
│   │       │   │   │   ├── test_route53domains_scanner.py
│   │       │   │   │   ├── test_route53profiles_scanner.py
│   │       │   │   │   ├── test_route53recoverycluster_scanner.py
│   │       │   │   │   ├── test_route53recoverycontrolconfig_scanner.py
│   │       │   │   │   ├── test_route53recoveryreadiness_scanner.py
│   │       │   │   │   ├── test_route53resolver_scanner.py
│   │       │   │   │   ├── test_servicediscovery_scanner.py
│   │       │   │   │   └── test_vpclattice_scanner.py
│   │       │   │   ├── resilience/
│   │       │   │   │   └── test_resilience_composite.py
│   │       │   │   ├── satellite/
│   │       │   │   │   └── test_satellite_composite.py
│   │       │   │   ├── security/
│   │       │   │   │   ├── cloudhsm/
│   │       │   │   │   ├── cloudhsmv2/
│   │       │   │   │   ├── securityhub/
│   │       │   │   │   ├── test_acm_scanner.py
│   │       │   │   │   ├── test_acmpca_scanner.py
│   │       │   │   │   ├── test_clouddirectory_scanner.py
│   │       │   │   │   ├── test_cognitoidentity_scanner.py
│   │       │   │   │   ├── test_cognitoidentityprovider_scanner.py
│   │       │   │   │   ├── test_cognitosync_scanner.py
│   │       │   │   │   ├── test_detective_scanner.py
│   │       │   │   │   ├── test_directoryservice_scanner.py
│   │       │   │   │   ├── test_directoryservicedata_scanner.py
│   │       │   │   │   ├── test_fms_scanner.py
│   │       │   │   │   ├── test_guardduty_comprehensive.py
│   │       │   │   │   ├── test_guardduty_scanner.py
│   │       │   │   │   ├── test_iamrolesanywhere_scanner.py
│   │       │   │   │   ├── test_inspector2_scanner.py
│   │       │   │   │   ├── test_inspector_scanner.py
│   │       │   │   │   ├── test_inspectorscan_scanner.py
│   │       │   │   │   ├── test_kms_comprehensive.py
│   │       │   │   │   ├── test_kms_scanner.py
│   │       │   │   │   ├── test_macie2_scanner.py
│   │       │   │   │   ├── test_mainframemodernization_scanner.py
│   │       │   │   │   ├── test_mainframemodernizationapplicationtesting_scanner.py
│   │       │   │   │   ├── test_panorama_scanner.py
│   │       │   │   │   ├── test_ram_scanner.py
│   │       │   │   │   ├── test_secretsmanager_comprehensive.py
│   │       │   │   │   ├── test_secretsmanager_scanner.py
│   │       │   │   │   ├── test_security_scanners.py
│   │       │   │   │   ├── test_shield_scanner.py
│   │       │   │   │   ├── test_signer_scanner.py
│   │       │   │   │   ├── test_sso_scanner.py
│   │       │   │   │   ├── test_ssoadmin_scanner.py
│   │       │   │   │   ├── test_ssooidc_scanner.py
│   │       │   │   │   ├── test_waf_scanner.py
│   │       │   │   │   ├── test_wafregional_scanner.py
│   │       │   │   │   └── test_wafv2_scanner.py
│   │       │   │   ├── security_identity_compliance/
│   │       │   │   │   ├── access_analyzer/
│   │       │   │   │   ├── artifact/
│   │       │   │   │   ├── identity_store/
│   │       │   │   │   ├── sts/
│   │       │   │   │   ├── verified_permissions/
│   │       │   │   │   └── test_iam_scanner.py
│   │       │   │   ├── storage/
│   │       │   │   │   ├── dlm/
│   │       │   │   │   ├── recycle_bin/
│   │       │   │   │   ├── snow_device_management/
│   │       │   │   │   ├── snowball/
│   │       │   │   │   ├── test_backup_scanner.py
│   │       │   │   │   ├── test_backupgateway_scanner.py
│   │       │   │   │   ├── test_backupsearch_scanner.py
│   │       │   │   │   ├── test_datasync_scanner.py
│   │       │   │   │   ├── test_ebs_scanner.py
│   │       │   │   │   ├── test_efs_scanner.py
│   │       │   │   │   ├── test_fsx_scanner.py
│   │       │   │   │   ├── test_glacier_scanner.py
│   │       │   │   │   ├── test_s3_comprehensive.py
│   │       │   │   │   ├── test_s3_scanner.py
│   │       │   │   │   ├── test_s3control_scanner.py
│   │       │   │   │   ├── test_s3outposts_scanner.py
│   │       │   │   │   ├── test_s3tables_scanner.py
│   │       │   │   │   ├── test_s3vectors_scanner.py
│   │       │   │   │   ├── test_storage_scanners.py
│   │       │   │   │   ├── test_storagegateway_scanner.py
│   │       │   │   │   └── test_transfer_scanner.py
│   │       │   │   ├── supply_chain/
│   │       │   │   │   └── test_supply_chain_composite.py
│   │       │   │   ├── test_base_scanner_comprehensive.py
│   │       │   │   ├── test_base_scanner_core.py
│   │       │   │   ├── test_base_scanner_error_handling.py
│   │       │   │   ├── test_base_scanner_helpers.py
│   │       │   │   └── test_base_scanner_training.py
│   │       │   ├── utils/
│   │       │   │   └── test_parallel_executor.py
│   │       │   ├── test_db_manager.py
│   │       │   ├── test_optimized_db_manager.py
│   │       │   ├── test_orchestrator.py
│   │       │   ├── test_retry_handler.py
│   │       │   ├── test_schema_cache.py
│   │       │   ├── test_schema_generator.py
│   │       │   └── test_settings.py
│   │       ├── mcp/
│   │       │   ├── tools/
│   │       │   │   ├── test_analyze_account_core.py
│   │       │   │   ├── test_analyze_account_helpers.py
│   │       │   │   ├── test_compliance_findings_core.py
│   │       │   │   ├── test_compliance_findings_helpers.py
│   │       │   │   └── test_scanner.py
│   │       │   ├── utils/
│   │       │   │   ├── test_batch_operations.py
│   │       │   │   ├── test_cache_core.py
│   │       │   │   ├── test_cache_helpers.py
│   │       │   │   ├── test_client.py
│   │       │   │   └── test_summarizer.py
│   │       │   ├── test_config.py
│   │       │   ├── test_server_core.py
│   │       │   ├── test_server_helpers.py
│   │       │   └── test_server_routes.py
│   │       └── unit_tests_docs/
│   │           ├── ATDD_API.md
│   │           ├── ATDD_CLI.md
│   │           ├── ATDD_GUARDIAN_AGENT.md
│   │           └── ATDD_MCP.md
│   ├── README.md
│   ├── __init__.py
│   ├── conftest.py
│   └── conftest_isolated.py
├── .coveragerc
├── .cursorrules
├── .env
├── .env.example
├── .flake8
├── .gitignore
├── .pre-commit-config.yaml
├── .python-version
├── Jenkinsfile
├── Makefile
├── README.md
├── cost_decree.json
├── generate_map.py
├── generate_map_v2.py
├── login_output.txt
├── pyproject.toml
├── pytest.ini
├── requirements.txt
└── sonar-project.properties
```
