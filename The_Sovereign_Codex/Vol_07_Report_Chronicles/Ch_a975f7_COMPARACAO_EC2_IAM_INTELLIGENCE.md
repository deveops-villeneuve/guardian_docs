---
codex: Guardian Agent Enterprise
volume: "Vol_07_Report_Chronicles"
volume_title: "Crônicas de Relatórios"
chapter_id: "Ch_a975f7_COMPARACAO_EC2_IAM_INTELLIGENCE"
original_path: "Project_Documentations/11_Reports/COMPARACAO_EC2_IAM_INTELLIGENCE.md"
migration_date: "2026-01-31"
---

# Comparacao Ec2 Iam Intelligence

> *From 📊 Crônicas de Relatórios | Source: `Project_Documentations/11_Reports/COMPARACAO_EC2_IAM_INTELLIGENCE.md`*

---

# 🔥 Comparação: EC2 vs IAM Intelligence (Nível 4)

**Data**: 17 de Outubro de 2025
**Guardian Agent v3.0**: Arquitetura Unificada

---

## 🎯 Padrão Unificado: describe/list + get = Intelligence

### **Mesma Estratégia, Aplicada em 2 Serviços AWS**

```
┌────────────────────────────────────────────────────────────────┐
│                    GUARDIAN AGENT v3.0                         │
│              PADRÃO UNIFICADO DE INTELLIGENCE                  │
├────────────────────────────────────────────────────────────────┤
│                                                                 │
│  TIER 1: DESCOBERTA AMPLA (rede de pesca 🎣)                  │
│  ├─ EC2:  describe_* → Todos os recursos                      │
│  └─ IAM:  list_*     → Todos os principals                    │
│                                                                 │
│           ↓ Combinação                                          │
│                                                                 │
│  TIER 2: INSPEÇÃO PROFUNDA (microscópio 🔬)                   │
│  ├─ EC2:  get_* → Configs globais + contexto                  │
│  └─ IAM:  get_* → Compliance + segurança                      │
│                                                                 │
│           ↓ Resultado                                           │
│                                                                 │
│  INTELLIGENCE ACIONÁVEL (🧠)                                   │
│  ├─ Detecta problemas automaticamente                          │
│  ├─ Mapeia riscos de segurança                                │
│  ├─ Identifica violações de compliance                         │
│  └─ Recomenda ações de remediação                             │
│                                                                 │
└────────────────────────────────────────────────────────────────┘
```

---

## 📊 Tabela Comparativa: EC2 vs IAM

### Estrutura Paralela

| Aspecto | EC2 Scanner | IAM Scanner | Equivalência |
|---------|-------------|-------------|--------------|
| **TIER 1: Descoberta** | `describe_*` | `list_*` | ✅ MESMA FUNÇÃO |
| **TIER 2: Inspeção** | `get_*` | `get_*` | ✅ MESMA FUNÇÃO |
| **Paginação** | Paginators | Paginators | ✅ MESMA INFRA |
| **Global Config** | 5 métodos | 3 métodos | ✅ MESMO PADRÃO |
| **Condicional** | 2 métodos | 1 método | ✅ MESMO PADRÃO |
| **Intelligence** | Compliance infra | Compliance IAM | ✅ MESMO OBJETIVO |
| **Nível** | 4 (Enterprise) | 4 (Enterprise) | ✅ MESMO NÍVEL |

---

## 🔍 TIER 1: Descoberta Ampla (rede de pesca 🎣)

### EC2: `describe_*` (154 métodos)

**Principais**:
```python
describe_instances()         # Todas as instâncias
describe_volumes()           # Todos os volumes EBS
describe_vpcs()              # Todas as VPCs
describe_security_groups()   # Todos os SGs
describe_snapshots()         # Todos os snapshots
...
```

**O Que Coleta**:
- Inventário completo de recursos EC2
- Network, storage, compute
- 154 tipos de recursos diferentes

---

### IAM: `list_*` (17 métodos principais)

