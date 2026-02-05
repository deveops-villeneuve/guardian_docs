---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_1172b1_COMO_ACESSAR_DADOS_GUARDIAN"
original_path: "Project_Documentations/09_Guides/COMO_ACESSAR_DADOS_GUARDIAN.md"
migration_date: "2026-01-31"
---

# Como Acessar Dados Guardian

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/COMO_ACESSAR_DADOS_GUARDIAN.md`*

---

# 🔍 COMO ACESSAR OS DADOS DO GUARDIAN AGENT

**Localização dos Dados do Scan Completo**

---

## 📍 LOCALIZAÇÃO NO MONGODB

| Propriedade | Valor |
|-------------|-------|
| **Database** | `aws_guardian` |
| **Collection** | `account_846547320482_state` |
| **Host** | `localhost:27017` |
| **Usuário** | `admin` |
| **Senha** | `guardian_enterprise_2025` |
| **URI** | `mongodb://admin:guardian_enterprise_2025@localhost:27017/` |

---

## 📊 O QUE ESTÁ SALVO

### **3 Documentos (Histórico de Scans)**

```
Documento 1: 2025-10-23 03:06:40 → 4.314 recursos (scan completo)
Documento 2: 2025-10-23 02:58:03 → 4.207 recursos
Documento 3: 2025-10-23 02:56:31 → 4.207 recursos
```

### **Estrutura de Cada Documento:**

```json
{
  "_id": ObjectId("..."),
  "timestamp": "2025-10-23 03:06:40.252000",
  "state": {
    "iam": { ... },           // 40 recursos IAM
    "kms": { ... },           // 46 chaves KMS
    "ecs": { ... },           // 23 recursos ECS
    "ecr": { ... },           // 9 repositórios ECR
    "s3": [ ... ],            // 2 buckets
    "rds": { ... },           // 2 recursos RDS
    "lambda": { ... },        // 1 função
    "dynamodb": { ... },      // 4 tabelas
    "route53": { ... },       // 6 recursos DNS
    "securityhub": { ... },   // 16 findings
    "ec2": { ... },           // 4.165 recursos (vários tipos)
    "instance_types": [ ... ], // 1023 tipos
    "addresses": [ ... ],      // Elastic IPs
    // ... mais 160 tipos de recursos EC2
  }
}
```

---

## 🐍 MÉTODO 1: Python (RECOMENDADO)

### **Acesso Básico:**

```python
from pymongo import MongoClient

# Conectar
client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

# Pegar último scan (mais recente)
doc = db["account_846547320482_state"].find_one(sort=[("timestamp", -1)])

# Acessar o estado
state = doc["state"]

# Ver timestamp do scan
print(f"Scan realizado em: {doc['timestamp']}")
```

---

### **Exemplo 1: Ver Todos os Recursos IAM**

```python
from pymongo import MongoClient

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

# Último scan
doc = db["account_846547320482_state"].find_one(sort=[("timestamp", -1)])
state = doc["state"]

# Recursos IAM
iam_data = state.get("iam", {})

if isinstance(iam_data, dict):
    print("📋 RECURSOS IAM:")
    for resource_type, items in iam_data.items():
        if isinstance(items, list):
            print(f"\n{resource_type.upper()}: {len(items)} recursos")

            # Mostrar primeiros 3
            for item in items[:3]:
                name = (item.get('UserName') or
                       item.get('RoleName') or
                       item.get('PolicyName') or
                       'N/A')
                print(f"  • {name}")

client.close()
```

**Output:**
```
📋 RECURSOS IAM:

USERS: 2 recursos
  • root
  • villeneuve

ROLES: 31 recursos
  • AWSServiceRoleForSupport
  • AWSServiceRoleForTrustedAdvisor
  • ...

POLICIES: 4 recursos
  • S3FullAccess
  • AWS_Scanner_Inventory
  • ...
```

---

### **Exemplo 2: Ver Chaves KMS Públicas (Problema Crítico)**

```python
from pymongo import MongoClient

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

doc = db["account_846547320482_state"].find_one(sort=[("timestamp", -1)])
state = doc["state"]

# Dados KMS
kms_data = state.get("kms", {})

if isinstance(kms_data, dict):
    keys = kms_data.get("keys", [])

    print("🔐 CHAVES KMS PÚBLICAS (CRÍTICO):")
    print()

    for key in keys:
        # Verificar se tem o campo que indica chave pública
        # (o campo exato depende de como foi salvo)
        key_id = key.get("KeyId", "N/A")

        # Se você quiser ver todas as chaves
        print(f"Chave: {key_id}")
        print(f"  State: {key.get('KeyState', 'N/A')}")
        print(f"  Rotation: {key.get('rotation_enabled', False)}")
        print()

client.close()
```

