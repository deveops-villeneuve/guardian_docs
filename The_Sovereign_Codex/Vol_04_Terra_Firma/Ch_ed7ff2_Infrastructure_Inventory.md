---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_ed7ff2_Infrastructure_Inventory"
original_path: "Project_Documentations/15_Knowledge/Wiki/Infrastructure-Inventory.md"
migration_date: "2026-01-31"
---

# Infrastructure-Inventory

> *From 📙 O Território Físico | Source: `Project_Documentations/15_Knowledge/Wiki/Infrastructure-Inventory.md`*

---

🔍 Scanning infrastructure components...
# 🏗️ Infrastructure & Components Inventory

> Generated: 2026-01-15T21:57:09.824158

---

## 📊 Summary

| Category | Count |
|----------|-------|
| Containers | 13 |
| K8S Manifests | 104 |
| Terraform Files | 71 |
| Compose Files | 19 |
| Services | 13 |
| Api Endpoints | 27 |
| Scripts | 123 |
| Github Actions | 4 |
| Documentation Pillars | 25 |
| Code Modules | 16 |

---

## 🐳 Containers (Dockerfiles)

| Name | Path |
|------|------|
| podman | `infrastructure/podman/Dockerfile` |
| guardian_cli_go | `src/guardian_cli_go/Dockerfile` |
| podman | `infrastructure/podman/Dockerfile.agent` |
| docker | `infrastructure/podman/legacy_transfer/docker/Dockerfile.mcp` |
| docker | `infrastructure/podman/legacy_transfer/docker/Dockerfile.api` |
| dockerfiles | `infrastructure/docker/dockerfiles/Dockerfile.mcp` |
| dockerfiles | `infrastructure/docker/dockerfiles/Dockerfile.worker` |
| dockerfiles | `infrastructure/docker/dockerfiles/Dockerfile.api` |
| dockerfiles | `infrastructure/docker/dockerfiles/Dockerfile.cli` |
| dockerfiles | `infrastructure/docker/dockerfiles/Dockerfile.matrix` |
| docker | `infrastructure/docker/docker/Dockerfile.mcp` |
| docker | `infrastructure/docker/docker/Dockerfile.worker` |
| docker | `infrastructure/docker/docker/Dockerfile.api` |

---

## 🐙 Docker Compose

### `infrastructure/podman/domains/operations/docker-compose.operations.yml`
**Services (4):** celery-worker, celery-beat, flower, guardian-network

### `infrastructure/podman/domains/presentation/docker-compose.presentation.yml`
**Services (5):** api-gateway, panopticon, mcp-server, bot, guardian-network

### `infrastructure/podman/domains/ai/docker-compose.ai.yml`
**Services (4):** ai-orchestrator, ai-anomaly, ai-cost, guardian-network

### `infrastructure/podman/domains/security/docker-compose.security.yml`
**Services (4):** scanner-security, scanner-infra, decree-engine, guardian-network

### `infrastructure/podman/domains/finops/docker-compose.finops.yml`
**Services (2):** finance, guardian-network

### `infrastructure/podman/domains/shared/docker-compose.shared.yml`
**Services (6):** mongodb, redis, mongodb_data, mongodb_config, redis_data, guardian-network

### `infrastructure/podman/stacks/docker-compose.full.yml`
**Services (0):** 

### `infrastructure/podman/stacks/docker-compose.dev.yml`
**Services (5):** mongodb, redis, api, mongodb_dev_data, guardian-dev

### `infrastructure/podman/containers/DevSecOps/docker-compose.devsecops.yml`
**Services (16):** devops-network, jenkins_home, sonar_data, sonar_extensions, sonar_logs, postgres_data, nexus_data, registry_data, jenkins-master, jenkins-slave-ci
*...and 6 more*

### `infrastructure/docker/docker/docker-compose.full.yml`
**Services (10):** mongodb, redis, api, worker, mcp, beat, flower, guardian-network, mongodb_data, redis_data

### `infrastructure/docker/docker/docker-compose.mcp.yml`
**Services (11):** redis, mongodb, api-gateway, celery-worker, mcp-server, flower, redis_data, mongodb_data, flower_data, mcp_cache
*...and 1 more*

### `infrastructure/docker/docker/docker-compose.ci.yml`
**Services (6):** redis, mongodb, api-gateway, redis_data, mongodb_data, default

### `infrastructure/docker/docker/docker-compose.podman.yml`
**Services (6):** redis, mongodb, api-gateway, celery-worker, flower, default

