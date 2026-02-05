---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_4ed01a_LOCALSTACK_GUIDE"
original_path: "Project_Documentations/03_Testing/Mocks/localstack/LOCALSTACK_GUIDE.md"
migration_date: "2026-01-31"
---

# Localstack Guide

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/localstack/LOCALSTACK_GUIDE.md`*

---

# 🌩️ LocalStack - Espelho da Nuvem AWS

> A Matrix completa para simular AWS localmente

## O que é LocalStack?

LocalStack emula serviços AWS localmente, permitindo que o Go CLI e scanners conversem com uma "AWS falsa" segura.

## Serviços Suportados

| Serviço | Porta | Uso no Guardian |
|---------|-------|-----------------|
| S3 | 4566 | Buckets, objetos |
| EC2 | 4566 | Instâncias, VPCs |
| IAM | 4566 | Users, Roles, Policies |
| Lambda | 4566 | Functions |
| KMS | 4566 | Keys |
| STS | 4566 | Assume Role |

## Instalação via Podman

```yaml
# tests/mocks/localstack/docker-compose.localstack.yml
version: "3.8"
services:
  localstack:
    image: localstack/localstack:3.0
    ports:
      - "4566:4566"
    environment:
      - SERVICES=s3,ec2,iam,lambda,kms,sts
      - DEBUG=1
      - DOCKER_HOST=unix:///var/run/docker.sock
    volumes:
      - "./init-aws.sh:/etc/localstack/init/ready.d/init-aws.sh"
      - "/var/run/docker.sock:/var/run/docker.sock"
```

## Script de Inicialização

```bash
# tests/mocks/localstack/init-aws.sh
#!/bin/bash
# Cria recursos AWS "vulneráveis" para Demo

# S3 Buckets (alguns públicos)
for i in {1..5}; do
    awslocal s3 mb s3://demo-bucket-$i
done
awslocal s3api put-bucket-acl --bucket demo-bucket-1 --acl public-read

# EC2 Instances (simuladas)
awslocal ec2 run-instances --image-id ami-12345678 --count 10

# IAM Users (over-privileged)
awslocal iam create-user --user-name demo-admin
awslocal iam attach-user-policy --user-name demo-admin \
    --policy-arn arn:aws:iam::aws:policy/AdministratorAccess

echo "✅ LocalStack inicializado com recursos Demo"
```

## Configuração do Go CLI

```bash
# Apontar Go CLI para LocalStack
export AWS_ENDPOINT_URL=http://localhost:4566
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1

# Executar scan
./guardian-cli scan --service s3 --service ec2
```

## Execução

```bash
cd tests/mocks/localstack

# Subir LocalStack
podman-compose -f docker-compose.localstack.yml up -d

# Verificar status
awslocal s3 ls
awslocal ec2 describe-instances

# Derrubar
podman-compose -f docker-compose.localstack.yml down
```

## Integração com CI/CD

```yaml
# Jenkinsfile
stage('Mock AWS Tests') {
    steps {
        sh 'podman-compose -f tests/mocks/localstack/docker-compose.localstack.yml up -d'
        sh 'sleep 10'
        sh 'AWS_ENDPOINT_URL=http://localhost:4566 ./guardian-cli scan --all'
        sh 'podman-compose -f tests/mocks/localstack/docker-compose.localstack.yml down'
    }
}
```

## Referências

- [LocalStack Docs](https://docs.localstack.cloud/)
- [awslocal CLI](https://docs.localstack.cloud/user-guide/integrations/aws-cli/)