---

### **Exemplo 3: Ver Findings do Security Hub**

```python
from pymongo import MongoClient

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

doc = db["account_846547320482_state"].find_one(sort=[("timestamp", -1)])
state = doc["state"]

# Findings do Security Hub
securityhub_data = state.get("securityhub", {})

if isinstance(securityhub_data, dict):
    findings = securityhub_data.get("findings", [])

    print(f"🛡️  SECURITY HUB FINDINGS: {len(findings)}")
    print()

    for finding in findings[:5]:  # Primeiros 5
        title = finding.get("Title", "N/A")
        severity = finding.get("Severity", {}).get("Label", "N/A")
        compliance = finding.get("Compliance", {}).get("Status", "N/A")

        print(f"Finding: {title[:60]}...")
        print(f"  Severity: {severity}")
        print(f"  Compliance: {compliance}")
        print()

client.close()
```

---

### **Exemplo 4: Ver Buckets S3**

```python
from pymongo import MongoClient

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

doc = db["account_846547320482_state"].find_one(sort=[("timestamp", -1)])
state = doc["state"]

# Buckets S3
s3_buckets = state.get("s3", [])

print(f"🪣 BUCKETS S3: {len(s3_buckets)}")
print()

for bucket in s3_buckets:
    if isinstance(bucket, dict):
        name = bucket.get("Name", "N/A")
        creation_date = bucket.get("CreationDate", "N/A")

        print(f"Bucket: {name}")
        print(f"  Criado em: {creation_date}")
        print()

client.close()
```

---

### **Exemplo 5: Exportar Dados IAM para JSON**

```python
from pymongo import MongoClient
import json

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

doc = db["account_846547320482_state"].find_one(sort=[("timestamp", -1)])
state = doc["state"]

# Exportar IAM
iam_data = state.get("iam", {})

# Salvar em arquivo
with open("iam_resources.json", "w") as f:
    json.dump(iam_data, f, indent=2, default=str)

print("✅ Dados IAM exportados para iam_resources.json")

client.close()
```

---

## 🔍 MÉTODO 2: Mongo Shell (Linha de Comando)

### **Acessar o MongoDB:**

```bash
podman exec -it guardian-mongodb mongo aws_guardian \
  -u admin \
  -p guardian_enterprise_2025 \
  --authenticationDatabase admin
```

### **Comandos Úteis:**

```javascript
// Ver o documento mais recente
db.account_846547320482_state.find().sort({timestamp: -1}).limit(1).pretty()

// Contar documentos
db.account_846547320482_state.count()

// Ver apenas dados IAM do último scan
db.account_846547320482_state.findOne(
  {},
  {"state.iam": 1, "timestamp": 1}
).sort({timestamp: -1})

// Ver apenas dados KMS
db.account_846547320482_state.findOne(
  {},
  {"state.kms": 1, "timestamp": 1}
).sort({timestamp: -1})

// Ver tamanho do documento (em bytes)
db.account_846547320482_state.find().forEach(function(doc) {
  print("Timestamp: " + doc.timestamp);
  print("Size: " + Object.bsonsize(doc) + " bytes");
})
```

---

## 🌐 MÉTODO 3: Mongo Express (Interface Web)

### **1. Iniciar Mongo Express:**

```bash
podman-compose --profile tools up -d mongo-express

# Verificar
podman ps | grep mongo-express
```

### **2. Acessar:**

- **URL:** http://localhost:8081
- **Usuário:** `admin`
- **Senha:** `admin`

### **3. Navegar:**

1. Clique em `aws_guardian`
2. Clique em `account_846547320482_state`
3. Veja todos os documentos
4. Clique em um documento para ver os detalhes
5. Use o campo "Search" para filtrar

---

## 📊 ESTRUTURA DETALHADA POR SERVIÇO

### **1. IAM** (state.iam)
```json
{
  "users": [
    {
      "UserName": "villeneuve",
      "UserId": "...",
      "Arn": "...",
      "CreateDate": "...",
      // ... mais campos
    }
  ],
  "roles": [ ... ],
  "policies": [ ... ],
  "groups": [ ... ],
  "instance_profiles": [ ... ],
  "virtual_mfa_devices": [ ... ],
  "saml_providers": [ ... ]
}
```

### **2. KMS** (state.kms)
```json
{
  "keys": [
    {
      "KeyId": "...",
      "KeyState": "Enabled",
      "KeyManager": "CUSTOMER",
      "rotation_enabled": true,
      "compliance_score": 85,
      // ... mais campos
    }
  ],
  "aliases": [ ... ]
}
```

