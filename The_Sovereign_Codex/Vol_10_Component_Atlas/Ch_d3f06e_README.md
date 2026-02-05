---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_d3f06e_README"
original_path: "Project_Documentations/07_Components/Remediation/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/Remediation/README.md`*

---

# 🔧 Scripts de Remediação - Guardian Agent Enterprise

Scripts para remediar os **5 alertas críticos** encontrados no scan completo.

## 📋 Ordem de Execução

Execute os scripts **nesta ordem** para resolver os problemas críticos:

### 1️⃣ `1_fix_kms_public_keys.sh`
**Prioridade:** 🔴 CRÍTICA
**Tempo:** ~2 minutos
**Risco:** BREACH GARANTIDO - 5 chaves KMS públicas

```bash
chmod +x 1_fix_kms_public_keys.sh
./1_fix_kms_public_keys.sh
```

**O que faz:**
- ✅ Backup das políticas atuais
- ✅ Restringe acesso apenas à conta atual
- ✅ Remove acesso público (`Principal: '*'`)

---

### 2️⃣ `2_enable_cloudtrail.sh`
**Prioridade:** 🔴 CRÍTICA
**Tempo:** ~3 minutos
**Risco:** SEM AUDITORIA AWS (CIS 3.1 violado)

```bash
chmod +x 2_enable_cloudtrail.sh
./2_enable_cloudtrail.sh
```

**O que faz:**
- ✅ Cria S3 Bucket para logs
- ✅ Configura CloudWatch Logs
- ✅ Cria IAM Role necessária
- ✅ Habilita CloudTrail Multi-Region
- ✅ Habilita validação de integridade de logs

---

### 3️⃣ `3_enable_aws_config.sh`
**Prioridade:** 🔴 CRÍTICA
**Tempo:** ~2 minutos
**Risco:** Security Hub findings ativos

```bash
chmod +x 3_enable_aws_config.sh
./3_enable_aws_config.sh
```

**O que faz:**
- ✅ Habilita AWS Config
- ✅ Cria S3 Bucket para configurações
- ✅ Configura gravação contínua
- ✅ Monitora todas as regiões

---

### 4️⃣ `4_create_iam_password_policy.sh`
**Prioridade:** 🔴 CRÍTICA
**Tempo:** ~30 segundos
**Risco:** Senhas fracas podem ser usadas

```bash
chmod +x 4_create_iam_password_policy.sh
./4_create_iam_password_policy.sh
```

**O que faz:**
- ✅ Cria password policy CIS-compliant
- ✅ Mínimo 14 caracteres
- ✅ Requer símbolos, números, maiúsculas, minúsculas
- ✅ Expiração de 90 dias
- ✅ Prevenção de reuso (24 senhas)

---

### 5️⃣ `5_fix_dynamodb_tables.sh`
**Prioridade:** 🔴 CRÍTICA
**Tempo:** ~2 minutos
**Risco:** Perda de dados / Exposição

```bash
chmod +x 5_fix_dynamodb_tables.sh
./5_fix_dynamodb_tables.sh
```

**O que faz:**
- ✅ Habilita Point-in-Time Recovery em todas as tabelas
- ⚠️ Nota sobre encryption (requer recriação da tabela)

---

## 🚀 Execução Rápida (Todos de Uma Vez)

```bash
cd remediation_scripts/

# Dar permissão de execução
chmod +x *.sh

# Executar todos
./1_fix_kms_public_keys.sh && \
./2_enable_cloudtrail.sh && \
./3_enable_aws_config.sh && \
./4_create_iam_password_policy.sh && \
./5_fix_dynamodb_tables.sh

echo "✅ TODAS AS REMEDIAÇÕES CRÍTICAS CONCLUÍDAS!"
```

---

## ⚠️ Pré-requisitos

1. **AWS CLI** instalado e configurado
2. **Credenciais AWS** com permissões:
   - KMS: `kms:GetKeyPolicy`, `kms:PutKeyPolicy`
   - S3: `s3:CreateBucket`, `s3:PutBucketPolicy`
   - CloudTrail: `cloudtrail:CreateTrail`, `cloudtrail:StartLogging`
   - IAM: `iam:CreateRole`, `iam:UpdateAccountPasswordPolicy`
   - Config: `config:PutConfigurationRecorder`
   - DynamoDB: `dynamodb:UpdateContinuousBackups`
3. **jq** instalado (para parsing JSON)

---

## 🔍 Verificação Pós-Remediação

Execute o Guardian Agent novamente para verificar:

```bash
cd /home/villeneuve/Documentos/GitHub/guardian_agent_enterprise
poetry run python -m guardian_agent.main
```

**Compliance Score esperado após remediações:**
- Antes: 🔴 32/100
- Depois: ⚠️ 75+/100

---

## 📊 Impacto das Remediações

| Remediação | Compliance Score | CIS Benchmarks Resolvidos |
|------------|------------------|---------------------------|
| KMS Public Keys | +15 pontos | Security Critical |
| CloudTrail | +20 pontos | CIS 3.1, 3.2, 3.3 |
| AWS Config | +18 pontos | Multiple CIS controls |
| Password Policy | +10 pontos | CIS 1.5-1.11 |
| DynamoDB Backup | +12 pontos | Data Protection |
| **TOTAL** | **+75 pontos** | **25+ CIS controls** |

---

## 🆘 Troubleshooting

### Erro: "AccessDenied"
- Verifique se suas credenciais AWS têm as permissões necessárias
- Use `aws sts get-caller-identity` para confirmar a conta

### Erro: "Bucket already exists"
- Os scripts verificam se recursos já existem
- Seguro executar múltiplas vezes

### Rollback necessário?
- Backups são salvos automaticamente em `*_backup_*/`
- Use os comandos de restore fornecidos nos scripts

---

## 📞 Suporte

Para mais informações:
- Guardian Agent Documentation
- AWS Security Best Practices
- CIS AWS Foundations Benchmark

---

**Guardian Agent Enterprise v3.5.0**
Gerado em: 2025-10-23
