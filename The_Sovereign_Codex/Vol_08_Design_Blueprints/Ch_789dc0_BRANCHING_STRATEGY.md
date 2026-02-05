---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_789dc0_BRANCHING_STRATEGY"
original_path: "Project_Documentations/05_Design/BRANCHING_STRATEGY.md"
migration_date: "2026-01-31"
---

# Branching Strategy

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/BRANCHING_STRATEGY.md`*

---

# Guardian Agent - Branching Strategy

> Trunk-Based Development para o projeto Guardian Agent Enterprise

---

## 📋 Sumário Executivo

### Estratégia Escolhida: **Trunk-Based Development**

| Critério | GitFlow | Trunk-Based | Decisão |
|----------|---------|-------------|---------|
| Tamanho do time | 10+ | 1-10 | ✅ TBD |
| Frequência de release | Mensal | Diária | ✅ TBD |
| CI/CD maturo | Opcional | Obrigatório | ✅ TBD |
| Complexidade | Alta | Baixa | ✅ TBD |
| Hotfixes | Branch separado | Direto no trunk | ✅ TBD |

---

## 🌳 Modelo de Branches

```
main (trunk)
│
├─── Sempre deployável
├─── CI/CD roda em cada push
├─── Protegido: requer PR + review
│
├── feat/mcp-isis-tool         → Feature branch (1-3 dias max)
├── fix/decree-validation      → Bug fix branch (< 1 dia)
├── docs/temporal-analysis     → Documentation branch
│
└── Tags de Release
    ├── v1.0.0
    ├── v1.1.0
    └── v1.2.0
```

---

## 📏 Regras de Branch

### 1. Tempo de Vida Máximo

| Tipo | Tempo Máximo | Exemplo |
|------|--------------|---------|
| `feat/` | 3 dias | `feat/mcp-isis-tool` |
| `fix/` | 1 dia | `fix/decree-validation` |
| `docs/` | 2 dias | `docs/temporal-analysis` |
| `refactor/` | 2 dias | `refactor/scanner-base` |
| `chore/` | 1 dia | `chore/update-deps` |

### 2. Tamanho de PR

| Classificação | Linhas | Ação |
|---------------|--------|------|
| ✅ Ideal | < 200 | Merge rápido |
| ⚠️ Aceitável | 200-400 | Review cuidadoso |
| ❌ Grande demais | > 400 | Dividir em PRs menores |

### 3. Padrão de Commit

```
<tipo>(<escopo>): <descrição>

Tipos:
- feat:     Nova funcionalidade
- fix:      Correção de bug
- docs:     Documentação
- refactor: Refatoração
- test:     Testes
- chore:    Manutenção
- ci:       CI/CD
- perf:     Performance

Exemplos:
feat(mcp): Add ISIS threat intelligence tool
fix(decree): Validate trigger conditions before apply
docs(temporal): Add internal systems impact analysis
```

---

## 🔄 Workflow Diário

### Desenvolvimento Normal

```bash
# 1. Criar branch a partir de main
git checkout main
git pull origin main
git checkout -b feat/nova-feature

# 2. Desenvolver (commits pequenos)
git add .
git commit -m "feat(modulo): descrição"

# 3. Rebase antes de PR (mantém histórico limpo)
git fetch origin
git rebase origin/main

# 4. Push e criar PR
git push origin feat/nova-feature
gh pr create --title "feat(modulo): descrição"

# 5. Após aprovação, squash merge
gh pr merge --squash
```

### Hotfix Urgente

```bash
# 1. Branch direto de main
git checkout main
git pull origin main
git checkout -b fix/bug-critico

# 2. Fix e teste local
git commit -m "fix(modulo): corrige bug crítico"

# 3. PR com tag urgent
gh pr create --title "fix(modulo): URGENT - corrige bug"

# 4. Review expedito e merge
gh pr merge --squash
```

---

## 🏷️ Estratégia de Tags e Releases

### Versionamento Semântico

```
v<MAJOR>.<MINOR>.<PATCH>

MAJOR: Breaking changes
MINOR: Novas features compatíveis
PATCH: Bug fixes

Exemplos:
v1.0.0 → Release inicial
v1.1.0 → Nova feature MCP ISIS
v1.1.1 → Fix no decree validation
v2.0.0 → Breaking change na API
```

### Criação de Release

```bash
# 1. Bump version
npm version minor  # ou major/patch

