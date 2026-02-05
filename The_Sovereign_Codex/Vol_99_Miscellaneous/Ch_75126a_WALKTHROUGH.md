---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_75126a_WALKTHROUGH"
original_path: "src/cli/docs/WALKTHROUGH.md"
migration_date: "2026-01-31"
---

# Walkthrough

> *From 📁 Miscellaneous | Source: `src/cli/docs/WALKTHROUGH.md`*

---

# Guardian CLI Implementation Walkthrough

## Summary

Implementação completa do Guardian CLI com documentação e diagramas.

## Arquivos Criados

### CLI Core (`src/cli/`)

| Arquivo | Descrição |
|---------|-----------|
| `main.py` | Entry point Typer |
| `commands/scan.py` | Comando scan |
| `commands/list_cmd.py` | Comando list |
| `commands/report.py` | Comando report |
| `commands/compliance.py` | Comando compliance |
| `commands/config.py` | Comando config |
| `utils/categories.py` | 29 categorias mapeadas |
| `utils/output.py` | Formatação Rich |

### Documentação (`src/cli/docs/`)

| Arquivo | Descrição |
|---------|-----------|
| `README.md` | Documentação principal |
| `CATEGORIES.md` | 8 diagramas Mermaid por grupo |
| `SCANNERS_TABLE.md` | Tabela de 627 scanners |
| `COMMANDS.md` | Referência de comandos |

## Verificação

```bash
# Help
guardian --help

# Categorias
guardian categories

# Scan
guardian scan run --account 123456789012 --category compute
```

## Correções

- Typer atualizado para >=0.20.0 (compatibilidade Click 8.3)
