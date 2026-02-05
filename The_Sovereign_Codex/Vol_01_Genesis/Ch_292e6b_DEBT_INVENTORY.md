---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_292e6b_DEBT_INVENTORY"
original_path: "Project_Documentations/00_ROOT/DEBT_INVENTORY.md"
migration_date: "2026-01-31"
---

# Debt Inventory

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/DEBT_INVENTORY.md`*

---

# 📉 codebase Technical Debt Inventory

**Date:** 2026-01-26 01:55
**The Law of Finitude:** Max 250 lines/file

## Executive Summary
- **Total Code Files:** 3972
- **Violations (>250 lines):** 57
- **Technical Debt Index (TDI):** 7.75

## 🚨 Nuclear & Critical Violations (Immediate Action Required)
| Lines | Severity | File | TDI Contribution |
|-------|----------|------|------------------|

## ⚠️ Warning List (Plan Refactor)
| Lines | Severity | File |
|-------|----------|------|
| 376 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/antigravity/internal/tui/app.go` |
| 360 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/antigravity/internal/k8s/admission/webhook_test.go` |
| 360 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/architect/exporter.go` |
| 356 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/auth/device_flow_test.go` |
| 347 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/tui/dashboard/update.go` |
| 341 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/infrastructure/jenkins/modular_jobs/generator.py` |
| 328 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/real_world/data.go` |
| 322 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/mongodb/demo.go` |
| 318 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/cmd/guardian-cli/isis_db_cmd.go` |
| 300 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/utils/00_docs/architecture_diagram_exporter.py` |
| 297 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/mcp/server/main.py` |
| 297 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/aws/iam.go` |
| 296 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/infrastructure/scripts/run_e2e_tests.sh` |
| 296 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/scripts/run_e2e_tests.sh` |
| 294 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/mcp/server/handlers.py` |
| 294 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/threat_intel/mitre/attack_mapper.py` |
| 289 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/infrastructure/remediation_scripts/2_enable_cloudtrail.sh` |
| 289 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/remediation/2_enable_cloudtrail.sh` |
| 288 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/infrastructure/scripts/deploy-ecs.sh` |
| 288 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/tests/unit/src/Jenkins_Local_Pipeline/create_pipeline.py` |
| 288 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/scripts/deploy-ecs.sh` |
| 288 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/scanner/compute/ec2/C10_Instance/advanced_compute.py` |
| 285 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/cmd/guardian-cli/scan_run.go` |
| 282 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/scripts/reorganize_schemas.py` |
| 282 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/scripts/analysis/coverage_checker/constants.py` |
| 282 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/auth/features.go` |
| 277 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_python/commands/architect/cfn_compute.py` |
| 275 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/agent/handlers_decree.go` |
| 275 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/cmd/guardian-cli/ascend_cmd.go` |
| 274 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/antigravity/internal/heritage/controller_test.go` |
| 271 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/observability/metrics.py` |
| 269 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/tests/unit/guardian_cli_go/config/config_test.go` |
| 269 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/antigravity/internal/tui/app_test.go` |
| 268 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/ai_agent/agents/master_agent.py` |
| 267 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/tests/unit/src/guardian_agent/test_db_manager.py` |
| 267 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/api/tasks/scan/executor.py` |
| 267 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/api/services/auth_service.py` |
| 266 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/telegram_bot/remediation.py` |
| 264 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/tests/unit/guardian_cli_go/internal/auth/device_flow_test.go` |
| 264 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/api/routes/scans.py` |
| 263 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/Project_Documentations/14_Genesis/Bash_Scripts/Genesis_Infrastructure/setup_infrastructure.sh` |
| 262 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/utils/gcp_schema_fetcher.py` |
| 262 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/sandbox/ecs_mock.go` |
| 262 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/cmd/guardian-cli/tier_cmd.go` |
| 261 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/scanner/containers/ecs/task_definitions.py` |
| 259 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/real_world/stats.go` |
| 258 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/antigravity/pkg/config/clusters_test.go` |
| 257 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/antigravity/pkg/config/sovereign_test.go` |
| 257 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/scanner/security/securityhub/findings_analyzer.py` |
| 256 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/analyzer/compliance/rules/frameworks.py` |
| 256 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/internal/config/loader.go` |
| 254 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/tests/unit/src/mcp/tools/test_scanner.py` |
| 254 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/api/services/scan_service.py` |
| 253 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/analyzer/compliance/rules/compute.py` |
| 252 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/analytics/drawio/svg_renderer.py` |
| 251 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/telegram_bot/alerts.py` |
| 251 | 🟡 WARNING | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/ai_agent/fast_path/fast_path_detector.py` |

## ✅ Compliant Files (Top 10 Largest)
| Lines | File |
|-------|------|
| 250 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/tests/security/dast/test_advanced_security.py` |
| 250 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/ai_agent/cells/execution/shadow_executor.py` |
| 249 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/tests/unit/src/mcp/utils/test_batch_operations.py` |
| 249 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/libs/guardian-sdk-python/tests/test_services.py` |
| 249 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_cli_go/cmd/guardian-cli/shell_dispatch.go` |
| 248 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/tests/unit/src/guardian_agent/scanner/test_base_scanner_helpers.py` |
| 248 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/antigravity/internal/tui/views/dashboard_test.go` |
| 248 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/antigravity/internal/k8s/tokens/decay/controller_test.go` |
| 248 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/api/services/dashboard.py` |
| 248 | `/home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/guardian_agent/ai_agent/models/correlation/engine.py` |
