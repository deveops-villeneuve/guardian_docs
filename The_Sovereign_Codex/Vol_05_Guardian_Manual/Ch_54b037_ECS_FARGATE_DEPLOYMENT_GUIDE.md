---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_54b037_ECS_FARGATE_DEPLOYMENT_GUIDE"
original_path: "Project_Documentations/09_Guides/ECS_FARGATE_DEPLOYMENT_GUIDE.md"
migration_date: "2026-01-31"
---

# Ecs Fargate Deployment Guide

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/ECS_FARGATE_DEPLOYMENT_GUIDE.md`*

---

# 🚀 Guardian Agent Enterprise - AWS ECS Fargate Deployment Guide

**Versão**: 3.5.0
**Status**: Production Ready
**Última Atualização**: Janeiro 2025

---

## 🎯 Visão Geral

Este guia detalha como deployar a arquitetura híbrida do Guardian Agent Enterprise no **AWS ECS Fargate**, mantendo a eficiência do monolito core com a escalabilidade da API Gateway distribuída.

### 🏗️ Arquitetura no ECS Fargate

```
┌─────────────────────────────────────────────────────────────────┐
│                        AWS ECS Fargate                         │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────────────┐    ┌──────────────────┐                  │
│  │   Application   │    │   Application    │                  │
│  │  Load Balancer  │    │  Load Balancer   │                  │
│  │    (ALB)        │    │     (ALB)        │                  │
│  └─────────┬───────┘    └──────────────────┘                  │
│            │                                                   │
│  ┌─────────▼─────────────────────────────────────────────────┐ │
│  │                  VPC (Private Subnets)                   │ │
│  │                                                          │ │
│  │  ┌─────────────────────────────────────────────────────┐ │ │
│  │  │                ECS Cluster                          │ │ │
│  │  │                                                     │ │ │
│  │  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  │ │ │
│  │  │  │API Gateway  │  │ API Gateway │  │Celery Worker│  │ │ │
│  │  │  │  Service    │  │  Service    │  │  Service    │  │ │ │
│  │  │  │ (Fargate)   │  │ (Fargate)   │  │ (Fargate)   │  │ │ │
│  │  │  └─────────────┘  └─────────────┘  └─────────────┘  │ │ │
│  │  │                                                     │ │ │
│  │  └─────────────────────────────────────────────────────┘ │ │
│  │                                                          │ │
│  │  ┌─────────────────────────────────────────────────────┐ │ │
│  │  │              Managed Services                        │ │ │
│  │  │                                                     │ │ │
│  │  │  ┌─────────────────┐  ┌─────────────────────────┐  │ │ │
│  │  │  │ ElastiCache     │  │     DocumentDB          │  │ │ │
│  │  │  │ (Redis)         │  │   (MongoDB-compatible)  │  │ │ │
│  │  │  └─────────────────┘  └─────────────────────────┘  │ │ │
│  │  └─────────────────────────────────────────────────────┘ │ │
│  └──────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🏗️ Componentes da Arquitetura

### 📦 **Core Monolítico (Containerizado)**
- **Orchestrator**: Coordena os 17 scanners AWS
- **ComplianceCalculator**: Sistema unificado de compliance
- **17 Scanners**: EC2, S3, IAM, Lambda, RDS, etc.
- **BaseScanner**: Tratamento robusto de erros

### 🌐 **API Gateway (ECS Fargate)**
- **FastAPI**: RESTful API enterprise-grade
- **Celery Workers**: Processamento assíncrono
- **Middlewares**: Auth, Rate Limiting, Security Headers
- **Auto Scaling**: Baseado em CPU e métricas customizadas

### 🗄️ **Serviços Gerenciados AWS**
- **ElastiCache Redis**: Message broker + cache
- **DocumentDB**: MongoDB-compatible database
- **Secrets Manager**: Configurações sensíveis
- **CloudWatch**: Logging e monitoramento

---

## 🚀 Deploy Step-by-Step

### 1. **Pré-requisitos**