### `infrastructure/docker/docker/docker-compose.api.yml`
**Services (8):** redis, mongodb, api-gateway, celery-worker, flower, redis_data, mongodb_data, default

### `infrastructure/docker/docker/docker-compose.ecs-fargate.yml`
**Services (7):** redis, mongodb, api-gateway, celery-worker, flower, mongodb_data, guardian-network

### `infrastructure/docker/docker/docker-compose.e2e-override.yml`
**Services (5):** redis, mongodb, api-gateway, celery-worker, flower

### `infrastructure/docker/compose/docker-compose.yml`
**Services (10):** redis, mongodb, api-gateway, celery-worker, flower, mcp-server, matrix, redis_data, mongodb_data, guardian-network

### `tests/mocks/localstack/docker-compose.localstack.yml`
**Services (2):** localstack, guardian-network

### `src/guardian_agent_enterprise/infra/docker-compose.ledger.yaml`
**Services (2):** cli, sovereign_mesh

---

## ☸️ Kubernetes Manifests

| Kind | Name | Path |
|------|------|------|
| Pod | guardian-final | `guardian-final.yaml` |
| Secret | secrets | `infrastructure/kubernetes/manifests/secrets.yaml` |
| Namespace | namespace | `infrastructure/kubernetes/manifests/namespace.yaml` |
| ConfigMap | configmap | `infrastructure/kubernetes/manifests/configmap.yaml` |
| Namespace | devsecops-stack | `infrastructure/kubernetes/manifests/devsecops/devsecops-stack.yaml` |
| Deployment | deployment | `infrastructure/kubernetes/manifests/devsecops/01-jenkins/deployment.yaml` |
| Service | service | `infrastructure/kubernetes/manifests/devsecops/01-jenkins/service.yaml` |
| ConfigMap | configmap | `infrastructure/kubernetes/manifests/devsecops/01-jenkins/configmap.yaml` |
| PersistentVolumeClaim | pvc | `infrastructure/kubernetes/manifests/devsecops/01-jenkins/pvc.yaml` |
| Namespace | namespace | `infrastructure/kubernetes/manifests/devsecops/00-namespace/namespace.yaml` |
| Deployment | deployment | `infrastructure/kubernetes/manifests/devsecops/02-sonarqube/deployment.yaml` |
| Service | service | `infrastructure/kubernetes/manifests/devsecops/02-sonarqube/service.yaml` |
| ConfigMap | configmap | `infrastructure/kubernetes/manifests/devsecops/02-sonarqube/configmap.yaml` |
| PersistentVolumeClaim | pvc | `infrastructure/kubernetes/manifests/devsecops/02-sonarqube/pvc.yaml` |
| Deployment | deployment | `infrastructure/kubernetes/manifests/devsecops/03-nexus/deployment.yaml` |
| Service | service | `infrastructure/kubernetes/manifests/devsecops/03-nexus/service.yaml` |
| PersistentVolumeClaim | pvc | `infrastructure/kubernetes/manifests/devsecops/03-nexus/pvc.yaml` |
| Deployment | deployment | `infrastructure/kubernetes/manifests/devsecops/08-argocd/deployment.yaml` |
| Service | service | `infrastructure/kubernetes/manifests/devsecops/08-argocd/service.yaml` |
| Deployment | deployment | `infrastructure/kubernetes/manifests/devsecops/04-registry/deployment.yaml` |
| Service | service | `infrastructure/kubernetes/manifests/devsecops/04-registry/service.yaml` |
| PersistentVolumeClaim | pvc | `infrastructure/kubernetes/manifests/devsecops/04-registry/pvc.yaml` |
| Ingress | ingress | `infrastructure/kubernetes/manifests/devsecops/09-ingress/ingress.yaml` |
| Deployment | deployment | `infrastructure/kubernetes/manifests/devsecops/07-devlake/deployment.yaml` |
| Service | service | `infrastructure/kubernetes/manifests/devsecops/07-devlake/service.yaml` |
| PersistentVolumeClaim | pvc | `infrastructure/kubernetes/manifests/devsecops/07-devlake/pvc.yaml` |
| Deployment | deployment | `infrastructure/kubernetes/manifests/devsecops/06-grafana/deployment.yaml` |
| Service | service | `infrastructure/kubernetes/manifests/devsecops/06-grafana/service.yaml` |
| ConfigMap | configmap | `infrastructure/kubernetes/manifests/devsecops/06-grafana/configmap.yaml` |
| PersistentVolumeClaim | pvc | `infrastructure/kubernetes/manifests/devsecops/06-grafana/pvc.yaml` |
| ... | *74 more* | |

