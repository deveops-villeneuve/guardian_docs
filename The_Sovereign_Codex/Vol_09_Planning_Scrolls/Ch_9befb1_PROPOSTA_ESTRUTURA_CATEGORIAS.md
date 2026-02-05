---
codex: Guardian Agent Enterprise
volume: "Vol_09_Planning_Scrolls"
volume_title: "Pergaminhos de Planejamento"
chapter_id: "Ch_9befb1_PROPOSTA_ESTRUTURA_CATEGORIAS"
original_path: "Project_Documentations/10_Planning/PROPOSTA_ESTRUTURA_CATEGORIAS.md"
migration_date: "2026-01-31"
---

# Proposta Estrutura Categorias

> *From 📜 Pergaminhos de Planejamento | Source: `Project_Documentations/10_Planning/PROPOSTA_ESTRUTURA_CATEGORIAS.md`*

---

# 💡 PROPOSTA: Organizar Dados por Categoria AWS

**Ideia:** Organizar os recursos seguindo as categorias oficiais da AWS Console

---

## ❌ ESTRUTURA ATUAL (Plana)

```json
{
  "timestamp": "2025-10-23 03:06:40",
  "state": {
    "iam": { ... },
    "kms": { ... },
    "s3": [ ... ],
    "ec2": { ... },
    "ecs": { ... },
    "rds": { ... },
    "instances": [ ... ],
    "volumes": [ ... ],
    "security_groups": [ ... ],
    "addresses": [ ... ],
    // ... tudo misturado
  }
}
```

**Problemas:**
- ❌ Difícil navegar (160+ chaves no mesmo nível)
- ❌ Sem organização lógica
- ❌ Recursos EC2 espalhados em 150+ chaves
- ❌ Não segue padrão AWS Console

---

## ✅ ESTRUTURA PROPOSTA (Categorizada)

```json
{
  "timestamp": "2025-10-23 03:06:40",
  "account_id": "846547320482",
  "state": {

    "compute": {
      "ec2": {
        "instances": [ ... ],
        "volumes": [ ... ],
        "snapshots": [ ... ],
        "amis": [ ... ],
        "key_pairs": [ ... ],
        "placement_groups": [ ... ],
        "elastic_gpus": [ ... ],
        "instance_types": [ ... ],
        "availability_zones": [ ... ]
      },
      "lambda": {
        "functions": [ ... ],
        "layers": [ ... ],
        "event_source_mappings": [ ... ]
      },
      "auto_scaling": {
        "groups": [ ... ],
        "launch_configurations": [ ... ]
      }
    },

    "containers": {
      "ecs": {
        "clusters": [ ... ],
        "services": [ ... ],
        "tasks": [ ... ],
        "task_definitions": [ ... ]
      },
      "ecr": {
        "repositories": [ ... ],
        "images": [ ... ]
      },
      "eks": {
        "clusters": [ ... ],
        "node_groups": [ ... ],
        "fargate_profiles": [ ... ]
      }
    },

    "storage": {
      "s3": {
        "buckets": [ ... ],
        "bucket_policies": [ ... ]
      },
      "ebs": {
        "volumes": [ ... ],
        "snapshots": [ ... ]
      },
      "efs": {
        "file_systems": [ ... ]
      },
      "glacier": {
        "vaults": [ ... ]
      }
    },

    "database": {
      "rds": {
        "instances": [ ... ],
        "clusters": [ ... ],
        "snapshots": [ ... ]
      },
      "dynamodb": {
        "tables": [ ... ],
        "backups": [ ... ],
        "global_tables": [ ... ]
      }
    },

    "networking": {
      "vpc": {
        "vpcs": [ ... ],
        "subnets": [ ... ],
        "route_tables": [ ... ],
        "internet_gateways": [ ... ],
        "nat_gateways": [ ... ],
        "vpc_endpoints": [ ... ],
        "vpc_peering": [ ... ]
      },
      "route53": {
        "hosted_zones": [ ... ],
        "health_checks": [ ... ]
      },
      "cloudfront": {
        "distributions": [ ... ]
      },
      "elb": {
        "load_balancers": [ ... ],
        "target_groups": [ ... ]
      }
    },

    "security_identity_compliance": {
      "iam": {
        "users": [ ... ],
        "roles": [ ... ],
        "policies": [ ... ],
        "groups": [ ... ],
        "instance_profiles": [ ... ],
        "mfa_devices": [ ... ],
        "saml_providers": [ ... ],
        "oidc_providers": [ ... ]
      },
      "kms": {
        "keys": [ ... ],
        "aliases": [ ... ],
        "grants": [ ... ]
      },
      "secrets_manager": {
        "secrets": [ ... ]
      },
      "security_hub": {
        "findings": [ ... ],
        "insights": [ ... ]
      },
      "guardduty": {
        "detectors": [ ... ],
        "findings": [ ... ]
      },
      "inspector": {
        "assessments": [ ... ]
      }
    },

    "management_governance": {
      "cloudwatch": {
        "alarms": [ ... ],
        "dashboards": [ ... ],
        "log_groups": [ ... ]
      },
      "cloudtrail": {
        "trails": [ ... ],
        "event_selectors": [ ... ]
      },
      "config": {
        "recorders": [ ... ],
        "rules": [ ... ]
      },
      "organizations": {
        "accounts": [ ... ],
        "organizational_units": [ ... ]
      },
      "systems_manager": {
        "parameters": [ ... ],
        "documents": [ ... ]
      }
    },

    "application_integration": {
      "sns": {
        "topics": [ ... ],
        "subscriptions": [ ... ]
      },
      "sqs": {
        "queues": [ ... ]
      },
      "eventbridge": {
        "rules": [ ... ],
        "event_buses": [ ... ]
      }
    },

    "developer_tools": {
      "codecommit": { ... },
      "codebuild": { ... },
      "codedeploy": { ... },
      "codepipeline": { ... }
    },

    "metadata": {
      "scan_duration": "6 minutes",
      "total_resources": 4314,
      "services_scanned": ["EC2", "S3", "IAM", ...],
      "regions": ["us-east-1"],
      "compliance_score": 32,
      "critical_alerts": 48,
      "warnings": 67
    }
  }
}
```

