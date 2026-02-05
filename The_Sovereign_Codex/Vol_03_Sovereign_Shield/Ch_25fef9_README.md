---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_25fef9_README"
original_path: "examples/terraform/01_aws_security_baseline/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📘 O Escudo Soberano | Source: `examples/terraform/01_aws_security_baseline/README.md`*

---

# AWS Security Baseline with Guardian Agent

Este exemplo Terraform configura um baseline de segurança AWS compatível com Guardian Agent.

## Pré-requisitos

- Terraform >= 1.5
- AWS CLI configurado
- Credenciais AWS com permissões adequadas

## Uso

```bash
cd 01_aws_security_baseline
terraform init
terraform plan
terraform apply
```

## Recursos Criados

- CloudTrail para auditoria
- Config Rules para compliance
- GuardDuty para detecção de ameaças
- IAM roles para Guardian Agent