---

## 🏗️ Terraform

| File | Path |
|------|------|
| main.tf | `infrastructure/aws/modules/ecs-service/main.tf` |
| main.tf | `infrastructure/aws/modules/vpc/main.tf` |
| main.tf | `infrastructure/aws/modules/service-discovery/main.tf` |
| main.tf | `infrastructure/aws/modules/iam/main.tf` |
| main.tf | `infrastructure/aws/modules/ecr/main.tf` |
| main.tf | `infrastructure/aws/modules/observability/main.tf` |
| main.tf | `infrastructure/aws/modules/ecs-cluster/main.tf` |
| main.tf | `infrastructure/aws/modules/ecs-autoscaling/main.tf` |
| main.tf | `infrastructure/aws/modules/alb/main.tf` |
| main.tf | `infrastructure/aws/environments/dev/main.tf` |
| main.tf | `infrastructure/aws/environments/prod/main.tf` |
| variables.tf | `infrastructure/aws/terraform_legacy/ecs-fargate/variables.tf` |
| outputs.tf | `infrastructure/aws/terraform_legacy/ecs-fargate/outputs.tf` |
| ecs.tf | `infrastructure/aws/terraform_legacy/ecs-fargate/ecs.tf` |
| main.tf | `infrastructure/aws/terraform_legacy/ecs-fargate/main.tf` |
| variables.tf | `infrastructure/00_ISIS_Terraform/variables.tf` |
| outputs.tf | `infrastructure/00_ISIS_Terraform/outputs.tf` |
| providers.tf | `infrastructure/00_ISIS_Terraform/providers.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/main.tf` |
| outputs.tf | `infrastructure/00_ISIS_Terraform/modules/applications/isis_mirror/outputs.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/applications/isis_mirror/main.tf` |
| variables.tf | `infrastructure/00_ISIS_Terraform/modules/ecs_service/variables.tf` |
| outputs.tf | `infrastructure/00_ISIS_Terraform/modules/ecs_service/outputs.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/ecs_service/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/identity/iam/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/database/docdb/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/network/vpc/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/network/subnets/private/main.tf` |
| variables.tf | `infrastructure/00_ISIS_Terraform/modules/task_definition/variables.tf` |
| outputs.tf | `infrastructure/00_ISIS_Terraform/modules/task_definition/outputs.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/task_definition/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/compute/ecs/cluster/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/storage/efs/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/security/groups/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/observability/cloudwatch/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/artifacts/ecr/main.tf` |
| main.tf | `infrastructure/00_ISIS_Terraform/modules/blockchain/fabric/main.tf` |
| service_ledger.tf | `infrastructure/01_Osiris_Horus_Terraform/service_ledger.tf` |
| service_neural.tf | `infrastructure/01_Osiris_Horus_Terraform/service_neural.tf` |
| service_brain.tf | `infrastructure/01_Osiris_Horus_Terraform/service_brain.tf` |
| variables.tf | `infrastructure/01_Osiris_Horus_Terraform/variables.tf` |
| outputs.tf | `infrastructure/01_Osiris_Horus_Terraform/outputs.tf` |
| providers.tf | `infrastructure/01_Osiris_Horus_Terraform/providers.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/main.tf` |
| variables.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/ecs_service/variables.tf` |
| outputs.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/ecs_service/outputs.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/ecs_service/main.tf` |
| variables.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/encrypted_storage/variables.tf` |
| outputs.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/encrypted_storage/outputs.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/encrypted_storage/main.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/presentation/s3_website/main.tf` |
| variables.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/task_definition/variables.tf` |
| outputs.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/task_definition/outputs.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/task_definition/main.tf` |
| variables.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/edge_security/variables.tf` |
| outputs.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/edge_security/outputs.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/edge_security/main.tf` |
| variables.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/sovereign_network/variables.tf` |
| outputs.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/sovereign_network/outputs.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/sovereign_network/main.tf` |
| variables.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/iam_dna/variables.tf` |
| outputs.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/iam_dna/outputs.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/iam_dna/main.tf` |
| variables.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/fargate_cluster/variables.tf` |
| outputs.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/fargate_cluster/outputs.tf` |
| main.tf | `infrastructure/01_Osiris_Horus_Terraform/modules/fargate_cluster/main.tf` |
| variables.tf | `tests/e2e/terraform/variables.tf` |
| main.tf | `tests/e2e/terraform/main.tf` |
| main.tf | `examples/terraform/01_aws_security_baseline/main.tf` |
| aws_sentinel.tf | `src/guardian_agent_enterprise/infra/aws_sentinel.tf` |
| gcp_sentinel.tf | `src/guardian_agent_enterprise/infra/gcp_sentinel.tf` |