---

## ✅ VANTAGENS DA NOVA ESTRUTURA

1. **📂 Organização Lógica**
   - Segue o padrão AWS Console
   - Fácil de navegar
   - Intuitivo para novos usuários

2. **🔍 Busca Facilitada**
   - `state.security_identity_compliance.iam.users`
   - `state.networking.vpc.subnets`
   - Caminho claro e semântico

3. **📊 Relatórios Melhores**
   - Agrupar por categoria
   - Compliance por categoria
   - Custos por categoria

4. **🔧 Manutenção Mais Fácil**
   - Adicionar novos serviços é simples
   - Cada categoria é isolada
   - Menos confusão

5. **📈 Análise Avançada**
   - Comparar categorias inteiras
   - Drill-down por categoria
   - Dashboard por categoria

---

## 🔄 MAPEAMENTO

| Categoria AWS | Serviços Incluídos |
|---------------|-------------------|
| **Compute** | EC2, Lambda, Auto Scaling, Batch |
| **Containers** | ECS, ECR, EKS |
| **Storage** | S3, EBS, EFS, Glacier |
| **Database** | RDS, DynamoDB, ElastiCache |
| **Networking** | VPC, Route 53, CloudFront, ELB |
| **Security, Identity & Compliance** | IAM, KMS, Secrets Manager, Security Hub, GuardDuty |
| **Management & Governance** | CloudWatch, CloudTrail, Config, Organizations |
| **Application Integration** | SNS, SQS, EventBridge, Step Functions |
| **Analytics** | Athena, Kinesis, EMR |
| **Developer Tools** | CodeCommit, CodeBuild, CodeDeploy |

---

## 🎯 IMPLEMENTAÇÃO

### **Opção 1: Reorganizar Dados Existentes (Rápido)**

Script Python para reorganizar a collection atual:

```python
# reorganize_by_category.py
# Lê dados atuais e salva em nova estrutura
```

### **Opção 2: Atualizar Guardian Agent (Recomendado)**

Modificar `orchestrator.py` e `db_manager.py` para salvar já organizado por categoria.

### **Opção 3: Criar View/Agregação (MongoDB)**

Criar uma view que reorganiza os dados sem alterar o original.

---

## 📊 EXEMPLO DE CONSULTA MELHORADA

### **Antes (Estrutura Atual):**
```python
# Difícil: precisa saber o nome exato da chave
usuarios = state.get("iam", {}).get("users", [])
```

### **Depois (Com Categorias):**
```python
# Intuitivo: segue a hierarquia da AWS
usuarios = state["security_identity_compliance"]["iam"]["users"]
buckets = state["storage"]["s3"]["buckets"]
clusters = state["containers"]["ecs"]["clusters"]
trails = state["management_governance"]["cloudtrail"]["trails"]
```

---

## 🚀 PRÓXIMOS PASSOS

Quer que eu:

1. **🔧 Crie um script** para reorganizar os dados existentes?
2. **📝 Modifique o Guardian Agent** para salvar já organizado?
3. **🗂️ Crie uma collection paralela** com a nova estrutura?
4. **📊 Atualize o Excel** para usar categorias?

**Qual você prefere?**
