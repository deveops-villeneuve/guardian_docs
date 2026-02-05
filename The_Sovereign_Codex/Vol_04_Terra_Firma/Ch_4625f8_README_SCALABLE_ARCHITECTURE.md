---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_4625f8_README_SCALABLE_ARCHITECTURE"
original_path: "infrastructure/aws/terraform_legacy/ecs-fargate/README_SCALABLE_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Readme Scalable Architecture

> *From 📙 O Território Físico | Source: `infrastructure/aws/terraform_legacy/ecs-fargate/README_SCALABLE_ARCHITECTURE.md`*

---

# Arquitetura Escalável v3.5.2 - Terraform ECS Fargate

## 🚀 Visão Geral

Esta atualização do Terraform implementa a **Arquitetura Escalável v3.5.2** do Guardian Agent Enterprise, refletindo todas as mudanças implementadas na aplicação.

## 📋 Mudanças Principais

### 1. **Workers Especializados**
- **EC2/VPC Workers**: `celery_worker_ec2` para scans de infraestrutura
- **IAM/Security Workers**: `celery_worker_iam` para scans de segurança e identidade
- **Storage Workers**: `celery_worker_storage` para scans de armazenamento

### 2. **Configurações Diferenciadas**
Cada tipo de worker tem recursos otimizados para sua função:

```hcl
# EC2 Worker - Alta capacidade para análises de infraestrutura
worker_ec2_cpu            = 2048
worker_ec2_memory         = 4096
worker_ec2_desired_count  = 2

# IAM Worker - Balanceado para análises de segurança
worker_iam_cpu            = 1536
worker_iam_memory         = 3072
worker_iam_desired_count  = 2

# Storage Worker - Otimizado para análises de armazenamento
worker_storage_cpu        = 1024
worker_storage_memory     = 2048
worker_storage_desired_count = 1
```

### 3. **Auto Scaling Específico**
Cada worker tem thresholds de auto scaling otimizados:

- **EC2 Workers**: 75% CPU target (cálculos intensivos)
- **IAM Workers**: 80% CPU target (análises de segurança)
- **Storage Workers**: 85% CPU target (I/O intensivo)

### 4. **Log Groups Separados**
Cada worker tem seu próprio CloudWatch Log Group para melhor observabilidade:

- `/ecs/{project}-celery-worker-ec2`
- `/ecs/{project}-celery-worker-iam`
- `/ecs/{project}-celery-worker-storage`

### 5. **Variáveis de Ambiente Específicas**
Cada worker tem configurações específicas:

```hcl
environment = [
  {
    name  = "WORKER_NAME"
    value = "ec2-worker"  # ou "iam-worker", "storage-worker"
  },
  {
    name  = "WORKER_QUEUE"
    value = "ec2_scans"    # ou "iam_scans", "storage_scans"
  }
]
```

## 🔧 Recursos Criados

### Task Definitions
- `aws_ecs_task_definition.api_gateway`
- `aws_ecs_task_definition.celery_worker_ec2`
- `aws_ecs_task_definition.celery_worker_iam`
- `aws_ecs_task_definition.celery_worker_storage`

### Services
- `aws_ecs_service.api_gateway`
- `aws_ecs_service.celery_worker_ec2`
- `aws_ecs_service.celery_worker_iam`
- `aws_ecs_service.celery_worker_storage`

### Auto Scaling
- `aws_appautoscaling_target.celery_worker_ec2`
- `aws_appautoscaling_target.celery_worker_iam`
- `aws_appautoscaling_target.celery_worker_storage`

### Log Groups
- `aws_cloudwatch_log_group.celery_worker_ec2`
- `aws_cloudwatch_log_group.celery_worker_iam`
- `aws_cloudwatch_log_group.celery_worker_storage`

## 🏗️ Arquitetura Resultante

```
┌─────────────────────────────────────────────────────────────┐
│                    ALB (Load Balancer)                     │
└─────────────────────┬───────────────────────────────────────┘
                      │
    ┌─────────────────┼─────────────────┐
    │                 │                 │
┌───▼────┐      ┌─────▼────┐      ┌────▼──────────┐
│ API GW │      │  API GW  │      │  (Futuro)     │
│ (8000) │      │  (8000)  │      │   Nginx LB    │
└───┬────┘      └─────┬────┘      └───────────────┘
    │                 │
    └─────────────────┼─────────────────┐
                      │                 │
    ┌─────────────────▼─────────────────▼─────────────┐
    │              Redis (ElastiCache)                │
    └─────────────────┬─────────────┬─────────────────┘
                      │             │
    ┌─────────────────▼──┐   ┌──────▼────────┐   ┌────▼─────┐
    │  EC2 Workers       │   │  IAM Workers  │   │ Storage  │
    │  (ec2_scans queue) │   │(iam_scans q.) │   │ Workers  │
    │  CPU: 2048         │   │ CPU: 1536     │   │CPU:1024  │
    │  RAM: 4096         │   │ RAM: 3072     │   │RAM:2048  │
    └────────────────────┘   └───────────────┘   └──────────┘
                      │             │                 │
                      └─────────────┼─────────────────┘
                                    │
                            ┌───────▼────────┐
                            │ DocumentDB     │
                            │ (MongoDB)      │
                            └────────────────┘
```

## 🚀 Deploy

### 1. Configure as variáveis:
```bash
cp terraform.tfvars.example terraform.tfvars
# Edite terraform.tfvars com seus valores
```

### 2. Execute o deploy:
```bash
cd terraform/ecs-fargate
terraform init
terraform plan
terraform apply
```

## 📊 Benefícios da Arquitetura Escalável

1. **Isolamento de Responsabilidades**: Cada worker processa apenas seu tipo de scan
2. **Otimização de Recursos**: CPU/Memory adequados para cada workload
3. **Auto Scaling Inteligente**: Thresholds otimizados por tipo de worker
4. **Observabilidade**: Logs separados para cada tipo de worker
5. **Alta Disponibilidade**: Múltiplas instâncias de cada worker type

## 🔄 Migração

Para migrar da arquitetura anterior:

1. **Backup**: Faça backup do estado atual do Terraform
2. **Planejamento**: Execute `terraform plan` para ver as mudanças
3. **Aplicação**: Execute `terraform apply` para aplicar as mudanças
4. **Verificação**: Monitore os logs para confirmar que os workers estão funcionando

⚠️ **Importante**: Esta atualização irá substituir o worker genérico pelos workers especializados. Certifique-se de que não há jobs em execução antes da migração.
