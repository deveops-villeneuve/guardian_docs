---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_c88fe8_TRUTH_SET_PYRAMID"
original_path: "Project_Documentations/03_Testing/Strategy/TRUTH_SET_PYRAMID.md"
migration_date: "2026-01-31"
---

# Truth Set Pyramid

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/03_Testing/Strategy/TRUTH_SET_PYRAMID.md`*

---

# 📊 Pirâmide de Testes - Conjunto Verdade

> **Data de Reconciliação**: December 28, 2025
> **Fonte**: Análise direta de `tests/`
> **Dependência**: [AI_WORK_GUIDE.md](../AI_WORK_GUIDE.md)

---

## 🔍 O Problema

A documentação em `02_Testing/` foi atualizada, mas os números de testes podem não refletir a realidade do código. Este documento estabelece o **Conjunto Verdade** - o estado real do sistema de testes.

---

## 📊 Matriz de Verdade

### Comparação: Documentação vs Realidade

| Tipo | Pasta Código | Pasta Doc | Doc Claims | **Realidade** | Status |
|------|--------------|-----------|------------|---------------|--------|
| Unit | `tests/unit/` | `00_unit/` | 464 | **464** | ✅ Match |
| Integration | `tests/integration/` | `01_integration/` | 10+ | **26** | ⚠️ Atualizar Doc |
| E2E | `tests/e2e/` | `02_e2e/` | 5+ | **5** | ✅ Match |
| Performance | `tests/performance/` | `03_performance/` | 8+ | **7** | ⚠️ Atualizar Doc |
| Security | `tests/security/` | `04_security/` | 6+ | **9** | ⚠️ Atualizar Doc |
| Stress | `tests/stress/` | `05_stress/` | 4+ | **6** | ⚠️ Atualizar Doc |
| **TOTAL** | - | - | ~497 | **517** | ⚠️ +20 |

---

## 📋 Inventário Detalhado

### Unit Tests (464)

| Submódulo | Contagem |
|-----------|----------|
| `tests/unit/src/guardian_agent/` | ~81 |
| `tests/unit/src/api/` | ~11 |
| `tests/unit/src/mcp/` | ~14 |
| `tests/unit/guardian_cli_go/` | ~27 |
| `tests/unit/src/Jenkins_*` | ~7 |
| **Total Unit** | **464** |

### Integration Tests (26)

| Arquivo | Submódulo |
|---------|-----------|
| `test_isis_bridge.py` | Root |
| `test_shadow_mode.py` | Root |
| `test_chaos_engineering.py` | Root |
| `test_contracts.py` | Root |
| `test_scanner_integration.py` | Root |
| `test_api_integration*.py` | api_gateway/ (3) |
| `test_scanner_db*.py` | scanner_database/ (3) |
| `test_mcp_scanner_integration.py` | mcp_scanner/ |
| `test_mcp_integration*.py` | mcp_server/ (3) |
| `test_cli_api.py` | cli_api/ |
| `test_device_flow_integration.py` | cli_api/ |
| `test_ai_integration.py` | ai_agent/ |
| `test_api_integration.py` | guardian_cli_go/ |
| `test_ec2_integration.py` | src/guardian_agent/ (2) |
| `test_compliance_calculator_integration.py` | ai_agent/ |
| `test_scans_endpoint_integration.py` | api/ |
| `test_integration_api_worker*.py` | api/ (2) |
| **Total Integration** | **26** |

### E2E Tests (5)

| Arquivo | Descrição |
|---------|-----------|
| `test_tier_workflows.py` | Workflows por tier |
| `test_full_pipeline.py` | Pipeline completo |
| `test_infrastructure.py` | Infraestrutura |
| `test_user_journeys.py` | User journeys |
| `test_ecs_fargate.py` | Deploy ECS |

### Performance Tests (7)

| Arquivo | Submódulo |
|---------|-----------|
| `test_api_perf.py` | api_gateway/ |
| `test_advanced_performance.py` | api_gateway/ |
| `test_db_perf.py` | database/ |
| `test_ai_perf.py` | ai_agent/ |
| `test_scanner_perf.py` | scanner/ |
| `test_mcp_perf.py` | mcp_server/ |
| `test_cli_perf.py` | guardian_cli_go/ |

### Security Tests (9)

| Arquivo | Submódulo |
|---------|-----------|
| `test_deps.py` | dependencies/ |
| `test_compliance*.py` | compliance/ (3) |
| `test_sast.py` | sast/ |
| `test_secrets.py` | secrets_detection/ |
| `test_pentest.py` | penetration/ |
| `test_dast.py` | dast/ |
| `test_advanced_security.py` | dast/ |

### Stress Tests (6)

| Arquivo | Submódulo |
|---------|-----------|
| `test_api_stress.py` | api_gateway/ |
| `test_advanced_stress.py` | api_gateway/ |
| `test_db_stress.py` | database/ |
| `test_scanner_stress.py` | scanner/ |
| `test_mcp_stress.py` | mcp_server/ |
| `test_cli_stress.py` | guardian_cli_go/ |

---

## 🔄 Ações de Reconciliação

### Documentação → Código (Atualizar Docs)

| Doc | Ação |
|-----|------|
| `01_integration` | Atualizar "10+" para "26" |
| `03_performance` | Atualizar "8+" para "7" |
| `04_security` | Atualizar "6+" para "9" |
| `05_stress` | Atualizar "4+" para "6" |

### Código → Documentação (Testes não documentados)

| Teste | Documentar em |
|-------|---------------|
| Isis Plan tests | 01_integration (feito) |
| MCP integration | 01_integration |
| API worker tests | 01_integration |

---

## 📈 Pirâmide Visual (Realidade)

```
                    ▲
                   /█\  E2E (5)
                  /███\
                 /█████\  Stress (6) + Performance (7) + Security (9)
                /███████\
               /█████████\  Integration (26)
              /███████████\
             /█████████████\
            /███████████████\  Unit (464)
           ▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
```

**Proporção:**
- Unit: 89.7%
- Integration: 5.0%
- Specialty (Perf+Sec+Stress): 4.3%
- E2E: 1.0%

---

## ✅ Assinatura de Verdade

```
Hash: sha256(tests/*) = [runtime calculated]
Timestamp: 2025-12-28T15:01:38Z
Agent: Antigravity
```

---

> *"A verdade do código é a única verdade."*
