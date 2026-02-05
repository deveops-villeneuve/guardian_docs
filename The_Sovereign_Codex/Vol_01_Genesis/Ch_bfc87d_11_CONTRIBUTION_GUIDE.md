---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_bfc87d_11_CONTRIBUTION_GUIDE"
original_path: "Project_Documentations/00_ROOT/11_CONTRIBUTION_GUIDE.md"
migration_date: "2026-01-31"
---

# 11 Contribution Guide

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/11_CONTRIBUTION_GUIDE.md`*

---

# 🤝 Contribution Guide

> **Como contribuir para o Guardian Agent Enterprise.**

---

## 📋 Antes de Começar

1. **Leia** o `README_AI.md` para entender o projeto
2. **Leia** o `.cursorrules` para conhecer as 15 regras
3. **Rode** os testes: `pytest tests/unit/ -q`

---

## 🌿 Branch Naming

```
<type>/<issue-number>-<short-description>

Exemplos:
  feature/123-add-bedrock-scanner
  fix/456-iam-timeout-error
  docs/789-update-api-guide
  refactor/012-scanner-base-class
```

### Types

| Type | Uso |
|------|-----|
| `feature/` | Nova funcionalidade |
| `fix/` | Correção de bug |
| `docs/` | Apenas documentação |
| `refactor/` | Refatoração sem mudar comportamento |
| `test/` | Adicionar/corrigir testes |
| `chore/` | Tarefas de manutenção |

---

## 📝 Commit Messages

Seguimos Conventional Commits:

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

### Exemplos

```bash
feat(scanner): add Bedrock model scanner
fix(api): resolve timeout in auth middleware
docs(root): add QUICK_START guide
test(iam): add edge cases for role scanner
```

---

## 🔄 Pull Request Process

### 1. Crie a Branch

```bash
git checkout -b feature/123-my-feature
```

### 2. Faça as Mudanças

- Siga as coding standards
- Adicione testes (Rule 15: No Shortcuts)
- Atualize documentação relevante

### 3. Rode os Checks

```bash
# Lint
ruff check src/

# Tests
pytest tests/unit/ -q

# Type check (opcional)
mypy src/guardian_agent/
```

### 4. Commit & Push

```bash
git add .
git commit -m "feat(scanner): add Bedrock scanner"
git push origin feature/123-my-feature
```

### 5. Abra o PR

- Use o template de PR
- Linke a issue relacionada
- Aguarde review

---

## 🧪 Testing Requirements

### Obrigatório (Rule 15)

- Todo código novo deve ter testes
- Mocks devem ser tipados (não usar `MagicMock()` genérico)
- Exceptions devem ser classes reais, não strings

### Exemplo de Mock Correto

```python
# ✅ Correto
class MockNoSuchEntityException(Exception):
    pass

client = MagicMock()
client.exceptions.NoSuchEntityException = MockNoSuchEntityException
client.list_users.return_value = {"Users": [{"UserName": "test"}]}

# ❌ Errado
client = MagicMock()  # Sem tipagem
```

---

## 📁 Onde Colocar Código

| Tipo | Localização |
|------|-------------|
| Scanner novo | `src/guardian_agent/scanner/<category>/<service>/` |
| API endpoint | `src/api/routes/` |
| Serviço de negócio | `src/api/services/` |
| Ferramenta MCP | `src/mcp/tools/` |
| CLI command | `src/guardian_cli_go/cmd/guardian-cli/commands/` |
| Teste unitário | `tests/unit/src/...` (espelhar estrutura) |

---

## 📚 Atualizando Documentação

### Regra: Code Change = Doc Change

Se você mudou código em:

- `src/guardian_agent/scanner/` → Atualize `02_Testing/`
- `src/api/` → Atualize `07_Components/`
- Arquitetura → Atualize `03_Architecture/`

### Rodar Ciclo de Docs

```bash
python utils/00_docs/run_cycle.py --analyze
```

---

## 🏷️ Labels de PR

| Label | Significado |
|-------|-------------|
| `ready-for-review` | Pronto para revisão |
| `work-in-progress` | Ainda em desenvolvimento |
| `breaking-change` | Mudança incompatível |
| `documentation` | Apenas docs |
| `needs-tests` | Faltam testes |

---

## 📞 Contato

- **Issues**: Use templates de issue
- **Discussions**: Para perguntas abertas
- **Code Review**: Via PR comments

---

*Atualizado em 2026-01-02*
