---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_78fa08_AWS_POLICY_CATALOG"
original_path: "Project_Documentations/05_Design/AWS_POLICY_CATALOG.md"
migration_date: "2026-01-31"
---

# Aws Policy Catalog

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/AWS_POLICY_CATALOG.md`*

---

# AWS Policy Operations Catalog

> Catálogo de 616 operações de policy distribuídas em 419 serviços AWS

## 1. Top 25 Serviços com Mais Operações de Policy

| # | Serviço | Qty | Categoria |
|---|---------|-----|-----------|
| 1 | **iam** | 35 | Identity |
| 2 | **cloudfront** | 26 | Network/CDN |
| 3 | **ec2** | 25 | Compute |
| 4 | **bedrock** | 23 | AI/ML |
| 5 | **s3control** | 17 | Storage |
| 6 | **bedrock-agentcore-control** | 16 | AI/ML |
| 7 | **verifiedpermissions** | 15 | Security |
| 8 | **organizations** | 15 | Management |
| 9 | **logs** | 15 | Observability |
| 10 | **route53** | 14 | Network/DNS |
| 11 | **iot** | 14 | IoT |
| 12 | **opensearchserverless** | 13 | Analytics |
| 13 | **mediastore** | 12 | Media |
| 14 | **imagebuilder** | 12 | Compute |
| 15 | **networkmanager** | 11 | Network |
| 16 | **ecr** | 11 | Containers |
| 17 | **securityhub** | 9 | Security |
| 18 | **network-firewall** | 9 | Security |
| 19 | **sso-admin** | 8 | Identity |
| 20 | **emr** | 8 | Analytics |
| 21 | **vpc-lattice** | 6 | Network |
| 22 | **s3tables** | 6 | Storage |
| 23 | **route53resolver** | 6 | Network |
| 24 | **quicksight** | 6 | Analytics |
| 25 | **mediapackagev2** | 6 | Media |

## 2. Tipos de Operações de Policy (Top 30)

| Operação | Quantidade | Tipo | Decree Potential |
|----------|------------|------|------------------|
| `DeleteResourcePolicy` | 29 | Mutação | 🔴 TERMINATE |
| `PutResourcePolicy` | 28 | Mutação | 🟢 AUTO_REMEDIATE |
| `GetResourcePolicy` | 24 | Leitura | ⚪ MONITOR |
| `GetPolicy` | 11 | Leitura | ⚪ MONITOR |
| `DeletePolicy` | 9 | Mutação | 🔴 TERMINATE |
| `DescribeResourcePolicy` | 6 | Leitura | ⚪ MONITOR |
| `DeleteLifecyclePolicy` | 5 | Mutação | 🟡 FLAG_ONLY |
| `CreatePolicy` | 5 | Mutação | 🟡 BLOCK |
| `PutPolicy` | 4 | Mutação | 🟢 AUTO_REMEDIATE |
| `GetLifecyclePolicy` | 4 | Leitura | ⚪ MONITOR |
| `UpdatePolicy` | 3 | Mutação | 🟢 AUTO_REMEDIATE |
| `UpdateLifecyclePolicy` | 3 | Mutação | 🟢 AUTO_REMEDIATE |
| `PutScalingPolicy` | 3 | Mutação | 🟢 AUTO_REMEDIATE |
| `PutPermissionPolicy` | 3 | Mutação | 🟢 AUTO_REMEDIATE |
| `ListPolicyVersions` | 3 | Leitura | ⚪ MONITOR |
| `GetPolicyVersion` | 3 | Leitura | ⚪ MONITOR |
| `GetPermissionPolicy` | 3 | Leitura | ⚪ MONITOR |
| `DetachPolicy` | 3 | Mutação | 🔴 TERMINATE |
| `DeletePermissionPolicy` | 3 | Mutação | 🔴 TERMINATE |
| `CreateLifecyclePolicy` | 3 | Mutação | 🟡 BLOCK |
| `AttachPolicy` | 3 | Mutação | 🟡 BLOCK |

## 3. Categorização por Tipo de Policy

### 3.1 Resource-Based Policies

Políticas anexadas diretamente a recursos AWS.

| Serviço | Operações | Recursos Afetados |
|---------|-----------|-------------------|
| S3 | PutBucketPolicy, GetBucketPolicy, DeleteBucketPolicy | Buckets |
| KMS | PutKeyPolicy, GetKeyPolicy | Keys |
| Lambda | AddPermission, RemovePermission | Functions |
| SNS | SetTopicPolicy | Topics |
| SQS | SetQueueAttributes | Queues |
| ECR | SetRepositoryPolicy, DeleteRepositoryPolicy | Repositories |
| Secrets Manager | PutResourcePolicy | Secrets |
| API Gateway | PutRestApiPolicy | APIs |

### 3.2 Identity-Based Policies (IAM)

35 operações principais:

```
CreatePolicy, DeletePolicy, GetPolicy, ListPolicies
CreatePolicyVersion, DeletePolicyVersion, GetPolicyVersion, ListPolicyVersions
AttachUserPolicy, DetachUserPolicy, ListAttachedUserPolicies
AttachRolePolicy, DetachRolePolicy, ListAttachedRolePolicies
AttachGroupPolicy, DetachGroupPolicy, ListAttachedGroupPolicies
PutUserPolicy, GetUserPolicy, DeleteUserPolicy, ListUserPolicies (inline)
PutRolePolicy, GetRolePolicy, DeleteRolePolicy, ListRolePolicies (inline)
PutGroupPolicy, GetGroupPolicy, DeleteGroupPolicy, ListGroupPolicies (inline)
SimulatePrincipalPolicy, SimulateCustomPolicy
GetAccountPasswordPolicy, UpdateAccountPasswordPolicy, DeleteAccountPasswordPolicy
```

### 3.3 Service Control Policies (Organizations)

15 operações para SCPs:

```
CreatePolicy, DeletePolicy, UpdatePolicy
DescribePolicy, ListPolicies, ListPoliciesForTarget
AttachPolicy, DetachPolicy
ListTargetsForPolicy, ListRoots, ListOrganizationalUnitsForParent
EnablePolicyType, DisablePolicyType
DescribeOrganization, DescribeEffectivePolicy
```

### 3.4 Permission Boundaries

Políticas que limitam permissões máximas:

```
PutUserPermissionsBoundary, DeleteUserPermissionsBoundary
PutRolePermissionsBoundary, DeleteRolePermissionsBoundary
```

## 4. Mapeamento para Decretos (Auto-Remediation)

### 4.1 Decretos de Alta Prioridade

| Decreto | Trigger | Ação AWS | Action Type |
|---------|---------|----------|-------------|
| **Public Policy Ban** | ResourcePolicy = `"Principal": "*"` | `DeleteResourcePolicy` | TERMINATE |
| **S3 Encryption** | BucketEncryption = None | `PutBucketEncryption` | AUTO_REMEDIATE |
| **KMS Rotation** | KeyRotation = False | `EnableKeyRotation` | AUTO_REMEDIATE |
| **VPC Isolation** | SecurityGroup open to 0.0.0.0/0 | `RevokeSecurityGroupIngress` | AUTO_REMEDIATE |
| **RDS Private** | PubliclyAccessible = True | `ModifyDBInstance` | AUTO_REMEDIATE |
| **IAM MFA** | MFADevices = [] | Alert only | FLAG_ONLY |

### 4.2 Operações de Remediação por Serviço

```python
REMEDIATION_OPERATIONS = {
    "s3": {
        "PutBucketEncryption": "Ativa criptografia",
        "PutPublicAccessBlock": "Bloqueia acesso público",
        "PutBucketVersioning": "Ativa versionamento",
    },
    "kms": {
        "EnableKeyRotation": "Ativa rotação de chaves",
        "PutKeyPolicy": "Corrige política de acesso",
    },
    "ec2": {
        "RevokeSecurityGroupIngress": "Remove regras abertas",
        "ModifyInstanceAttribute": "Modifica configuração",
    },
    "iam": {
        "UpdateAccessKey": "Desativa access key",
        "DeleteAccessKey": "Remove access key",
        "PutUserPolicy": "Corrige inline policy",
    },
    "rds": {
        "ModifyDBInstance": "Torna privado/ativa encryption",
    },
    "lambda": {
        "RemovePermission": "Remove permissão pública",
    },
}
```

## 5. Schema de Decreto Expandido

```json
{
  "id": "DEC-XXX",
  "name": "Nome do Decreto",
  "category": "SECURITY|COMPLIANCE|COST|GOVERNANCE",
  "target": {
    "service": "s3|ec2|iam|kms|rds|...",
    "resource_type": "bucket|instance|role|key|...",
    "filter": {
      "field": "SecurityIssues|ComplianceScore|PolicyRisk",
      "operator": "$in|$lt|$gt|$eq",
      "value": ["PUBLIC_ACCESS"] | 50 | "CRITICAL"
    }
  },
  "remediation": {
    "operation": "PutBucketEncryption",
    "parameters": {
      "ServerSideEncryptionConfiguration": {
        "Rules": [{"ApplyServerSideEncryptionByDefault": {"SSEAlgorithm": "AES256"}}]
      }
    }
  },
  "action_type": "FLAG_ONLY|BLOCK|AUTO_REMEDIATE|TERMINATE",
  "tier_required": "STANDARD|PREMIUM|PLATINUM",
  "priority": "LOW|MEDIUM|HIGH|CRITICAL|EMERGENCY"
}
```

## 6. Estatísticas Finais

| Métrica | Valor |
|---------|-------|
| **Total de Serviços AWS** | 419 |
| **Total de Operações Policy** | 616 |
| **Operações de Leitura** | ~180 (Get, List, Describe) |
| **Operações de Mutação** | ~436 (Put, Create, Update, Delete, Attach) |
| **Potencial para AUTO_REMEDIATE** | ~120 operações |
| **Potencial para TERMINATE** | ~80 operações |
| **Decretos Demo Implementados** | 5 |

---

*Documento gerado automaticamente pelo Guardian Agent.*
*Última atualização: 2026-01-03*
