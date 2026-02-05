---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_dacc11_SECRETS_MANAGEMENT"
original_path: "Project_Documentations/04_Architecture/03_technology/SECRETS_MANAGEMENT.md"
migration_date: "2026-01-31"
---

# Secrets Management

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/SECRETS_MANAGEMENT.md`*

---

# 🔐 Secrets Management

> **Gerenciamento Seguro de Credenciais com Terraform + AWS Secrets Manager**

O Guardian Agent Enterprise nunca armazena credenciais hardcoded. Todo segredo é gerado dinamicamente e armazenado em cofres seguros.

---

## 🎯 Princípio: Zero Human Knowledge

```
┌─────────────────────────────────────────────────────────────┐
│                    SECRETS FLOW                              │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  TERRAFORM          AWS SECRETS MANAGER          APP        │
│  ─────────          ──────────────────          ───         │
│  1. Gera senha  →   2. Armazena segredo    ←   3. Lê ARN   │
│     aleatória          (JSON criptografado)       no runtime│
│                                                              │
│  Ninguém sabe a senha. Ela é gerada e usada automaticamente.│
└─────────────────────────────────────────────────────────────┘
```

---

## 📂 Estrutura Terraform Modular

```
terraform/
├── main.tf                 # Orquestrador (Root Module)
└── modules/
    ├── database/           # Cria RDS e gera senha
    │   ├── main.tf
    │   └── outputs.tf
    └── security/           # Guarda segredo na AWS
        ├── main.tf
        └── variables.tf
```

---

## 🔧 Módulo Database

### `modules/database/main.tf`

```hcl
resource "random_password" "db_pass" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "aws_db_instance" "default" {
  identifier        = "guardian-production-db"
  allocated_storage = 20
  engine            = "postgres"
  instance_class    = "db.t3.micro"
  username          = "dbadmin"
  password          = random_password.db_pass.result
  skip_final_snapshot = true
}
```

### `modules/database/outputs.tf`

```hcl
output "db_address" {
  value = aws_db_instance.default.address
}

output "db_username" {
  value = aws_db_instance.default.username
}

output "db_password" {
  value     = random_password.db_pass.result
  sensitive = true  # Impede exibição no console
}
```

---

## 🔐 Módulo Security

### `modules/security/main.tf`

```hcl
resource "aws_secretsmanager_secret" "db_credentials" {
  name        = var.secret_name
  description = "Credenciais do banco Guardian Agent"
}

resource "aws_secretsmanager_secret_version" "db_credentials_val" {
  secret_id     = aws_secretsmanager_secret.db_credentials.id
  secret_string = jsonencode({
    host     = var.db_host
    username = var.db_user
    password = var.db_pass
    engine   = "postgres"
    port     = 5432
  })
}
```

---

## 🔗 Orquestrador (main.tf)

```hcl
provider "aws" {
  region = "us-east-1"
}

module "app_db" {
  source = "./modules/database"
}

module "app_secrets" {
  source = "./modules/security"

  secret_name = "production/guardian/db-credentials"
  db_host     = module.app_db.db_address
  db_user     = module.app_db.db_username
  db_pass     = module.app_db.db_password
}
```

---

## 🐍 Consumindo Segredos (Python)

```python
import boto3
import json

def get_db_credentials():
    secret_name = "production/guardian/db-credentials"

    client = boto3.client('secretsmanager', region_name='us-east-1')
    response = client.get_secret_value(SecretId=secret_name)

    return json.loads(response['SecretString'])

# Uso
creds = get_db_credentials()
db_host = creds['host']
db_pass = creds['password']
```

---

## 🔵 Consumindo Segredos (Go)

```go
import (
    "github.com/aws/aws-sdk-go-v2/service/secretsmanager"
)

func GetDBCredentials() (*DBConfig, error) {
    secretName := "production/guardian/db-credentials"

    client := secretsmanager.NewFromConfig(cfg)
    result, err := client.GetSecretValue(ctx, &secretsmanager.GetSecretValueInput{
        SecretId: &secretName,
    })

    var config DBConfig
    json.Unmarshal([]byte(*result.SecretString), &config)
    return &config, nil
}
```

---

## ⚡ Caching de Segredos

```python
# Singleton para evitar chamadas repetidas ao Secrets Manager
_cached_credentials = None

def get_credentials_cached():
    global _cached_credentials
    if _cached_credentials is None:
        _cached_credentials = get_db_credentials()
    return _cached_credentials
```

---

## 🔄 Rotação Automática

```hcl
# Terraform marca para rotação
terraform taint random_password.db_pass
terraform apply

# Resultado:
# 1. Nova senha gerada
# 2. RDS atualizado
# 3. Secrets Manager atualizado
# 4. App pega nova senha no próximo restart
```

---

## 🔗 Referências

- `ALM_DEVSECOPS_STRATEGY.md`
- `DATAOPS_MIGRATIONS.md`

---

*Atualizado: 2026-01-02 | Release 06*
