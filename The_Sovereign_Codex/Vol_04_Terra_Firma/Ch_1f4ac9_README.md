---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_1f4ac9_README"
original_path: "infrastructure/aws/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `infrastructure/aws/README.md`*

---

# Guardian Agent - Complete AWS ECS Fargate Implementation

## ✅ Complete Infrastructure Ready

### What's Included

**Terraform Modules (4)**:

- VPC (Multi-AZ with NAT gateways, 3 subnet tiers)
- ECS Cluster (Container Insights, CloudWatch Logs)
- ECR (13 repositories with lifecycle policies)
- ALB (Application Load Balancer with health checks)

**Task Definitions (6)**:

- `api-core.json` - API Gateway + Core + MCP + Bot (4 containers)
- `workers.json` - Celery + Flower (2 containers)
- `finops-remediation.json` - Finance + Remediation (2 containers)
- `ai-services.json` - AI Anomaly + Compliance (2 containers)
- `scanners.json` - Infrastructure + Security + Specialized scanners (3 containers)
- `data-layer.json` - Redis + MongoDB with EFS volumes (2 containers)

**Deployment Scripts (3)**:

- `push-to-ecr.sh` - Push all 13 images to ECR
- `deploy-services.sh` - Deploy all 6 ECS services
- `deploy-all.sh` - Complete end-to-end deployment

---

## 🚀 Quick Deployment

### Option 1: Automated (Recommended)

```bash
cd infrastructure/aws
./scripts/deploy-all.sh
```

This will:

1. Initialize Terraform
2. Create AWS infrastructure (VPC, ECS, ECR, ALB)
3. Push all images to ECR
4. Deploy all 6 services to ECS Fargate

### Option 2: Manual Steps

#### Step 1: Create Infrastructure

```bash
cd infrastructure/aws/environments/dev
terraform init
terraform plan
terraform apply
```

#### Step 2: Push Images to ECR

```bash
export AWS_REGION=us-east-1
export ENVIRONMENT=dev
./infrastructure/aws/scripts/push-to-ecr.sh
```

#### Step 3: Deploy Services

```bash
./infrastructure/aws/scripts/deploy-services.sh
```

---

## 📊 Architecture Overview

### Task Definitions by Affinity

| Task Definition | Containers | vCPU | Memory | Tasks/AZ |
|-----------------|------------|------|--------|----------|
| data-layer | Redis, MongoDB | 1 | 2 GB | 1 |
| api-core | API, Core, MCP, Bot | 2 | 4 GB | 2 |
| workers | Celery, Flower | 1 | 2 GB | 2 |
| finops-remediation | Finance, Remediation | 1 | 2 GB | 1 |
| ai-services | Anomaly, Compliance | 2 | 4 GB | 1 |
| scanners | 3 scanner types | 2 | 4 GB | 1 |

**Total per AZ**: 9 vCPU, 18 GB RAM
**Total (2 AZs)**: 18 vCPU, 36 GB RAM

---

## 💰 Cost Estimate

### Fargate Costs (us-east-1)

- **vCPU**: 18 × $0.04048/hr × 730hrs = $532/month
- **Memory**: 36GB × $0.004445/GB/hr × 730hrs = $117/month

### Additional Services

- **ALB**: ~$25/month
- **NAT Gateways** (2): ~$64/month
- **CloudWatch Logs**: ~$10/month
- **ECR Storage**: ~$5/month
- **Data Transfer**: ~$20/month

**Total Estimated Cost**: **~$773/month** (full deployment, 2 AZs)

### Cost Optimization

- Use spot instances: Save 70%
- Reduce to 1 AZ (dev): Save 50%
- Use managed services (ElastiCache, DocumentDB): +$170/mo but more robust

---

## 🔧 Configuration

### Environment Variables

All task definitions use environment variables for configuration:

- `REDIS_URL`: Redis connection string (Service Discovery)
- `MONGO_URI`: MongoDB connection string (Service Discovery)
- `ENVIRONMENT`: Deployment environment (dev/prod)

### Secrets Management

Sensitive values stored in AWS Secrets Manager:

- `guardian/api/secret-key`: API secret key
- `guardian/mongodb/credentials`: MongoDB credentials (if using managed)

Create secrets:

```bash
aws secretsmanager create-secret \
  --name guardian/api/secret-key \
  --secret-string "your-secret-key-here"
```

---

## 📡 Service Discovery

Uses AWS Cloud Map automatically via ECS:

- `guardian-redis.guardian.local:6379`
- `guardian-mongodb.guardian.local:27017`
- `api.guardian.local:8000`

---

## 🔍 Monitoring

### CloudWatch Log Groups

```
/ecs/guardian-dev-api-core
/ecs/guardian-dev-workers
/ecs/guardian-dev-finops-remediation
/ecs/guardian-dev-ai-services
/ecs/guardian-dev-scanners
/ecs/guardian-dev-data-layer
```

### View Logs

```bash
aws logs tail /ecs/guardian-dev-api-core --follow
```

### Metrics

- CPU Utilization
- Memory Utilization
- Request Count (ALB)
- Target Response Time

---

## 🔄 Updates & Rollbacks

### Update a Service

```bash
# Rebuild image
podman build -f infrastructure/podman/Containerfile.api -t guardian-api:local .

# Push to ECR
./infrastructure/aws/scripts/push-to-ecr.sh

# Force new deployment
aws ecs update-service \
  --cluster guardian-agent-dev \
  --service api-core \
  --force-new-deployment
```

### Rollback

```bash
aws ecs update-service \
  --cluster guardian-agent-dev \
  --service api-core \
  --task-definition guardian-api-core:1  # Previous version
```

---

## 🧹 Cleanup

### Destroy All Resources

```bash
# Stop all ECS services
aws ecs list-services --cluster guardian-agent-dev \
  --query 'serviceArns' --output text | \
  xargs -I {} aws ecs delete-service --cluster guardian-agent-dev --service {} --force

# Destroy infrastructure
cd infrastructure/aws/environments/dev
terraform destroy
```

---

## 🔐 Security Best Practices

1. **IAM Roles**: Use task-specific IAM roles (least privilege)
2. **Secrets**: Never hardcode secrets, use Secrets Manager
3. **Network**: Use private subnets for all tasks
4. **SSL**: Configure ACM certificate for HTTPS
5. **Security Groups**: Restrict inbound to ALB only

---

## 📚 Next Steps

1. **DNS**: Configure Route53 domain pointing to ALB
2. **SSL**: Request ACM certificate and add HTTPS listener
3. **Auto-Scaling**: Configure target tracking policies
4. **Alarms**: Set up CloudWatch alarms for monitoring
5. **CI/CD**: Integrate with GitHub Actions or CodePipeline

---

## 🆘 Troubleshooting

### Service Won't Start

```bash
# Check service events
aws ecs describe-services --cluster guardian-agent-dev --services api-core

# Check task logs
aws logs tail /ecs/guardian-dev-api-core --follow
```

### Can't Pull Images

- Check ECR repository permissions
- Verify task execution role has `ecr:GetAuthorizationToken`

### Health Checks Failing

- Verify `/health` endpoint responds
- Check security group allows traffic from ALB

---

**Version**: 4.0.0-microservices
**Last Updated**: 2025-12-30
**Status**: ✅ Production Ready
