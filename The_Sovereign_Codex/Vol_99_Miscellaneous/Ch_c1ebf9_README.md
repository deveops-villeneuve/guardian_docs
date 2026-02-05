---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_c1ebf9_README"
original_path: "src/cli/docs/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `src/cli/docs/README.md`*

---

# Guardian CLI Documentation

Documentação completa do Guardian Agent Enterprise CLI.

## Quick Start

```bash
# Instalar autocomplete
guardian --install-completion

# Listar categorias
guardian categories

# Executar scan
guardian scan run --account 123456789012 --category compute
```

## Comandos Disponíveis

| Comando | Descrição |
|---------|-----------|
| `guardian scan` | Executar scans de segurança |
| `guardian list` | Listar categorias, scanners, findings |
| `guardian report` | Gerar relatórios |
| `guardian compliance` | Verificar compliance |
| `guardian config` | Gerenciar configuração |

## Categorias de Scanners

O Guardian CLI suporta **29 categorias** organizadas em grupos:

### Por Grupo

| Grupo | Categorias | Total Scanners |
|-------|------------|----------------|
| **Compute & Containers** | compute, containers, end_user_computing | 74 |
| **Storage & Database** | storage, database | 57 |
| **Security** | security, security_identity_compliance | 71 |
| **Networking** | network, app_integration | 45 |
| **AI/ML** | machine_learning, gen_ai | 71 |
| **Management** | management, developer_tools, migration | 175 |
| **Analytics & Media** | analytics, media | 48 |
| **Business** | business_applications, business_productivity, marketplace | 37 |
| **Specialized** | iot, blockchain, game_tech, location, financial, satellite, resilience, supply_chain | 61 |

## Documentação Detalhada

- [Categorias e Diagramas](./CATEGORIES.md) - Diagramas de sequência por grupo
- [Referência de Comandos](./COMMANDS.md) - Referência completa de comandos
- [Tabela de Scanners](./SCANNERS_TABLE.md) - Tabela simplificada de todos os scanners

## Exemplos de Uso

### Scan por Categoria

```bash
# Categoria única
guardian scan run --account 123456789012 --category compute

# Múltiplas categorias
guardian scan run --account 123456789012 --category security,database,network

# Todas as categorias
guardian scan run --account 123456789012 --all
```

### Relatórios

```bash
# Compliance CIS
guardian report compliance --account 123456789012 --framework cis

# Findings críticos
guardian report findings --account 123456789012 --severity critical
```

### Verificação de Compliance

```bash
# Check completo
guardian compliance check --account 123456789012 --framework soc2

# Score de todos os frameworks
guardian compliance score --account 123456789012
```
