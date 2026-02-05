---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_741fc8_COMMANDS"
original_path: "src/cli/docs/COMMANDS.md"
migration_date: "2026-01-31"
---

# Commands

> *From 📁 Miscellaneous | Source: `src/cli/docs/COMMANDS.md`*

---

# Referência de Comandos - Guardian CLI

Referência completa de todos os comandos disponíveis.

## Comandos Principais

| Comando | Descrição |
|---------|-----------|
| `guardian` | Comando principal |
| `guardian scan` | Executar scans |
| `guardian list` | Listar recursos |
| `guardian report` | Gerar relatórios |
| `guardian compliance` | Verificar compliance |
| `guardian config` | Configuração |

---

## guardian scan

### scan run

Executa um scan de segurança.

```bash
guardian scan run [OPTIONS]
```

| Opção | Tipo | Descrição |
|-------|------|-----------|
| `--account, -a` | STRING | **Obrigatório.** AWS Account ID |
| `--category, -c` | STRING | Categoria(s) para scan |
| `--service, -s` | STRING | Serviço(s) específico(s) |
| `--all` | FLAG | Scan todas as categorias |
| `--region, -r` | STRING | Região AWS (default: us-east-1) |
| `--output, -o` | STRING | Formato: table, json, csv |
| `--async` | FLAG | Executar assíncrono |

**Exemplos:**

```bash
# Categoria única
guardian scan run --account 123456789012 --category compute

# Múltiplas categorias
guardian scan run --account 123456789012 --category security,database

# Serviço específico
guardian scan run --account 123456789012 --service ec2,s3

# Todas categorias
guardian scan run --account 123456789012 --all
```

### scan status

Verifica status de scans.

```bash
guardian scan status [OPTIONS]
```

| Opção | Descrição |
|-------|-----------|
| `--job-id, -j` | ID do job específico |
| `--account, -a` | Filtrar por account |

---

## guardian list

### list categories

Lista todas as 29 categorias.

```bash
guardian list categories
```

### list scanners

Lista scanners disponíveis.

```bash
guardian list scanners [OPTIONS]
```

| Opção | Descrição |
|-------|-----------|
| `--category, -c` | Filtrar por categoria |
| `--search, -s` | Buscar por nome |

### list findings

Lista findings de segurança.

```bash
guardian list findings [OPTIONS]
```

| Opção | Descrição |
|-------|-----------|
| `--account, -a` | Filtrar por account |
| `--severity, -s` | Filtrar por severidade |
| `--service` | Filtrar por serviço |
| `--limit, -l` | Limite de resultados |

---

## guardian report

### report compliance

Gera relatório de compliance.

```bash
guardian report compliance [OPTIONS]
```

| Opção | Descrição |
|-------|-----------|
| `--account, -a` | **Obrigatório.** AWS Account ID |
| `--framework, -f` | Framework: cis, soc2, pci-dss, hipaa |
| `--format` | Formato: table, json, pdf, excel |
| `--output, -o` | Arquivo de saída |

### report findings

Gera relatório de findings.

```bash
guardian report findings --account <ID> [OPTIONS]
```

### report summary

Gera resumo executivo.

```bash
guardian report summary --account <ID>
```

---

## guardian compliance

### compliance check

Verifica compliance de uma conta.

```bash
guardian compliance check [OPTIONS]
```

| Opção | Descrição |
|-------|-----------|
| `--account, -a` | **Obrigatório.** AWS Account ID |
| `--framework, -f` | Framework: cis, soc2, pci-dss, hipaa, iso27001, nist |

### compliance score

Mostra scores de todos os frameworks.

```bash
guardian compliance score --account <ID>
```

### compliance frameworks

Lista frameworks disponíveis.

```bash
guardian compliance frameworks
```

---

## guardian config

### config show

Mostra configuração atual.

```bash
guardian config show
```

### config set

Define configuração.

```bash
guardian config set <KEY> <VALUE>
```

Keys válidas: `aws-profile`, `aws-region`, `api-url`, `output-format`, `debug`

### config aws-profile

Define AWS profile.

```bash
guardian config aws-profile <PROFILE>
```

### config init

Wizard de configuração inicial.

```bash
guardian config init
```

---

## Opções Globais

```bash
guardian [OPTIONS] COMMAND
```

| Opção | Descrição |
|-------|-----------|
| `--verbose, -v` | Output detalhado |
| `--debug` | Modo debug |
| `--install-completion` | Instalar autocomplete |
| `--help` | Mostrar ajuda |
| `--version` | Mostrar versão |

---

## Autocomplete

```bash
# Instalar (bash/zsh/fish)
guardian --install-completion

# Usar
guardian scan run --category <TAB>
```
