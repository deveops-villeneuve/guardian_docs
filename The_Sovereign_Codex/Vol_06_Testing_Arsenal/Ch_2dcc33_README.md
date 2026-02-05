---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_2dcc33_README"
original_path: "Project_Documentations/03_Testing/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/README.md`*

---

# 🧪 Documentação e Estratégia de Testes

Este diretório centraliza toda a documentação referente à qualidade e testes do Guardian Agent Enterprise.

## Princípio da Origem Única (`/src`)

> **REGRA DE OURO**: Para que um teste seja considerado "Vivo" e mantido oficialmente, ele deve ter sua origem verificável no código fonte em `/src`.

## Estrutura Atual

```text
02_Testing/
├── README.md                 # Este arquivo
├── AI_WORK_GUIDE.md          # 🦅 Guia de Trabalho para IA (Virtuous Circle)
│
├── Strategy/                 # Documentos de Estratégia
│   ├── TEST_PYRAMID.md
│   └── TESTING_INVENTORY.md
│
├── Planning/                 # Planejamento de Cobertura
│   ├── REFINED_COVERAGE_PLAN.md
│   └── IMPLEMENTATION_TASKS.md
│
├── Mocks/                    # 🎭 Mock Infrastructure
│   ├── OSIRIS_MOCK_ENGINE.md # 🦅 Osiris (Go Internal)
│   ├── PRISM_SCENARIOS.md    # 🎭 Prism (API Contract)
│   └── README.md
│
├── unit/                     # Unit Tests ATDD (Specs)
│   └── ATDD_*.md
│
├── integration/              # Testes de Integração
│   └── ATDD.md
│
├── Legacy_Runners/           # Scripts Legados (Arquivados)
│   ├── TESTE_PRATICO_INTELLIGENCE.sh
│   └── README_TESTES_AWS_REAL.md
│
├── scripts/                  # 🚀 Smoke & Verification
│   └── smoke_test.go         # Sanity Check (K3s/Podman)
│
├── tests/unit/go/            # 🧠 Neural Core & Plugins (v5.0)
│   ├── neural/               # Drift Oracle, Chimera
│   └── plugins/              # Registry, Chaos, Diplomat
│

└── e2e/, performance/, ...   # Outras categorias executáveis
```

## Documentos Chave

| Documento | Descrição |
| :--- | :--- |
| [AI_WORK_GUIDE.md](./AI_WORK_GUIDE.md) | **NEW**: Filosofia e Guia de Atualização (00-15) |
| [Strategy/TEST_PYRAMID.md](Strategy/TEST_PYRAMID.md) | Estratégia de pirâmide de testes |
| [Planning/REFINED_COVERAGE_PLAN.md](Planning/REFINED_COVERAGE_PLAN.md) | Plano ativo de cobertura |
| [Mocks/OSIRIS_MOCK_ENGINE.md](Mocks/osiris/OSIRIS_MOCK_ENGINE.md) | Documentação do Osiris MockSandbox |

## 🔗 Correlação com Componentes

Veja [07_Components/COMPONENT_TEST_CORRELATION.md](../07_Components/COMPONENT_TEST_CORRELATION.md) para análise de gaps.

## ✅ Cobertura FinOps (Release 05)

Todos os novos componentes do FinOps possuem testes unitários nativos:

| Componente | Tipo | Status | Localização |
| :--- | :--- | :--- | :--- |
| `src/bot/feature_flags.go` | Unit (Go) | ✅ Implementado | `src/bot/*_test.go` |
| `src/api/services/notification_handler.go` | Unit (Go) | ✅ Implementado | `src/api/services/*_test.go` |

## Mapeamento para Código Real

| Documentação | Código Real |
| :--- | :--- |
| `02_Testing/unit/` | `tests/unit/src/` |
| `02_Testing/integration/` | `tests/integration/` |
| `02_Testing/e2e/` | `tests/e2e/` |
| `02_Testing/performance/` | `tests/performance/` |
| `02_Testing/security/` | `tests/security/` |
| `02_Testing/stress/` | `tests/stress/` |
| `src/` (Go Modules) | `src/**/` (Native Tests) |
| `02_Testing/unit/go/` | `src/guardian_cli_go/internal/*/` |

## 🔄 Histórico de Cobertura (Círculo Virtuoso)

| Data | Módulo | Tipo | Status |
|------|--------|------|--------|
| 2025-12-30 | CLI Security (panic/memory/antitamper) | Unit (Go) | ✅ Criado |
| 2025-12-30 | CLI Security | Integration (Py) | ⚠️ Falha (Wait for Wiring) |
| 2025-12-30 | CLI Security | Fuzzing (Py) | ✅ Criado |
