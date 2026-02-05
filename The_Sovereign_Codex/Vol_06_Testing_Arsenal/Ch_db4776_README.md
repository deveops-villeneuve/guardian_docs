---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_db4776_README"
original_path: "Project_Documentations/03_Testing/00_unit/src/guardian_agent/scanner/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/src/guardian_agent/scanner/README.md`*

---

# 🔍 Scanner - Unit Tests

> Caminho: `tests/unit/src/guardian_agent/scanner/`

## 📊 Categorias de Scanners

O Guardian Agent possui scanners para **32+ categorias** de serviços AWS.

| Categoria | Scanners | Testes |
|-----------|----------|--------|
| **analytics** | Athena, Glue, Kafka, Kinesis | 30+ |
| **app_integration** | EventBridge, SQS, SNS, StepFunctions | 28+ |
| **blockchain** | Managed Blockchain | 8+ |
| **business_apps** | Alexa, Chime, WorkMail | 22+ |
| **compute** | EC2, Lambda, ECS, EKS | 50+ |
| **containers** | ECR, EKS | 7+ |
| **database** | RDS, DynamoDB, ElastiCache | 30+ |
| **developer_tools** | CodeBuild, CodePipeline, XRay | 50+ |
| **end_user_computing** | WorkSpaces, AppStream | 6+ |
| **financial** | Billing, Cost Explorer, Budgets | 7+ |
| **game_tech** | GameLift | 7+ |
| **gen_ai** | Bedrock, Q | 8+ |
| **iot** | IoT Core, Greengrass, SiteWise | 19+ |
| **machine_learning** | SageMaker, Comprehend, Rekognition | 70+ |
| **management** | CloudWatch, Config, CloudTrail, SSM | 130+ |
| **media** | MediaConvert, MediaLive | 20+ |
| **migration** | DMS, SMS, MGN | 18+ |
| **mobile** | Amplify, Device Farm | 8+ |
| **network** | VPC, Route53, CloudFront, DirectConnect | 23+ |
| **security** | IAM, KMS, GuardDuty, WAF, Shield | 45+ |
| **storage** | S3, EBS, EFS, Glacier | 30+ |
| **resilience** | DRS, FIS | 5+ |
| **supply_chain** | Supply Chain | 6+ |

---

## 📂 Estrutura Detalhada

### Analytics (`analytics/`)

| Arquivo | Serviço |
|---------|---------|
| `test_athena_scanner.py` | Amazon Athena |
| `test_glue_scanner.py` | AWS Glue |
| `test_gluedatabrew_scanner.py` | Glue DataBrew |
| `test_kafka_scanner.py` | Amazon MSK |
| `test_kinesis_scanner.py` | Kinesis Data Streams |
| `test_elasticsearchservice_scanner.py` | OpenSearch |
| `test_datapipeline_scanner.py` | Data Pipeline |
| `test_dataexchange_scanner.py` | Data Exchange |
| `test_cleanroomsml_scanner.py` | Clean Rooms ML |
| `test_cleanroomsservice_scanner.py` | Clean Rooms Service |

### Compute (`compute/`)

| Arquivo | Serviço |
|---------|---------|
| `test_ec2_scanner.py` | EC2 Instances |
| `test_autoscaling_scanner.py` | Auto Scaling |
| `test_fargate_scanner.py` | Fargate |
| `test_lambda_scanner.py` | Lambda Functions |

### Database (`database/`)

| Arquivo | Serviço |
|---------|---------|
| `test_rds_scanner.py` | RDS |
| `test_dynamodb_scanner.py` | DynamoDB |
| `test_elasticache_scanner.py` | ElastiCache |

### Developer Tools (`developer_tools/`)

| Arquivo | Serviço |
|---------|---------|
| `test_codebuild_scanner.py` | CodeBuild |
| `test_codepipeline_scanner.py` | CodePipeline |

### Gen AI (`gen_ai/`)

| Arquivo | Serviço |
|---------|---------|
| `test_bedrock_scanner.py` | Amazon Bedrock |
| `test_sagemaker_scanner.py` | SageMaker |

### Management (`management/`)

| Arquivo | Serviço |
|---------|---------|
| `test_cloudwatch_scanner.py` | CloudWatch |
| `test_config_scanner.py` | AWS Config |
| `test_ssm_scanner.py` | Systems Manager |
| `test_ops_scanner.py` | OpsWorks |

### Network (`network/`)

| Arquivo | Serviço |
|---------|---------|
| `test_vpc_scanner.py` | VPC |
| `test_route53_scanner.py` | Route 53 |
| `test_elb_scanner.py` | ELB |
| `test_cloudfront_scanner.py` | CloudFront |

### Security (`security/`)

| Arquivo | Serviço |
|---------|---------|
| `test_iam_scanner.py` | IAM |
| `test_kms_scanner.py` | KMS |
| `test_guardduty_scanner.py` | GuardDuty |
| `test_secretsmanager_scanner.py` | Secrets Manager |
| `test_acm_scanner.py` | ACM |
| `test_waf_scanner.py` | WAF |

### Storage (`storage/`)

| Arquivo | Serviço |
|---------|---------|
| `test_s3_scanner.py` | S3 |
| `test_ebs_scanner.py` | EBS |
| `test_efs_scanner.py` | EFS |
| `test_fsx_scanner.py` | FSx |
| `test_storage_gateway_scanner.py` | Storage Gateway |

---

## 🧪 Executar

```bash
# Todos os scanners
pytest tests/unit/src/guardian_agent/scanner/ -v

# Por categoria
pytest tests/unit/src/guardian_agent/scanner/compute/ -v
pytest tests/unit/src/guardian_agent/scanner/security/ -v
```

---

## 📈 Métricas

- **Total**: 398+ arquivos de teste
- **Cobertura**: ~80%
- **Target**: 85%
