---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_c36e6e_QUICKREF"
original_path: "Project_Documentations/18_Guardian_CLI/docs/QUICKREF.md"
migration_date: "2026-01-31"
---

# Quickref

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/docs/QUICKREF.md`*

---

# Referência Rápida - Guardian CLI (Go)

## Comandos

```bash
# Scan
guardian-cli scan --account ID --category compute
guardian-cli scan --account ID --category security,database
guardian-cli scan --account ID --all

# Profiling (pprof)
guardian-cli --profile=cpu scan --account ID --all    # CPU profile
guardian-cli --profile=mem scan --account ID --all    # Memory profile
guardian-cli --pprof-port=6060 scan --account ID --all  # HTTP server

# List
guardian-cli list categories
guardian-cli list scanners --category security
guardian-cli list findings --severity critical

# Compliance
guardian-cli compliance check --account ID --framework cis
guardian-cli compliance score --account ID
guardian-cli compliance frameworks

# Report
guardian-cli report compliance --account ID --framework soc2
guardian-cli report findings --account ID
guardian-cli report summary --account ID

# Utils
guardian-cli validate ec2,s3,fake
guardian-cli describe ec2
guardian-cli categories
guardian-cli version
```

## Categorias (29)

| # | Categoria | Count |
|:-:|-----------|:-----:|
| 1 | analytics | 30 |
| 2 | app_integration | 23 |
| 3 | blockchain | 3 |
| 4 | business_applications | 21 |
| 5 | business_productivity | 8 |
| 6 | compute | 49 |
| 7 | containers | 15 |
| 8 | database | 30 |
| 9 | developer_tools | 39 |
| 10 | end_user_computing | 10 |
| 11 | financial | 5 |
| 12 | game_tech | 4 |
| 13 | gen_ai | 7 |
| 14 | iot | 18 |
| 15 | location | 6 |
| 16 | machine_learning | 64 |
| 17 | management | 121 |
| 18 | marketplace | 8 |
| 19 | media | 18 |
| 20 | migration | 15 |
| 21 | mobile | 7 |
| 22 | network | 22 |
| 23 | resilience | 6 |
| 24 | satellite | 2 |
| 25 | security | 43 |
| 26 | security_identity_compliance | 28 |
| 27 | storage | 27 |
| 28 | supply_chain | 2 |
| 29 | uncategorized | 5 |

## Frameworks de Compliance

| Code | Name |
|------|------|
| cis | CIS AWS Foundations |
| soc2 | SOC 2 Type II |
| pci-dss | PCI DSS |
| hipaa | HIPAA |
| iso27001 | ISO 27001 |
| nist | NIST CSF |
| gdpr | GDPR |

## Severidades

| Level | Description |
|-------|-------------|
| CRITICAL | Ação imediata |
| HIGH | Risco elevado |
| MEDIUM | Atenção necessária |
| LOW | Melhoria recomendada |