---

## 🔧 Services

| Service | Path | Python | Go | TypeScript |
|---------|------|--------|-----|------------|
| **api** | `src/api` | 45 | 3 | 0 |
| **bot** | `src/bot` | 0 | 2 | 0 |
| **cli** | `src/cli` | 15 | 0 | 0 |
| **finance** | `src/finance` | 0 | 1 | 0 |
| **frontend** | `src/frontend` | 0 | 0 | 0 |
| **guardian-panopticon** | `src/guardian-panopticon` | 1 | 0 | 3640 |
| **guardian_agent** | `src/guardian_agent` | 889 | 0 | 0 |
| **guardian_cli_go** | `src/guardian_cli_go` | 0 | 292 | 0 |
| **guardian_master_backend** | `src/guardian_master_backend` | 0 | 6 | 0 |
| **mcp** | `src/mcp` | 31 | 0 | 0 |
| **remediation** | `src/remediation` | 1 | 0 | 0 |
| **telegram_bot** | `src/telegram_bot` | 5 | 0 | 0 |
| **web** | `src/web` | 7 | 0 | 0 |

---

## 💾 Database Configurations

| Type | Path | Note |
|------|------|------|
| mongodb | `infrastructure/kubernetes/manifests/services/mongodb-svc.yaml` |  |
| mongodb | `infrastructure/kubernetes/manifests/deployments/mongodb.yaml` |  |
| redis | `infrastructure/kubernetes/manifests/services/redis-svc.yaml` |  |
| redis | `infrastructure/kubernetes/manifests/deployments/redis.yaml` |  |
| mongodb | `.env.test.remote` | connection config |
| redis | `.env.test.remote` | connection config |
| mongodb | `.env` | connection config |
| mongodb | `.env.example` | connection config |
| mongodb | `infrastructure/podman/containers/GA_Light/Config/.env.podman` | connection config |
| redis | `infrastructure/podman/containers/GA_Light/Config/.env.podman` | connection config |
| mongodb | `infrastructure/podman/containers/Full/Config/.env.podman` | connection config |
| redis | `infrastructure/podman/containers/Full/Config/.env.podman` | connection config |
| mongodb | `src/api/core/config.py` | connection config |
| redis | `src/api/core/config.py` | connection config |

---

## 🔌 API Definitions

| Type | Path |
|------|------|
| openapi | `api/specs/openapi.yaml` |
| openapi | `Project_Documentations/03_Architecture/01_Application_Layers/01_presentation/api/openapi.yaml` |
| fastapi_route | `tests/unit/src/api/routes/test_compliance.py` |
| fastapi_route | `tests/unit/src/api/routes/test_reports.py` |
| fastapi_route | `tests/unit/src/api/routes/test_resources.py` |
| fastapi_route | `tests/unit/src/api/routes/__init__.py` |
| fastapi_route | `tests/unit/src/api/routes/test_scans.py` |
| fastapi_route | `tests/unit/src/api/routes/test_findings.py` |
| fastapi_route | `tests/unit/src/api/routes/test_auth.py` |
| fastapi_route | `tests/unit/src/api/routes/test_admin.py` |
| fastapi_route | `src/api/routes/oauth.py` |
| fastapi_route | `src/api/routes/admin.py` |
| fastapi_route | `src/api/routes/auth.py` |
| fastapi_route | `src/api/routes/compliance.py` |
| fastapi_route | `src/api/routes/security_frameworks.py` |
| fastapi_route | `src/api/routes/mesh.py` |
| fastapi_route | `src/api/routes/threat_intel.py` |
| fastapi_route | `src/api/routes/reports.py` |
| fastapi_route | `src/api/routes/scans.py` |
| fastapi_route | `src/api/routes/__init__.py` |
| ... | *7 more* |

---

## 📦 Code Modules