**Principais**:
```python
list_users()                 # Todos os usuários
list_roles()                 # Todas as roles
list_policies()              # Todas as policies
list_groups()                # Todos os grupos
list_access_keys()           # Todas as access keys
...
```

**O Que Coleta**:
- Inventário completo de principals IAM
- Users, roles, policies, permissions
- 17 tipos de recursos diferentes

---

## 🔬 TIER 2: Inspeção Profunda (microscópio)

### EC2: `get_*` (7 métodos implementados)

#### **Configurações Globais** (5 métodos - 1x por região):

| # | Método | O Que Detecta | Criticidade |
|---|--------|---------------|-------------|
| 1 | `get_ebs_encryption_by_default` | Volumes não criptografados | 🔥🔥🔥 |
| 2 | `get_ebs_default_kms_key_id` | KMS key padrão | 🔥🔥🔥 |
| 3 | `get_snapshot_block_public_access_state` | Snapshots públicos | 🔥🔥🔥 |
| 4 | `get_serial_console_access_status` | Serial console habilitado | 🔥🔥 |
| 5 | `get_default_credit_specification` | CPU credits (T2/T3) | 🔥 |

#### **Aprofundamento Condicional** (2 métodos):

| # | Método | Quando | O Que Adiciona |
|---|--------|--------|----------------|
| 6 | `get_managed_prefix_list_entries` | Para cada prefix list | CIDRs detalhados |
| 7 | `get_console_output` | Instâncias com problemas | Troubleshooting |

**Intelligence EC2**:
```
🔴 EBS encryption by default: DESATIVADO (us-east-1)
⚠️ Snapshot block public access: block-all-sharing (OK)
✅ Serial console access: DESABILITADO
  -> [GET] 15 CIDRs para prefix list pl-abc123
  -> [GET] Console output capturado para i-xyz789 (stopped)
```

---

### IAM: `get_*` (4 métodos implementados)

#### **Configurações Globais** (3 métodos - 1x por conta):

| # | Método | O Que Detecta | Criticidade |
|---|--------|---------------|-------------|
| 1 | `get_account_password_policy` | Password policy fraca | 🔥🔥🔥 |
| 2 | `get_account_summary` | MFA coverage baixo, Root MFA OFF | 🔥🔥🔥 |
| 3 | `get_credential_report` | Access keys antigas/inativas | 🔥🔥🔥 |

#### **Aprofundamento Condicional** (1 método):

| # | Método | Quando | O Que Adiciona |
|---|--------|--------|----------------|
| 4 | `get_access_key_last_used` | Para cada access key | Última utilização, dias inativa |

**Intelligence IAM**:
```
⚠️ Password Policy FRACA: tamanho mínimo 8 < 14, não requer símbolos
🔴 ROOT MFA DESABILITADO! (CRÍTICO - CIS 1.5)
🔴 ROOT ACCESS KEYS PRESENTES! (CRÍTICO - CIS 1.4)
⚠️ MFA coverage BAIXO: 20.0% (recomendado: 90%+)
⚠️ 8 access keys NUNCA USADAS (CIS 1.14)
  -> Key AKIA1234567890123456... inativa há 365 dias (CIS 1.14)
```

---

## 🧠 Intelligence Gerada (Comparação)

### EC2 Intelligence: Compliance de Infraestrutura

| Problema | Método get_* | Violação |
|----------|--------------|----------|
| Volumes não criptografados | `get_ebs_encryption_by_default` | HIPAA, PCI-DSS |
| Snapshots públicos | `get_snapshot_block_public_access_state` | Data leak |
| Serial console habilitado | `get_serial_console_access_status` | Backdoor risk |
| Instâncias órfãs | Correlação describe + get | Cost optimization |
| Troubleshooting falhas | `get_console_output` | Operational |

**Foco**: Segurança de **infraestrutura** e **dados**

---

### IAM Intelligence: Compliance de Identidade

