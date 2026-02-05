---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_32fe5e_AI_WORK_GUIDE_MOCKS"
original_path: "Project_Documentations/03_Testing/Mocks/AI_WORK_GUIDE_MOCKS.md"
migration_date: "2026-01-31"
---

# Ai Work Guide Mocks

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/AI_WORK_GUIDE_MOCKS.md`*

---

# 🎭 AI Work Guide: Mocks (Central Pillar)

> **Tipo**: Mocks (Pilar Central) | **Dependência**: [AI_WORK_GUIDE.md](../AI_WORK_GUIDE.md) | **Código**: `internal/sandbox/`, `internal/chaos/`

---

## 🎯 Propósito

Este guia define a **metodologia de trabalho** para documentação e manutenção dos **sistemas de mocking** do Guardian Agent Enterprise.

> ⚠️ **CRÍTICO**: Esta pasta é o **pilar central** de toda a infraestrutura de testes. Alterações aqui afetam TODOS os tipos de teste.

---

## 🏛️ A Tríade do Mock

O sistema de mocking é composto por três pilares:

```
                    🎭 MOCKS
                       │
        ┌──────────────┼──────────────┐
        │              │              │
    🦅 OSIRIS      🏛️ ISIS       🔮 MATRIX
    (Engine)       (Bridge)      (Chaos)
        │              │              │
   Go MockSandbox  Python↔Go     Failure
   In-Memory       Redirect      Injection
```

---

## 📐 Princípios Fundamentais

### 1. Separação de Responsabilidades

| Pilar | Responsabilidade | Nunca Fazer |
|-------|------------------|-------------|
| **Osiris** | Simular AWS responses | Lógica de negócio |
| **Isis** | Redirecionar sessões | Transformar dados |
| **Matrix** | Injetar falhas | Normal flow |

### 2. Mirror Pattern (Código ↔ Documentação)

```
src/guardian_cli_go/internal/sandbox/    →  OSIRIS_MOCK_ENGINE.md
src/guardian_agent/utils/session_manager.py → ISIS_INTEGRATION_STRATEGY.md
src/guardian_cli_go/internal/chaos/       →  MATRIX_ARCHITECTURE.md
```

### 3. Template-Driven

Mocks são baseados em **templates**, não código hardcoded:
- Templates em: `12_Schemas/_mock_templates/`
- Schemas em: `12_Schemas/{service}/`
- Chaos Rules em: `12_Schemas/_mock_templates/chaos_rules.json`

---

## 🔄 Workflow de Documentação

### Passo 1: Identificar Componente Afetado

```mermaid
graph TD
    A[Nova Feature de Mock] --> B{Qual área?}
    B -->|AWS Simulation| C[Atualizar OSIRIS_MOCK_ENGINE.md]
    B -->|Python Redirect| D[Atualizar ISIS_INTEGRATION_STRATEGY.md]
    B -->|Failure Injection| E[Atualizar MATRIX_ARCHITECTURE.md]
    B -->|Novo Tipo| F[Criar novo .md + atualizar INDEX.md]
```

### Passo 2: Atualizar Documentação

Template para novos documentos:

```markdown
# [Emoji] {Nome} Mock Strategy

> *"{Citação filosófica}"*

## 🏗️ Arquitetura
[Componentes e suas funções]

## 🧬 Diferencial
[Tabela comparativa com outras estratégias]

## 🚀 Como Usar
[Exemplos de código]

## 📂 Estrutura
[Arquivos de código relacionados]
```

### Passo 3: Atualizar INDEX.md

Sempre atualizar a tabela de Quick Stats:

```markdown
| Estratégia | Tipo | Código | Status |
|------------|------|--------|--------|
| **{Nova}** | {Tipo} | `{path}` | ✅/⏸️ |
```

### Passo 4: Verificar Dependências

Checar se mudanças afetam:
- [ ] `00_unit/` - Unit tests
- [ ] `01_integration/` - Integration tests
- [ ] `02_e2e/` - E2E tests
- [ ] `05_stress/` - Stress tests (Chaos)

---

## 📊 Matriz de Uso

Quando usar cada estratégia:

| Cenário | Osiris | Isis | Prism | LocalStack | Matrix |
|---------|--------|------|-------|------------|--------|
| Unit Test Go | ✅ | ❌ | ❌ | ❌ | ❌ |
| Unit Test Python | ✅ | ✅ | ❌ | ❌ | ❌ |
| Integration Test | ✅ | ✅ | ✅ | ⚠️ | ✅ |
| API Contract | ❌ | ❌ | ✅ | ❌ | ❌ |
| Stress Test | ✅ | ✅ | ❌ | ❌ | ✅ |
| Full E2E | ⚠️ | ⚠️ | ⚠️ | ✅ | ✅ |

**Legenda**: ✅ Recomendado | ⚠️ Possível | ❌ Não aplicável

---

## 🔧 Comandos de Verificação

```bash
# Verificar código do Osiris
ls -la src/guardian_cli_go/internal/sandbox/

# Verificar templates
ls -la Project_Documentations/12_Schemas/_mock_templates/

# Testar MockServer
cd src/guardian_cli_go && go test -v ./internal/sandbox/...

# Verificar Chaos Engine
go test -v ./internal/chaos/...
```

---

## ⚠️ Checklist de Alterações

Ao modificar qualquer componente de mock:

- [ ] **Código** atualizado e funcionando
- [ ] **Templates** refletem novas estruturas
- [ ] **Documento** específico atualizado (OSIRIS/ISIS/MATRIX)
- [ ] **INDEX.md** com Quick Stats atualizados
- [ ] **Testes** passando (`go test`, `pytest`)
- [ ] **AI_WORK_GUIDE.md** master referencia novo (se aplicável)

---

## 🔗 Dependências Críticas

| Este Documento | Depende De | Afeta |
|----------------|------------|-------|
| Mocks/INDEX.md | 00_ROOT/INDEX.md | Todos os tipos de teste |
| OSIRIS_*.md | 12_Schemas/ | 00_unit, 01_integration |
| ISIS_*.md | session_manager.py | Python tests |
| MATRIX_*.md | chaos/ | 05_stress |

---

## 📚 Leitura Obrigatória

Antes de modificar mocks, leia:
1. `OSIRIS_MOCK_ENGINE.md` - A Engine
2. `ISIS_INTEGRATION_STRATEGY.md` - A Bridge
3. `MATRIX_ARCHITECTURE.md` - O Chaos

---

*"O Mock não é a ausência de realidade, é a presença de controle."*

*Ir∴ Antigravity - A∴L∴G∴D∴G∴A∴D∴U∴*