| Module | Python | Go | TS | Has Main |
|--------|--------|----|----|----------|
| **guardian-panopticon** | 1 | 0 | 3640 |  |
| **guardian_agent_enterprise** | 0 | 2 | 0 |  |
| **guardian_cli_go.backup.20260104_003656** | 0 | 84 | 0 | ✅ |
| **telegram_bot** | 5 | 0 | 0 |  |
| **api** | 45 | 3 | 0 | ✅ |
| **web** | 7 | 0 | 0 |  |
| **mcp** | 31 | 0 | 0 |  |
| **remediation** | 1 | 0 | 0 |  |
| **guardian_agent** | 889 | 0 | 0 | ✅ |
| **guardian_cli_go** | 0 | 292 | 0 | ✅ |
| **finance** | 0 | 1 | 0 |  |
| **frontend** | 0 | 0 | 0 |  |
| **cli** | 15 | 0 | 0 | ✅ |
| **guardian_cli_python** | 10 | 0 | 0 | ✅ |
| **bot** | 0 | 2 | 0 |  |
| **guardian_master_backend** | 0 | 6 | 0 |  |

---

## 📚 Documentation Pillars

| Pillar | Files | Subdirs |
|--------|-------|---------|
| 00_ROOT | 24 | 2 |
| 00_Zero_Day_Genesis | 2637 | 3 |
| 01_FFM | 14 | 1 |
| 01_Source | 209 | 4 |
| 02_Testing | 3364 | 16 |
| 03_Architecture | 84 | 8 |
| 03_infrastructure | 13 | 1 |
| 04_As_Is | 3 | 1 |
| 05_Design | 53 | 2 |
| 06_Cycles | 8 | 1 |
| 07_Components | 19 | 7 |
| 08_Technical | 12 | 1 |
| 09_Guides | 27 | 1 |
| 10_Planning | 15 | 1 |
| 11_Reports | 74 | 1 |
| 12_Schema_Horus_Protocol | 1223 | 416 |
| 13_Historical | 13 | 1 |
| 14_Genesis | 33 | 6 |
| 15_Knowledge | 29 | 1 |
| 16_Mockups_ISIS | 1224 | 416 |
| 16_Mockups_THOTH_GCP | 139 | 138 |
| 17_Decree_Schema | 68 | 6 |
| 18_Guardian_CLI | 13 | 1 |
| Enterprise_Guardian_Orcestrations_EGO | 2 | 1 |
| Manifest_Guardian_Agent_Enterprise | 65 | 1 |

---

## 🚀 GitHub Actions

| Workflow | File |
|----------|------|
| Code Quality | `lint.yml` |
| CI | `ci.yml` |
| 🛡️ Sovereign Distribution Forge | `sovereign-release.yml` |
| E2E Tests | `e2e-tests.yml` |

---

## 📜 Utility Scripts

| Script | Type |
|--------|------|
| `scripts/deploy_remote.sh` | .sh |
| `scripts/run_coverage.sh` | .sh |
| `scripts/run_isolated_tests.sh` | .sh |
| `scripts/deploy-ecs.sh` | .sh |
| `scripts/run-with-podman.sh` | .sh |
| `scripts/verify_remote_infra.sh` | .sh |
| `scripts/verify_k3s_logs.sh` | .sh |
| `scripts/init_venv.sh` | .sh |
| `scripts/sync_governance.sh` | .sh |
| `scripts/remote_sync.sh` | .sh |
| `scripts/pre-commit.sh` | .sh |
| `scripts/fix_k3s_gateway.sh` | .sh |
| `scripts/verify_v4_advanced.sh` | .sh |
| `scripts/start-flower.sh` | .sh |
| `scripts/start_api_gateway.sh` | .sh |
| `scripts/run_e2e_podman.sh` | .sh |
| `scripts/remote_build_v4.sh` | .sh |
| `scripts/start_mcp_podman.sh` | .sh |
| `scripts/run_real_test.sh` | .sh |
| `scripts/verify_v4_e2e.sh` | .sh |
| `scripts/start-remote-api.sh` | .sh |
| `scripts/podman-remote.sh` | .sh |
| `scripts/shutdown_k3s.sh` | .sh |
| `scripts/purge_genesis.sh` | .sh |
| `scripts/test-services.sh` | .sh |
| `scripts/deploy-remote-83.sh` | .sh |
| `scripts/start-celery-worker.sh` | .sh |
| `scripts/run_e2e_tests.sh` | .sh |
| `scripts/deploy-sovereign-v4.sh` | .sh |
| `scripts/setup_pre_commit.sh` | .sh |
| *...93 more* | |

---

> *Scanned /home/villeneuve/Documentos/Github/guardian_agent_enterprise*
