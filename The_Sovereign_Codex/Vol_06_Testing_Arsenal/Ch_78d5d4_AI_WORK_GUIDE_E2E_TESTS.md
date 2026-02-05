---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_78d5d4_AI_WORK_GUIDE_E2E_TESTS"
original_path: "Project_Documentations/03_Testing/02_e2e/AI_WORK_GUIDE_E2E_TESTS.md"
migration_date: "2026-01-31"
---

# Ai Work Guide E2E Tests

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/02_e2e/AI_WORK_GUIDE_E2E_TESTS.md`*

---

# 🌐 AI Work Guide: E2E Tests

> **Tipo**: 02_e2e | **Dependência**: [AI_WORK_GUIDE.md](../AI_WORK_GUIDE.md) | **Código**: `tests/e2e/`

---

## 🎯 Propósito

Este guia define a **metodologia de trabalho** para documentação e manutenção de **testes End-to-End (E2E)** no Guardian Agent Enterprise.

---

## 📐 Princípios Fundamentais

### 1. User Journey Completa

Testes E2E simulam o **fluxo completo do usuário**:

```
Login → Scan → Findings → Remediation → Report
```

### 2. Ambiente Real-Like

- **Todos os serviços** rodando (API, DB, Cache, MCP)
- **Dados reais** ou próximos do real
- **Sem mocks** internos (apenas externos como AWS)

### 3. Estrutura de Código

```
tests/e2e/
├── flows/                     # Fluxos de usuário
│   ├── demo_tier/            # Demo tier journey
│   ├── pro_tier/             # Pro tier journey
│   └── enterprise_tier/      # Enterprise journey
├── conftest.py               # Fixtures globais
└── test_*.py                 # Testes E2E
```

---

## 🔄 Workflow de Documentação

### Passo 1: Mapear User Journeys

| Tier | Jornada | Passos |
|------|---------|--------|
| Demo | Quick Scan | Login → Scan S3 → View Findings |
| Pro | Full Scan | Login → Multi-Scan → Report → Export |
| Enterprise | Remediation | Login → Scan → AI Remediation → Audit |

### Passo 2: Documentar Pré-requisitos

```markdown
## Pré-requisitos
- [ ] Docker/Podman rodando
- [ ] Serviços up (make dev-up)
- [ ] Seeds aplicados (make seed)
- [ ] Variáveis de ambiente configuradas
```

### Passo 3: Criar README.md

Template:

```markdown
# 🌐 E2E Tests

## User Journeys
[Tabela: tier | jornada | passos]

## Ambiente
[Como subir ambiente completo]

## Executar
[Comandos para rodar E2E]

## Artifacts
[Screenshots, logs, reports]
```

---

## 🔧 Comandos

```bash
# Subir ambiente
make e2e-up

# Executar todos
pytest tests/e2e/ -v --browser=chrome

# Por tier
pytest tests/e2e/flows/demo_tier/ -v

# Com screenshots
pytest tests/e2e/ -v --screenshot=on
```

---

## ✅ Checklist de Validação

- [ ] User journeys mapeadas
- [ ] Ambiente documentado
- [ ] Pré-requisitos claros
- [ ] Artifacts gerados

---

## 🎭 Estratégias de Mock Utilizadas

| Mock | Uso | Documentação |
|------|-----|--------------|
| **🌈 Prism** | API Mock | [Mocks/prism/](../Mocks/prism/) |
| **🐳 LocalStack** | Full AWS | [Mocks/localstack/](../Mocks/localstack/) |
| **🔮 Matrix** | Chaos scenarios | [Mocks/matrix/](../Mocks/matrix/) |

---

> Última atualização: December 28, 2025
