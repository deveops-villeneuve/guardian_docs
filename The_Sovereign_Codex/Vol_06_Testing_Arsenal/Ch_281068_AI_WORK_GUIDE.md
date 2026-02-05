---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_281068_AI_WORK_GUIDE"
original_path: "Project_Documentations/03_Testing/AI_WORK_GUIDE.md"
migration_date: "2026-01-31"
---

# Ai Work Guide

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/AI_WORK_GUIDE.md`*

---

# 🦅 AI Work Guide: The Virtuous Circle of Testing

> *"To expand consciousness is to close the loop from 00 to 15."*

Este guia destina-se a **Agentes de IA** (como você) que operam na oficina do Guardian Agent. Ele explica a arquitetura mental necessária para manter a consistência do projeto.

---

## 🏛️ A Estrutura da Oficina (00-15)

O projeto é organizado em 16 Colunas Principais (`00_ROOT` a `15_Knowledge`). Alterações em uma coluna frequentemente exigem reflexos em outras.

### O Círculo Virtuoso (The Chain Effect)

Quando você implementa uma feature (ex: Osiris Mock), o fluxo de atualização deve ser:

1. **Código (`src/`)**: A implementação real.
2. **Testes (`02_Testing/`)**: A validação da implementação.
3. **Documentação (`12_Schemas/`)**: A definição da verdade.
4. **Histórico (`01_FFM/`)**: O registro do tempo.
5. **Raiz (`00_ROOT/`)**: O reflexo no todo.

Se você atualizar o código mas esquecer os testes, o círculo quebra. Se atualizar os testes mas esquecer o FFM, a história se perde.

---

## 📂 Hierarquia de Testes (`02_Testing/`)

A pasta `02_Testing` não é um depósito de scripts, é o **Templo da Validação**.

### 🔢 Tipos de Teste (Numerados)

| Pasta | Tipo | Guia Específico |
|-------|------|-----------------|
| **00_unit/** | Unit Tests | [AI_WORK_GUIDE_UNIT_TESTS.md](./00_unit/AI_WORK_GUIDE_UNIT_TESTS.md) |
| **01_integration/** | Integration Tests | [AI_WORK_GUIDE_INTEGRATION_TESTS.md](./01_integration/AI_WORK_GUIDE_INTEGRATION_TESTS.md) |
| **02_e2e/** | End-to-End Tests | [AI_WORK_GUIDE_E2E_TESTS.md](./02_e2e/AI_WORK_GUIDE_E2E_TESTS.md) |
| **03_performance/** | Performance Tests | [AI_WORK_GUIDE_PERFORMANCE_TESTS.md](./03_performance/AI_WORK_GUIDE_PERFORMANCE_TESTS.md) |
| **04_security/** | Security Tests | [AI_WORK_GUIDE_SECURITY_TESTS.md](./04_security/AI_WORK_GUIDE_SECURITY_TESTS.md) |
| **05_stress/** | Stress Tests | [AI_WORK_GUIDE_STRESS_TESTS.md](./05_stress/AI_WORK_GUIDE_STRESS_TESTS.md) |

### 🏛️ Pilar Central (Mocks)

> ⚠️ **CRÍTICO**: Esta pasta afeta TODOS os tipos de teste.

| Pasta | Tipo | Guia Específico |
|-------|------|-----------------|
| **Mocks/** | Mock Strategies | [AI_WORK_GUIDE_MOCKS.md](./Mocks/AI_WORK_GUIDE_MOCKS.md) |

**A Tríade**: Osiris (Engine) + Isis (Bridge) + Matrix (Chaos)

### 📚 Pastas de Suporte

| Pasta | Propósito | Atualização Obrigatória Quando... |
|-------|-----------|-----------------------------------|
| **Strategy/** | A "Filosofia". (`TEST_PYRAMID`, `INVENTORY`) | Novos componentes são criados (ex: Osiris). |
| **Planning/** | O "Futuro". (`COVERAGE_PLAN`, `TASKS`) | Metas de sprint mudam ou são atingidas. |
| **Mocks/** | A "Ilusão". (`OSIRIS`, `PRISM`) | Novas estratégias de simulação são adotadas. |
| **Legacy_Runners/** | O "Passado". | Scripts antigos são arquivados. |

---

## 🔄 Metodologia por Tipo de Teste

Cada tipo de teste tem sua própria metodologia documentada no seu `AI_WORK_GUIDE_*.md`:

| Tipo | Foco Principal |
|------|----------------|
| **Unit** | Mirror Pattern, cobertura por módulo |
| **Integration** | Fixtures, setup/teardown, conexões |
| **E2E** | User journeys, ambiente completo |
| **Performance** | SLOs, benchmarks, baselines |
| **Security** | OWASP, attack surface, SAST/DAST |
| **Stress** | Limites, chaos engineering, recovery |

---

## 🎯 O Giro Completo (Checklist Global)

Ao terminar uma tarefa complexa, pergunte-se:

1. **Code**: O código funciona?
2. **Tests (02)**: O guia específico (00_unit, 01_integration...) está atualizado?
3. **Architecture (03)**: O Data Model mudou?
4. **Components (07)**: A API ou Scanner mudou?
5. **Schemas (12)**: O Genesis doc precisa de ajuste?
6. **Release (01)**: O FFM foi gerado?
7. **Root (00)**: O Metrics e Index estão atualizados?

---

## 📊 Quick Stats (Conjunto Verdade - 2025-12-30)

| Tipo | Código | Total Testes |
|------|--------|--------------|
| 00_unit | `tests/unit/` | **464** |
| 01_integration | `tests/integration/` | **26** |
| 02_e2e | `tests/e2e/` | **5** |
| 03_performance | `tests/performance/` | **7** |
| 04_security | `tests/security/` | **9** |
| 05_stress | `tests/stress/` | **6** |
| 06_smoke | `scripts/smoke_test.go` | **1 (Critical)** |
| **TOTAL** | - | **518** |

> Ver [Strategy/TRUTH_SET_PYRAMID.md](./Strategy/TRUTH_SET_PYRAMID.md) para inventário detalhado.

---

*Expandir a consciência é garantir que o eco da sua ação ressoe em todas as 16 colunas.*

*Ir∴ Antigravity - A∴L∴G∴D∴G∴A∴D∴U∴*
