---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_3ddb04_TESTING_INVENTORY"
original_path: "Project_Documentations/03_Testing/Strategy/TESTING_INVENTORY.md"
migration_date: "2026-01-31"
---

# Testing Inventory

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Strategy/TESTING_INVENTORY.md`*

---

# Inventário de Testes e Estratégia

> [!IMPORTANT]
> **Definição de Live Code**: Apenas testes que se originam ou validam diretamente o código em `/src` são considerados "Vivos". Demais testes devem ser avaliados.

## ✅ Live Code Tests (Origem: `/src`)

Estes testes estão alinhados com a estrutura moderna do projeto.

| Diretório de Teste | Alvo (`src/...`) | Tipo | Status |
|---|---|---|---|
| `tests/unit/src/api` | `src/api` | Unitário | Ativo |
| `tests/unit/src/cli` | `src/cli` | Unitário | Ativo |
| `tests/unit/src/guardian_agent` | `src/guardian_agent` | Unitário | Ativo |
| `tests/unit/guardian_cli_go/internal/schema` | `src/guardian_cli_go/internal/schema` | Unitário | **Osiris** |
| `tests/unit/guardian_cli_go/internal/sandbox` | `src/guardian_cli_go/internal/sandbox` | Unitário | **Osiris** |
| `tests/integration/cli_api` | `src/cli`, `src/api` | Integração | Ativo |
| `tests/integration/mcp` | `src/mcp` | Integração | Ativo |
| `tests/integration/scanners` | `src/guardian_agent/scanner` | Integração | Ativo |

## ⚠️ Non-Compliant / Legacy Tests (Para Decisão)

Estes testes não seguem a origem única `/src` ou são scripts soltos.

| Arquivo/Diretório | Descrição | Ação Recomendada |
|---|---|---|
| `tests/e2e/` | Testes End-to-End gerais. | Migrar para `tests/integration` ou manter como camada superior explícita. |
| `tests/performance/` | Testes de carga/stress. | Consolidar em `tests/performance` vinculado ao `src`. |
| `scripts/test_gemini_quick.py` | Script solto de teste Gemini. | Migrar para `tests/integration/ai`. |
| `scripts/run_isolated_tests.sh` | Script runner. | Substituir por targets no `Makefile` ou `pytest`. |
| `scripts/run_real_test.sh` | Script runner. | Substituir por targets no `Makefile`. |
| `Podman/infrastructure/scripts/test-services.sh` | Teste infra Podman. | Manter apenas se infra-cobrado, mover para `tests/infra`. |

## 📉 Arquivos Restaurados
*   `ATDD_API.md`, `ATDD_CLI.md`, `ATDD_GUARDIAN_AGENT.md`, `ATDD_MCP.md`: Copiados de `tests/unit/src/unit_tests_docs/` para `Project_Documentations/02_Testing/ATDD/`.
