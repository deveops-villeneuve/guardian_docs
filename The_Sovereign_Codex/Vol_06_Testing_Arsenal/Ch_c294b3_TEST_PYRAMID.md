---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_c294b3_TEST_PYRAMID"
original_path: "Project_Documentations/03_Testing/Strategy/TEST_PYRAMID.md"
migration_date: "2026-01-31"
---

# Test Pyramid

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Strategy/TEST_PYRAMID.md`*

---

# 🔺 Pirâmide de Testes - Guardian Agent Enterprise

> **Release:** 06 - Justo e Perfeito
> **Atualizado:** 2026-01-02

---

## 🔺 Parte da Tríade Sagrada

```
🔴 00_ROOT (Lei) ──→ Define métricas ──→ 🟢 02_Testing (Verdade)
         ↑                                        │
         └──────── Reporta conformidade ──────────┘
```

**Ver:** [TRIAD_CONNECTIONS.md](../TRIAD_CONNECTIONS.md)

---

## Estrutura da Pirâmide

```
                        ╱╲
                       ╱E2E╲           28 shadows (1%)
                      ╱──────╲         Poucos, lentos, alto custo
                     ╱ Integr.╲        484 shadows (15%)
                    ╱──────────╲       Médio volume
                   ╱    UNIT    ╲      2,725 shadows (84%)
                  ╱──────────────╲     Muitos, rápidos, baixo custo
```

**Target ideal:** 70% Unit, 20% Integration, 10% E2E
**Atual:** 84% Unit, 15% Integration, 1% E2E ✅

---

## 📊 Métricas Release 06

| Métrica | Release 02 | Release 06 | Δ |
|---------|------------|------------|---|
| **Arquivos de Teste** | 556 | **2,162** | +1,606 |
| **Source Python** | 869 | **927** | +58 |
| **Source Go** | 39 | **92** | +53 |
| **Test Shadows** | ~500 | **3,314** | +2,814 |
| **Ratio Teste/Fonte** | 0.64:1 | **2.12:1** | +1.48 |

---

## Camadas de Teste

| Camada | Diretório | Shadows | Tempo Típico |
|--------|-----------|---------|--------------|
| **Unit** | `tests/unit/` | 2,725 | < 1s/teste |
| **Integration** | `tests/integration/` | 484 | 1-5s/teste |
| **E2E** | `tests/e2e/` | 28 | 10-60s/teste |
| **Performance** | `tests/performance/` | 25 | Variável |
| **Security** | `tests/security/` | 29 | Variável |
| **Stress** | `tests/stress/` | 23 | Variável |

---

## 🎯 Coverage por Prioridade

| Priority | Descrição | Target | Python | Go |
|----------|-----------|--------|--------|----|
| **P00** | Core Pure | ≥90% | ✅ 100% | ✅ 92% |
| **P01** | Core + External | ≥80% | ⚠️ 77% | ✅ 81% |
| **P02** | Infrastructure | ≥70% | ⏳ | ⚠️ 55% |
| **P03** | Scanners | ≥60% | ⏳ | ⚠️ 57% |
| **P04** | Orchestrators | ≥50% | ⏳ | ⚠️ 55% |

---

## Execução

```bash
# Unit tests (Python)
pytest tests/unit/ -v --cov=src

# Integration (Python)
pytest tests/integration/ -v

# Go tests
cd src/guardian_cli_go && go test ./...

# All tests
make test
```

---

## 📋 Mapeamento ATDD

| Tipo | Documento ATDD |
|------|----------------|
| API | [ATDD_API.md](../00_unit/ATDD_API.md) |
| CLI Python | [ATDD_CLI.md](../00_unit/ATDD_CLI.md) |
| CLI Go | [ATDD_GUARDIAN_CLI_GO.md](../00_unit/ATDD_GUARDIAN_CLI_GO.md) |
| Guardian Agent | [ATDD_GUARDIAN_AGENT.md](../00_unit/ATDD_GUARDIAN_AGENT.md) |
| MCP | [ATDD_MCP.md](../00_unit/ATDD_MCP.md) |

---

## 🔗 Conexões com a Tríade

| Pilar | Documento | Relação |
|-------|-----------|---------|
| ROOT | [13_PROJECT_METRICS](../../00_ROOT/13_PROJECT_METRICS.md) | Recebe métricas |
| ROOT | [01_TRUTH_DIRECTIVE](../../00_ROOT/01_TRUTH_DIRECTIVE.md) | Define regras |
| FFM | [Release_06](../../01_FFM/Release_06_Justo_e_Perfeito.md) | Valida features |

---

## Referências

- `.cursorrules` Rule 7: ATDD Documentation
- `.cursorrules` Rule 15: Comprehensive Testing
- [COVERAGE_REPORT.md](../00_unit/COVERAGE_REPORT.md)
- [TRUTH_SET_PYRAMID.md](./TRUTH_SET_PYRAMID.md)

---

*Atualizado: 2026-01-02 | Tríade: ROOT↔FFM↔Testing*
