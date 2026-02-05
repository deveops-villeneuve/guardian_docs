---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_b977ec_README"
original_path: "Project_Documentations/03_Testing/Mocks/localstack/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/localstack/README.md`*

---

# 🐳 LocalStack - Docker AWS Emulation

> *"The full weight of AWS, containerized."*

**Tipo**: Docker AWS Emulation
**Ferramenta**: LocalStack
**Código**: External (Docker container)
**Dependência**: [AI_WORK_GUIDE_MOCKS.md](../AI_WORK_GUIDE_MOCKS.md)

---

## 📊 Visão Geral

LocalStack é uma **emulação completa de AWS** rodando em Docker. Usado para testes de integração pesados que requerem comportamento real.

---

## 🏗️ Arquitetura

```
LocalStack Container
┌────────────────────────────────────┐
│  ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐  │
│  │ S3  │ │ EC2 │ │ IAM │ │ STS │  │
│  └──┬──┘ └──┬──┘ └──┬──┘ └──┬──┘  │
│     └───────┴───────┴───────┘     │
│              Port 4566            │
└────────────────────────────────────┘
                 │
                 ▼
         Python/Go Scanners
```

---

## 💿 Instalação

### Docker Compose (Recomendado)

```yaml
# docker-compose.localstack.yml
version: '3.8'
services:
  localstack:
    image: localstack/localstack:latest
    ports:
      - "4566:4566"
    environment:
      - SERVICES=s3,ec2,iam,sts,lambda,dynamodb
      - DEBUG=1
    volumes:
      - ./localstack-data:/var/lib/localstack
```

### Docker Run

```bash
docker run -d --name localstack \
  -p 4566:4566 \
  -e SERVICES=s3,ec2,iam \
  localstack/localstack
```

---

## 📂 Estrutura

```
localstack/
├── README.md                    # Este arquivo
└── LOCALSTACK_GUIDE.md          # Guia detalhado
```

---

## 📄 Documentos

| Arquivo | Descrição |
|---------|-----------|
| [LOCALSTACK_GUIDE.md](./LOCALSTACK_GUIDE.md) | Setup e uso detalhado |

---

## 🚀 Como Usar

### 1. Iniciar LocalStack

```bash
docker-compose -f docker-compose.localstack.yml up -d
```

### 2. Configurar boto3

```python
import boto3

s3 = boto3.client(
    's3',
    endpoint_url='http://localhost:4566',
    aws_access_key_id='test',
    aws_secret_access_key='test',
    region_name='us-east-1'
)

# Criar bucket
s3.create_bucket(Bucket='test-bucket')
```

### 3. Rodar Testes

```bash
# Com LocalStack rodando
pytest tests/e2e/ -v --localstack
```

---

## 🧬 Diferença: LocalStack vs Osiris

| Característica | LocalStack | Osiris |
|----------------|------------|--------|
| **Peso** | Pesado (Docker) | Leve (In-Memory) |
| **Fidelidade** | Alta (AWS-like) | Média (Schema-based) |
| **Setup** | docker-compose up | Zero (built-in) |
| **Use Case** | E2E Full | Unit/Integration |
| **State** | Persistente | Ephemeral |

---

## ⚠️ Quando Usar

| Cenário | LocalStack | Osiris |
|---------|------------|--------|
| Unit Tests | ❌ | ✅ |
| Integration Tests | ⚠️ | ✅ |
| E2E Full Flow | ✅ | ⚠️ |
| CI/CD Pipeline | ⚠️ (heavy) | ✅ (light) |

---

## 🧪 Testes

```bash
# Verificar LocalStack está rodando
curl http://localhost:4566/_localstack/health

# Rodar E2E
LOCALSTACK_URL=http://localhost:4566 pytest tests/e2e/ -v
```

---

## 📈 Métricas

| Métrica | Valor |
|---------|-------|
| Services Disponíveis | 80+ |
| Container Size | ~1GB |
| Startup Time | ~30s |
| Memory Usage | ~500MB |

---

## 🔗 Referências Cruzadas (Testes que usam LocalStack)

| Pasta de Testes | Tipo | Descrição |
|-----------------|------|-----------|
| [02_e2e/](../../02_e2e/) | E2E | Full AWS E2E tests |
| [01_integration/](../../01_integration/) | Integration | Heavy integration |

### Cenários de Uso

| Cenário | Pasta |
|---------|-------|
| Full scan with real-like AWS | `02_e2e/` |
| S3/DynamoDB integration | `01_integration/` |
| Data persistence tests | `02_e2e/` |

---

## 🔗 Referências

- [LocalStack Documentation](https://docs.localstack.cloud/)
- [AWS CLI with LocalStack](https://docs.localstack.cloud/user-guide/integrations/aws-cli/)

---

> Última atualização: December 28, 2025