```bash
# Verificar ferramentas necessárias
aws --version              # AWS CLI v2
docker --version           # Docker 20+
terraform --version        # Terraform 1.0+
poetry --version           # Poetry (opcional)

# Configurar credenciais AWS
aws configure
```

### 2. **Configuração Inicial**

```bash
# Clonar repositório
git clone https://github.com/deveops-villeneuve/guardian_agent_enterprise.git
cd guardian_agent_enterprise

# Copiar arquivo de configuração
cp terraform/ecs-fargate/terraform.tfvars.example terraform/ecs-fargate/terraform.tfvars
```

### 3. **Configurar Variáveis**

Edite `terraform/ecs-fargate/terraform.tfvars`:

```hcl
# Configurações obrigatórias
aws_region = "us-east-1"
project_name = "guardian-agent"
environment = "prod"

# Senhas e secrets IMPORTANTES
mongodb_password = "sua-senha-forte-documentdb"
api_secret_key = "sua-chave-secreta-jwt-super-secreta"
api_keys = [
  "sua-api-key-1",
  "sua-api-key-2"
]

# Configurações de recursos
api_gateway_cpu = 512
api_gateway_memory = 1024
worker_cpu = 1024
worker_memory = 2048
worker_desired_count = 3
```

### 4. **Deploy Automatizado**

```bash
# Deploy completo (recomendado)
./scripts/deploy-ecs.sh deploy

# Ou deploy manual step-by-step
./scripts/deploy-ecs.sh infrastructure  # 1. Infraestrutura
./scripts/deploy-ecs.sh build          # 2. Docker image
./scripts/deploy-ecs.sh update         # 3. ECS services
```

### 5. **Verificar Deploy**

```bash
# Status dos serviços
./scripts/deploy-ecs.sh status

# Teste da API
curl $(terraform -chdir=terraform/ecs-fargate output -raw api_url)/health
```

---

## 🔧 Configurações Detalhadas

### **ECS Task Definitions**

#### API Gateway Task
```json
{
  "cpu": "512",
  "memory": "1024",
  "containerDefinitions": [{
    "name": "api-gateway",
    "image": "ECR_REPO_URL:latest",
    "portMappings": [{"containerPort": 8000}],
    "command": [
      "uvicorn", "api.gateway.main:app",
      "--host", "0.0.0.0", "--port", "8000"
    ]
  }]
}
```

#### Celery Worker Task
```json
{
  "cpu": "1024",
  "memory": "2048",
  "containerDefinitions": [{
    "name": "celery-worker",
    "image": "ECR_REPO_URL:latest",
    "command": [
      "celery", "-A", "api.gateway.tasks.scan_tasks",
      "worker", "--loglevel=info", "--concurrency=2"
    ]
  }]
}
```

### **Auto Scaling**

```hcl
# API Gateway Auto Scaling
resource "aws_appautoscaling_target" "api_gateway" {
  max_capacity = 10
  min_capacity = 2
  target_value = 70.0  # CPU %
}

# Celery Worker Auto Scaling
resource "aws_appautoscaling_target" "celery_worker" {
  max_capacity = 20
  min_capacity = 2
  target_value = 80.0  # CPU %
}
```

---

## 📊 Monitoramento e Observabilidade

### **CloudWatch Logs**
```bash
# Logs da API Gateway
aws logs tail /ecs/guardian-agent-api-gateway --follow

# Logs dos Celery Workers
aws logs tail /ecs/guardian-agent-celery-worker --follow
```

### **Métricas ECS**
- **CPU Utilization**: API Gateway (70% target), Workers (80% target)
- **Memory Utilization**: Monitoramento via CloudWatch
- **Request Count**: Via Application Load Balancer
- **Error Rate**: HTTP 5xx responses

### **Health Checks**
```bash
# API Health Check
curl -f https://your-alb-dns/health

# Celery Worker Health Check
celery -A api.gateway.tasks.scan_tasks inspect ping
```

---

## 🔐 Segurança

### **IAM Roles**
- **Task Execution Role**: Pull images from ECR, access CloudWatch
- **Task Role**: Access AWS services (EC2, S3, IAM, etc.)