| Problema | Método get_* | Violação |
|----------|--------------|----------|
| Password policy fraca | `get_account_password_policy` | CIS 1.8-1.11 |
| Root MFA desabilitado | `get_account_summary` | CIS 1.5 |
| Root access keys presentes | `get_account_summary` | CIS 1.4 |
| MFA coverage baixo | `get_account_summary` | Credential theft |
| Access keys inativas | `get_access_key_last_used` | CIS 1.14 |

**Foco**: Segurança de **identidade** e **acesso**

---

## 💰 Custo vs Benefício (Comparação)

### EC2 Scanner

| Categoria | Chamadas API | Benefício |
|-----------|--------------|-----------|
| **TIER 1** (describe_*) | ~50-100 | Inventário completo |
| **TIER 2** (get_*) | +7 | Intelligence infra |
| **TOTAL** | ~57-107 | Detecta 5+ problemas críticos |

**ROI**: +7% custo → 10x valor em compliance infra!

---

### IAM Scanner

| Categoria | Chamadas API | Benefício |
|-----------|--------------|-----------|
| **TIER 1** (list_*) | ~30 | Inventário completo |
| **TIER 2** (get_*) | +24 | Intelligence IAM |
| **TOTAL** | ~54 | Detecta 5+ problemas críticos |

**ROI**: +80% custo → 10x valor em compliance IAM!

---

## 🏆 Nível 4: Comparação Detalhada

### Características do Nível 4 (Enterprise)

| Característica | EC2 | IAM | Status |
|----------------|-----|-----|--------|
| **Descoberta ampla** | 154 describe_* | 17 list_* | ✅ AMBOS |
| **Enriquecimento** | Tags, metadata | Tags, inline policies | ✅ AMBOS |
| **Contexto global** | 5 get_* (região) | 3 get_* (conta) | ✅ AMBOS |
| **Contexto condicional** | 2 get_* | 1 get_* | ✅ AMBOS |
| **Intelligence acionável** | Sim | Sim | ✅ AMBOS |
| **Compliance automático** | Sim | Sim | ✅ AMBOS |
| **Ações recomendadas** | Sim | Sim | ✅ AMBOS |

**Ambos scanners**: **Nível 4 (Enterprise-Grade)** 🏆

---

## 📊 Estrutura de Dados (Comparação)

### EC2 Data Structure
```python
ec2_data = {
    # TIER 1: Descoberta (describe_*)
    "instances": [],
    "volumes": [],
    "vpcs": [],
    "security_groups": [],
    "snapshots": [],
    # ... 154 recursos

    # TIER 2: Intelligence (get_*)
    "ebs_encryption_by_default": {},      # Global config
    "snapshot_block_public_access": {},   # Global config
    "serial_console_access_status": {},   # Global config
    # ...
}
```

---

### IAM Data Structure
```python
iam_data = {
    # TIER 1: Descoberta (list_*)
    "users": [],
    "roles": [],
    "policies": [],
    "groups": [],
    "access_keys": [],
    # ... 17 recursos

    # TIER 2: Intelligence (get_*)
    "account_password_policy": {},   # Global config
    "account_summary": {},           # Global config
    "credential_report": None,       # Global audit
    # ...
}
```

---

## 🎯 Casos de Uso (Comparação)

### EC2 Intelligence

#### Caso 1: Volume Órfão (Cost Optimization)
```
describe_instances() → 0 instances
describe_volumes()   → 1 volume (200 GB)
get_ebs_encryption_by_default() → Enabled

INTELLIGENCE:
  Volume vol-abc123 (200 GB, $20/mês) sem instância anexada há 90+ dias
  Estado: Disponível (órfão)
  Custo anual: $240
  Recomendação: Criar snapshot + deletar volume
```

---

#### Caso 2: Snapshot Público (Data Leak)
```
describe_snapshots(Owners=['self']) → 10 snapshots
get_snapshot_block_public_access_state() → block-all-sharing

INTELLIGENCE:
  10 snapshots privados
  Block public access: ATIVO (OK)
  Compliance: ✅ CIS 2.1.5
  Risco de data leak: BLOQUEADO
```

