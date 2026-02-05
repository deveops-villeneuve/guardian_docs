---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_08e2b1_poetry_requirements_sync"
original_path: "Project_Documentations/08_Technical/poetry_requirements_sync.md"
migration_date: "2026-01-31"
---

# Poetry Requirements Sync

> *From 📖 Grimório Técnico | Source: `Project_Documentations/08_Technical/poetry_requirements_sync.md`*

---

# Mantendo requirements.txt Sincronizado com Poetry

## O Quê

O arquivo `requirements.txt` é gerado automaticamente a partir do `pyproject.toml` usando o comando `poetry export`.

**Fonte de Verdade**: `pyproject.toml` + `poetry.lock`
**Arquivo Derivado**: `requirements.txt`

---

## Onde

```
├── pyproject.toml       # Definição de dependências (EDITE AQUI)
├── poetry.lock          # Lock file gerado automaticamente
└── requirements.txt     # Exportado do poetry (NÃO EDITE MANUALMENTE)
```

---

## Quando Atualizar

| Situação | Ação |
|----------|------|
| Adicionou dependência (`poetry add X`) | Regenerar requirements.txt |
| Atualizou dependência (`poetry update X`) | Regenerar requirements.txt |
| Alterou pyproject.toml manualmente | `poetry lock` → Regenerar requirements.txt |
| Antes de criar PR | Verificar se está sincronizado |
| CI/CD falhou por dependência | Regenerar e commit |

---

## Por Quê

| Uso | Arquivo |
|-----|---------|
| **Desenvolvimento local** | `poetry install` (usa poetry.lock) |
| **Docker/CI simples** | `pip install -r requirements.txt` |
| **Ambientes sem Poetry** | `pip install -r requirements.txt` |

O `requirements.txt` existe para **compatibilidade** com ambientes que não usam Poetry (Docker, Jenkins, etc).

---

## Como Regenerar

### Pré-requisito (uma vez)
```bash
pip install poetry-plugin-export
```

### Comando de Regeneração
```bash
poetry export -f requirements.txt --without-hashes --with dev -o requirements.txt
```

### Flags Explicadas
| Flag | Descrição |
|------|-----------|
| `-f requirements.txt` | Formato de saída |
| `--without-hashes` | Remove hashes (opcional, reduz tamanho) |
| `--with dev` | Inclui dependências de desenvolvimento |
| `-o requirements.txt` | Arquivo de saída |

---

## Fluxo Recomendado

```mermaid
graph LR
    A[Editar pyproject.toml] --> B[poetry lock]
    B --> C[poetry install]
    C --> D[poetry export ...]
    D --> E[git add requirements.txt]
    E --> F[git commit]
```

### Exemplo Prático
```bash
# 1. Adicionar nova dependência
poetry add httpx

# 2. Regenerar requirements.txt
poetry export -f requirements.txt --without-hashes --with dev -o requirements.txt

# 3. Commit ambos
git add pyproject.toml poetry.lock requirements.txt
git commit -m "deps: add httpx"
```

---

## Automação (Opcional)

### Pre-commit Hook
Adicione ao `.pre-commit-config.yaml`:
```yaml
- repo: local
  hooks:
    - id: poetry-export
      name: Export requirements.txt
      entry: poetry export -f requirements.txt --without-hashes --with dev -o requirements.txt
      language: system
      files: ^(pyproject\.toml|poetry\.lock)$
      pass_filenames: false
```

### Makefile
```makefile
.PHONY: deps
deps:
	poetry export -f requirements.txt --without-hashes --with dev -o requirements.txt
```

---

## Verificação

Para verificar se está sincronizado:
```bash
# Gerar temporário e comparar
poetry export -f requirements.txt --without-hashes --with dev | diff - requirements.txt
```

Se houver diferença, regenere o arquivo.

---

**Última Atualização**: 2025-12-22