### **Network Security**
- **VPC**: Private subnets para containers
- **Security Groups**: Acesso restrito entre componentes
- **ALB**: Public access apenas via HTTPS (recomendado)

### **Secrets Management**
```hcl
# AWS Secrets Manager
resource "aws_secretsmanager_secret" "api_secrets" {
  name = "guardian-agent-api-secrets"
}

# Acesso nos containers via IAM role
secrets = [
  {
    name      = "SECRET_KEY"
    valueFrom = "arn:aws:secretsmanager:...:secret:SECRET_KEY"
  }
]
```

---

## 💰 Otimização de Custos

### **ECS Fargate Spot**
```hcl
# Para workloads não críticos (Celery workers)
resource "aws_ecs_service" "celery_worker" {
  capacity_provider_strategy {
    capacity_provider = "FARGATE_SPOT"
    weight           = 100
  }
}
```

### **Auto Scaling Inteligente**
- **Scale Out**: Baseado em CPU/memória
- **Scale In**: Delayed scaling para evitar flutuações
- **Scheduled Scaling**: Para períodos de pico conhecidos

### **Reserved Capacity**
- Para workloads estáveis, considere ECS EC2 com instâncias reservadas

---

## 🛠️ Troubleshooting

### **Problemas Comuns**

#### 1. **Container não inicia**
```bash
# Verificar logs do ECS
aws ecs describe-tasks --cluster CLUSTER_NAME --tasks TASK_ARN

# Verificar CloudWatch logs
aws logs tail /ecs/guardian-agent-api-gateway --follow
```

#### 2. **Problemas de conectividade**
```bash
# Verificar security groups
aws ec2 describe-security-groups --group-ids sg-xxxxx

# Testar conectividade Redis/DocumentDB
aws ecs execute-command --cluster CLUSTER_NAME --task TASK_ARN --interactive
```

#### 3. **Performance issues**
```bash
# Monitorar métricas
aws cloudwatch get-metric-statistics \
  --namespace AWS/ECS \
  --metric-name CPUUtilization \
  --dimensions Name=ServiceName,Value=guardian-agent-api-gateway
```

### **Comandos Úteis**

```bash
# Status completo do deployment
./scripts/deploy-ecs.sh status

# Restart services
aws ecs update-service --cluster CLUSTER_NAME --service SERVICE_NAME --force-new-deployment

# Scale services
aws ecs update-service --cluster CLUSTER_NAME --service SERVICE_NAME --desired-count 5
```

---

## 📈 Escalabilidade

### **Horizontal Scaling**
- **API Gateway**: Auto scaling baseado em CPU (2-10 instâncias)
- **Celery Workers**: Auto scaling baseado em CPU (2-20 instâncias)
- **Load Balancer**: Automatic target group scaling

### **Vertical Scaling**
```hcl
# Aumentar recursos das tasks
api_gateway_cpu = 1024      # 512 -> 1024
api_gateway_memory = 2048   # 1024 -> 2048
```

### **Database Scaling**
- **DocumentDB**: Auto-scaling storage, read replicas
- **Redis**: Cluster mode para alta disponibilidade

---

## 🎯 Próximos Passos

### **Melhorias Futuras**
1. **HTTPS**: Configurar Certificate Manager + ALB HTTPS
2. **WAF**: AWS WAF para proteção adicional
3. **Multi-Region**: Deploy em múltiplas regiões
4. **Service Mesh**: AWS App Mesh para observabilidade avançada
5. **GitOps**: Integração com AWS CodePipeline/GitHub Actions

### **Monitoramento Avançado**
1. **X-Ray**: Distributed tracing
2. **Prometheus**: Custom metrics
3. **Grafana**: Dashboards visuais
4. **PagerDuty**: Alertas automáticos

---

## 📞 Suporte

Para questões sobre o deploy no ECS Fargate:

- 📧 **Email**: deveops-villeneuve@github.com
- 📖 **Documentação**: `API_README.md`
- 🐛 **Issues**: GitHub Issues do repositório

---

**Status**: ✅ **Production Ready** - Arquitetura testada e validada no AWS ECS Fargate
