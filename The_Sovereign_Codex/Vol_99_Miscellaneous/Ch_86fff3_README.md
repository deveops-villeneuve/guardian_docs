---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_86fff3_README"
original_path: "examples/cli/01_interactive/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `examples/cli/01_interactive/README.md`*

---

# Interactive Mode Example

Demonstra o uso interativo do Guardian CLI.

## Pré-requisitos

```bash
# Instalar o Guardian CLI
go install github.com/guardian-security/guardian/cmd/guardian@latest
```

## Execução

```bash
# Modo interativo
guardian go

# Ou com ISIS Mirror World (demo)
guardian go --demo
```

## Comandos Disponíveis

| Comando | Descrição |
|---------|-----------|
| `scan` | Iniciar scan de segurança |
| `decrees` | Listar decretos ativos |
| `status` | Status do sistema |
| `help` | Ajuda |

## Exemplo de Sessão

```
$ guardian go
⚡ GUARDIAN AGENT [ONLINE] ⚡
Connecting to Neural Link... OK

operator@maat:~$ status
╔══════════════════════════════════════╗
║  GUARDIAN SYSTEM STATUS               ║
╠══════════════════════════════════════╣
║  Core Engine:    ONLINE              ║
║  MongoDB:        CONNECTED           ║
║  Decree Engine:  ARMED               ║
║  Tier:           PREMIUM (Horus)     ║
╚══════════════════════════════════════╝

operator@maat:~$ scan
Scanning infrastructure...
  ✓ S3: 47 buckets scanned
  ✓ KMS: 12 keys analyzed
  ✓ EC2: 156 instances checked
  ✓ IAM: 34 users audited

Compliance Score: 98%
```