### **3. S3** (state.s3)
```json
[
  {
    "Name": "bucket-name",
    "CreationDate": "...",
    // ... mais campos
  }
]
```

### **4. EC2** (state)
Dados EC2 estão espalhados em múltiplas chaves:
- `instances`: Instâncias EC2
- `volumes`: Volumes EBS
- `snapshots`: Snapshots
- `security_groups`: Security Groups
- `vpcs`: VPCs
- `subnets`: Subnets
- `addresses`: Elastic IPs
- `key_pairs`: Key Pairs
- ... e mais 150+ tipos

---

## 🔄 COMPARAR SCANS (HISTÓRICO)

```python
from pymongo import MongoClient

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

# Pegar os 2 últimos scans
scans = list(db["account_846547320482_state"].find().sort("timestamp", -1).limit(2))

if len(scans) >= 2:
    scan_novo = scans[0]
    scan_antigo = scans[1]

    print(f"📊 COMPARAÇÃO DE SCANS")
    print()
    print(f"Scan Novo:   {scan_novo['timestamp']}")
    print(f"Scan Antigo: {scan_antigo['timestamp']}")
    print()

    # Comparar recursos IAM
    iam_novo = scan_novo['state'].get('iam', {})
    iam_antigo = scan_antigo['state'].get('iam', {})

    if isinstance(iam_novo, dict) and isinstance(iam_antigo, dict):
        users_novo = len(iam_novo.get('users', []))
        users_antigo = len(iam_antigo.get('users', []))

        print(f"Usuários IAM:")
        print(f"  Antes: {users_antigo}")
        print(f"  Agora: {users_novo}")
        print(f"  Diff:  {users_novo - users_antigo:+d}")

client.close()
```

---

## 🎯 QUERIES ÚTEIS

### **Encontrar Recursos Específicos:**

```python
# Encontrar usuário IAM específico
iam_users = state.get("iam", {}).get("users", [])
villeneuve = [u for u in iam_users if u.get("UserName") == "villeneuve"]

# Encontrar chaves KMS sem rotação
kms_keys = state.get("kms", {}).get("keys", [])
sem_rotacao = [k for k in kms_keys if not k.get("rotation_enabled")]

# Encontrar buckets S3
buckets = state.get("s3", [])
bucket_names = [b.get("Name") for b in buckets if isinstance(b, dict)]
```

---

## 💡 DICAS

1. **Use o scan mais recente:**
   ```python
   doc = db["account_846547320482_state"].find_one(sort=[("timestamp", -1)])
   ```

2. **Sempre feche a conexão:**
   ```python
   client.close()
   ```

3. **Trate tipos de dados:**
   - Alguns campos são `dict`
   - Outros são `list`
   - Use `isinstance()` para verificar

4. **Documentos são grandes:**
   - Cada documento pode ter 4.000+ recursos
   - Use projeções para pegar apenas o que precisa:
   ```python
   doc = db["account_846547320482_state"].find_one(
       {},
       {"state.iam": 1}
   )
   ```

---

## 📁 SCRIPT PRONTO PARA USO

Salve como `consulta_guardian.py`:

```python
#!/usr/bin/env python3
from pymongo import MongoClient
import sys

def consultar_guardian():
    client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
    db = client["aws_guardian"]

    doc = db["account_846547320482_state"].find_one(sort=[("timestamp", -1)])

    if not doc:
        print("❌ Nenhum scan encontrado!")
        return

    state = doc["state"]

    print(f"📊 GUARDIAN AGENT - Scan de {doc['timestamp']}")
    print()

    # Resumo
    services = {
        "IAM": state.get("iam", {}),
        "KMS": state.get("kms", {}),
        "S3": state.get("s3", []),
        "RDS": state.get("rds", {}),
        "ECS": state.get("ecs", {}),
        "ECR": state.get("ecr", {}),
        "Lambda": state.get("lambda", {}),
        "DynamoDB": state.get("dynamodb", {}),
        "Route53": state.get("route53", {}),
        "Security Hub": state.get("securityhub", {})
    }

    for service, data in services.items():
        if isinstance(data, dict):
            total = sum(len(v) if isinstance(v, list) else 0 for v in data.values())
        elif isinstance(data, list):
            total = len(data)
        else:
            total = 0

        if total > 0:
            print(f"{service:15s} : {total:>4} recursos")

    client.close()

if __name__ == "__main__":
    consultar_guardian()
```

Execute:
```bash
python consulta_guardian.py
```

---

**Guardian Agent Enterprise v3.5.0**
Todos os dados do scan estão em: `aws_guardian.account_846547320482_state`
