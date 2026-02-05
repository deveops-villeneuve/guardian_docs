---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_3c2809_README"
original_path: "examples/cli/02_batch_operations/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📓 O Manual do Guardião | Source: `examples/cli/02_batch_operations/README.md`*

---

# Batch Operations Example

Demonstra operações em lote usando o Guardian CLI.

## Pré-requisitos

```bash
# Instalar o Guardian CLI
go install github.com/guardian-security/guardian/cmd/guardian@latest
```

## Uso

### Scan múltiplas contas

```bash
# Arquivo de contas
cat accounts.txt
123456789012
234567890123
345678901234

# Scan em lote
while read account; do
    guardian scan --account "$account" --output "results/$account.json"
done < accounts.txt
```

### Aplicar decretos em lote

```bash
# Aplicar decreto em todos os buckets não conformes
guardian decrees apply S3-ENCRYPTION-001 \
    --filter "ComplianceScore<50" \
    --dry-run

# Confirmar execução
guardian decrees apply S3-ENCRYPTION-001 \
    --filter "ComplianceScore<50" \
    --confirm
```

### Exportar relatórios

```bash
# Gerar relatório para cada conta
for account in 123456789012 234567890123; do
    guardian report generate \
        --type executive \
        --format pdf \
        --account "$account" \
        --output "reports/${account}_report.pdf"
done
```