# 2. Criar tag
git tag -a v1.1.0 -m "Release v1.1.0: MCP ISIS Integration"

# 3. Push tag
git push origin v1.1.0

# 4. GitHub Release (via CI ou manual)
gh release create v1.1.0 --title "v1.1.0" --notes-file CHANGELOG.md
```

---

## 🛡️ Proteção de Branch

### Regras para `main`

```yaml
# Configuração GitHub
branch_protection:
  main:
    required_status_checks:
      strict: true
      contexts:
        - "Unit Tests"
        - "Integration Tests"
        - "Security Scan (L1+L2)"
        - "Lint"
    required_pull_request_reviews:
      required_approving_review_count: 1
      dismiss_stale_reviews: true
    enforce_admins: false
    require_linear_history: true  # Squash merge
    allow_force_pushes: false
    allow_deletions: false
```

---

## 🚀 CI/CD Pipeline

### Em Cada Push para Branch

```yaml
on:
  push:
    branches-ignore: [main]

jobs:
  quick-check:
    steps:
      - Lint (ruff, eslint)
      - Unit tests (fast)
      - Security L1+L2 (SAST, secrets)
```

### Em PR para Main

```yaml
on:
  pull_request:
    branches: [main]

jobs:
  full-check:
    steps:
      - Lint
      - Unit tests (complete)
      - Integration tests
      - Security L1-L3
      - Coverage report
      - Build validation
```

### Em Merge para Main

```yaml
on:
  push:
    branches: [main]

jobs:
  deploy:
    steps:
      - Full test suite
      - Build containers
      - Deploy to staging
      - Smoke tests
      - (Manual gate for prod)
```

---

## 🎌 Feature Flags

### Para Features Incompletas

```python
# src/guardian_agent/config/feature_flags.py

FEATURE_FLAGS = {
    "MCP_ISIS_ENABLED": os.getenv("FF_MCP_ISIS", "false") == "true",
    "NEW_DECREE_ENGINE": os.getenv("FF_NEW_DECREE", "false") == "true",
    "GAMIFICATION_V2": os.getenv("FF_GAMIFICATION_V2", "false") == "true",
}

# Uso no código
if FEATURE_FLAGS["MCP_ISIS_ENABLED"]:
    from .mcp.tools.isis import IsisTool
    register_tool(IsisTool)
```

### Ciclo de Vida

```
1. Desenvolver com flag OFF     → Código no main, inativo
2. Testar internamente          → Flag ON em staging
3. Rollout gradual              → Flag ON para alguns usuários
4. Rollout completo             → Flag ON para todos
5. Remover flag                 → Limpar código condicional
```

---

## 📊 Métricas de Saúde

| Métrica | Target | Ação se Fora |
|---------|--------|--------------|
| Lead time (commit → prod) | < 1 dia | Simplificar review |
| PR age | < 3 dias | Forçar merge/close |
| PR size | < 200 lines | Dividir PRs |
| Build success rate | > 95% | Fix flaky tests |
| Rollback rate | < 5% | Melhorar testes |

---

## 📋 Checklist de PR

```markdown
## PR Checklist

- [ ] Código segue padrão de commits
- [ ] Testes adicionados/atualizados
- [ ] Documentação atualizada (se aplicável)
- [ ] PR < 400 linhas
- [ ] Sem secrets/credenciais
- [ ] CI passou
- [ ] Self-review realizado
```

---

## 🔄 Comparação Final

### Por Que NÃO GitFlow

| Problema GitFlow | Como TBD Resolve |
|------------------|------------------|
| Branches longos causam conflitos | Branches curtos (< 3 dias) |
| `develop` vs `main` confuso | Só `main` existe |
| Hotfix precisa de 2 merges | Hotfix direto no `main` |
| Release branches complexos | Tags simples |
| CI/CD duplicado | Pipeline único |

### Quando Considerar GitFlow

- Time > 20 pessoas com releases trimestrais
- Múltiplas versões em produção simultaneamente
- Compliance exige branches de release

**Guardian Agent:** Time pequeno, releases frequentes → **TBD é ideal**

---

*Documento: Branching Strategy - Trunk-Based Development v1.0*
*Data: 2026-01-03*