---

### IAM Intelligence

#### Caso 1: Root Account Vulnerável (CRÍTICO)
```
get_account_summary() → AccountMFAEnabled: 0, AccountAccessKeysPresent: 1

INTELLIGENCE:
  🔴 Root MFA: DESABILITADO (CIS 1.5)
  🔴 Root access keys: PRESENTES (CIS 1.4)
  Risco: CRÍTICO (full account compromise)
  Ação:
    1. Habilitar MFA no root IMEDIATAMENTE
    2. Deletar root access keys IMEDIATAMENTE
```

---

#### Caso 2: Access Key Inativa (Attack Surface)
```
list_access_keys() → AKIA1234567890123456 (Active)
get_access_key_last_used() → LastUsedDate: 2023-01-15 (365 dias atrás)

INTELLIGENCE:
  ⚠️ Access key INATIVA há 365 dias
  Usuário: john.doe
  Último serviço: s3 (us-east-1)
  Violação: CIS 1.14 (rotação 90 dias)
  Risco: MÉDIO (attack surface desnecessário)
  Ação: Deletar access key inativa
```

---

## ✅ Resumo Comparativo Final

### Similaridades (Padrão Unificado)

| Aspecto | Descrição | Status |
|---------|-----------|--------|
| **Arquitetura** | TIER 1 (descoberta) + TIER 2 (inspeção) | ✅ IDÊNTICO |
| **Paginação** | Boto3 paginators | ✅ IDÊNTICO |
| **Error Handling** | Try-except padronizado | ✅ IDÊNTICO |
| **Logging** | Logging estruturado | ✅ IDÊNTICO |
| **Intelligence** | Detecta problemas automaticamente | ✅ IDÊNTICO |
| **Compliance** | CIS AWS Benchmark | ✅ IDÊNTICO |
| **Nível** | Nível 4 (Enterprise) | ✅ IDÊNTICO |

---

### Diferenças (Foco)

| Aspecto | EC2 Scanner | IAM Scanner |
|---------|-------------|-------------|
| **Foco primário** | Infraestrutura (compute, network, storage) | Identidade e acesso |
| **Compliance** | HIPAA, PCI-DSS (dados) | CIS (autenticação) |
| **Scope** | Regional (por região AWS) | Global (toda a conta) |
| **Recursos** | 154 tipos (describe_*) | 17 tipos (list_*) |
| **Get methods** | 7 implementados | 4 implementados |
| **Chamadas API** | ~57-107 | ~54 |

---

## 🏆 Conclusão

### **Guardian Agent v3.0: Arquitetura Unificada Enterprise-Grade**

```
┌─────────────────────────────────────────────────────────────┐
│                  GUARDIAN AGENT v3.0                        │
│             Arquitetura de Intelligence Unificada           │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  EC2 Scanner (Nível 4)          IAM Scanner (Nível 4)      │
│  ├─ 154 describe_*              ├─ 17 list_*               │
│  ├─ 7 get_*                     ├─ 4 get_*                 │
│  └─ Intelligence Infra          └─ Intelligence IAM        │
│                                                              │
│  PADRÃO UNIFICADO:                                          │
│  describe/list_* + get_* = Intelligence Acionável          │
│                                                              │
│  BENEFÍCIOS:                                                │
│  ✅ Consistência entre scanners                            │
│  ✅ Manutenibilidade simplificada                          │
│  ✅ Expansão facilitada (S3, RDS, Lambda...)               │
│  ✅ Documentação padronizada                               │
│  ✅ Intelligence de nível enterprise                       │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

**Status**: ✅ **2 scanners Nível 4 implementados!**

**Próximos passos**: Aplicar mesmo padrão em S3, RDS, Lambda, VPC... 🚀

---

**Guardian Agent v3.0**: Intelligence enterprise-grade com arquitetura unificada! 🏆
