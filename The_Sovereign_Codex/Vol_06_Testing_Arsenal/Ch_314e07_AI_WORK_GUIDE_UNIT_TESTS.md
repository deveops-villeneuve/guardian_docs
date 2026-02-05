---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_314e07_AI_WORK_GUIDE_UNIT_TESTS"
original_path: "Project_Documentations/03_Testing/00_unit/AI_WORK_GUIDE_UNIT_TESTS.md"
migration_date: "2026-01-31"
---

# Ai Work Guide Unit Tests

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/AI_WORK_GUIDE_UNIT_TESTS.md`*

---

# 🧪 AI Work Guide: Unit Tests

> **Tipo**: 00_unit | **Dependência**: [AI_WORK_GUIDE.md](../AI_WORK_GUIDE.md) | **Código**: `tests/unit/`

---

## 🎯 Propósito

Este guia define a **metodologia de trabalho** para documentação e manutenção de **testes unitários** no Guardian Agent Enterprise.

---

## 📐 Princípios Fundamentais

### 1. Mirror Pattern (Espelhamento)

A estrutura de documentação **espelha** a estrutura do código:

```
tests/unit/                    →  02_Testing/00_unit/
├── src/guardian_agent/        →  ├── guardian_agent/
├── guardian_cli_go/           →  ├── guardian_cli_go/
├── src/api/                   →  ├── api/
└── src/mcp/                   →  └── mcp/
```

**Regra**: Se existe `tests/unit/X/`, deve existir `00_unit/X/README.md`.

### 2. Hierarquia de Documentos

```
00_unit/
├── INDEX.md                    # 📍 Ponto de entrada
├── AI_WORK_GUIDE_UNIT_TESTS.md # 📘 Este arquivo
├── {módulo}/
│   ├── README.md               # 📄 Visão geral do módulo
│   └── {submódulo}/
│       └── README.md           # 📄 Detalhes do submódulo
└── ATDD_*.md                   # 📜 Legados (mantidos)
```

### 3. Single Source of Truth

> *"A documentação reflete o código, não o contrário."*

- Métricas vêm de execução real (`pytest --cov`, `go test -cover`)
- Estrutura de pastas descoberta via `find` e `ls`
- Nomes de arquivos extraídos do código-fonte

---

## 🔄 Workflow de Documentação

### Passo 1: Descoberta

```bash
# Contar total de testes
find tests/unit -name "test_*.py" -o -name "*_test.go" | wc -l

# Listar estrutura de pastas
find tests/unit -type d | head -30

# Listar arquivos de teste por módulo
find tests/unit/src/guardian_agent -name "test_*.py"
```

### Passo 2: Criar/Atualizar INDEX.md

Estrutura obrigatória:
- Quick Stats (total, cobertura)
- Estrutura de Pastas (tree view)
- Links por módulo
- Comandos de execução

### Passo 3: Criar READMEs por Módulo

Template padrão:

```markdown
# [Emoji] {Módulo} - Unit Tests

> Caminho: `tests/unit/src/{módulo}/`

## 📊 Visão Geral
[Descrição]

## 📂 Estrutura de Testes
[Tree view]

## 📋 Arquivos de Teste
[Tabela: arquivo | descrição]

## 🧪 Executar
[Comandos]

## 📈 Métricas
[Total, cobertura, target]
```

### Passo 4: Verificação

```bash
# Listar documentação criada
find Project_Documentations/02_Testing/00_unit -name "*.md" | sort
```

---

## 📊 Métricas de Referência

| Módulo | Testes | Cobertura | Target |
|--------|--------|-----------|--------|
| guardian_agent | 81+ | ~75% | 85% |
| guardian_cli_go | 27+ | ~60% | 70% |
| api | 11+ | ~60% | 70% |
| mcp | 14+ | ~70% | 75% |
| **Total** | **464** | **~65%** | **75%** |

---

## 🔗 Dependências

| Documento | Propósito |
|-----------|-----------|
| [../AI_WORK_GUIDE.md](../AI_WORK_GUIDE.md) | Guia master (16 colunas) |
| [../../00_ROOT/INDEX.md](../../00_ROOT/INDEX.md) | Índice raiz do projeto |
| [INDEX.md](./INDEX.md) | Navegação desta pasta |

---

## ✅ Checklist de Validação

- [ ] INDEX.md existe e está atualizado
- [ ] Cada módulo tem README.md
- [ ] Métricas refletem execução real
- [ ] Estrutura espelha o código
- [ ] Links funcionam (relativos)
- [ ] ATDD legados referenciados

---

> Última atualização: December 28, 2025
