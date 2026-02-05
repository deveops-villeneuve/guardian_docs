# 🗄️ MongoDB Schema - Guardian Agent Enterprise

> **Versão**: 6.0 | **Data**: 2026-02-04 | **Status**: ✅ Documentado | **Issue**: #413

---

## 📋 Visão Geral

O Guardian Agent Enterprise utiliza MongoDB como banco de dados principal para persistência de estado, findings de segurança, e metadados de compliance.

```text
┌─────────────────────────────────────────────────────────────────────┐
│                    MongoDB Architecture                              │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│   ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐ │
│   │  Account State  │    │    Schemas      │    │   Findings      │ │
│   │  Collections    │    │   (aws_*)       │    │   & Scans       │ │
│   └────────┬────────┘    └────────┬────────┘    └────────┬────────┘ │
│            │                      │                      │          │
│            └──────────────────────┼──────────────────────┘          │
│                                   ▼                                  │
│   ┌─────────────────────────────────────────────────────────────┐   │
│   │                    guardian_agent (Database)                 │   │
│   └─────────────────────────────────────────────────────────────┘   │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 🔧 Conexão

```python
# Padrão de Conexão
MONGO_URI = os.getenv("MONGO_URI", "mongodb://guardian_admin:guardian_secret_2024@localhost:27017/guardian_db?authSource=admin")
DATABASE = "guardian_db"
```

| Ambiente | URI |
|----------|-----|
| Development | `mongodb://localhost:27017` |
| Staging | `mongodb://guardian_admin:guardian_secret_2024@192.168.1.11:27017/guardian_db?authSource=admin&directConnection=true` |
| Production | Via Vault (`secret/guardian/mongodb`) |

---

## 📊 Collections

### 1. Account State Collections

#### `account_{account_id}_state`

Armazena o estado completo de uma conta AWS por timestamp.

```javascript
{
  "_id": ObjectId("..."),
  "timestamp": ISODate("2026-01-31T17:00:00Z"),
  "state": {
    "ec2": {
      "instances": [
        {
          "InstanceId": "i-1234567890abcdef0",
          "InstanceType": "t3.micro",
          "State": "running",
          "Region": "us-east-1",
          "ComplianceScore": 85,
          "SecurityRisk": "MEDIUM"
        }
      ],
      "security_groups": [...]
    },
    "s3": {
      "buckets": [
        {
          "Name": "my-bucket",
          "CreationDate": "2025-01-01",
          "ComplianceScore": 92,
          "SecurityIssues": "LOW"
        }
      ]
    },
    "rds": {
      "db_instances": [...]
    },
    "iam": {
      "users": [...],
      "roles": [...]
    }
  }
}
```

**Índices:**

- `timestamp: -1` (DESCENDING)
- `state.ec2.instances.ComplianceScore: 1, timestamp: -1`
- `state.ec2.instances.SecurityRisk: hashed, timestamp: -1`
- `state.ec2.instances.InstanceId: hashed, timestamp: -1`
- `state.ec2.instances.Region: 1, timestamp: -1`

---

#### `account_{account_id}_state_categorized`

Estado organizado por categorias AWS Console.

```javascript
{
  "_id": ObjectId("..."),
  "timestamp": ISODate("2026-01-31T17:00:00Z"),
  "account_id": "123456789012",
  "state_categorized": {
    "compute": {
      "ec2": { "instances": [...] },
      "lambda": { "functions": [...] }
    },
    "storage": {
      "s3": { "buckets": [...] }
    },
    "database": {
      "rds": { "db_instances": [...] }
    },
    "security": {
      "iam": { "users": [...], "roles": [...] }
    },
    "metadata": {
      "reorganized_at": ISODate("..."),
      "total_resources": 150,
      "categories_count": 8,
      "structure_version": "1.0"
    }
  }
}
```

---

### 1.5 Inventory Collections (AS-IS Model) 🆕

> Sistema de inventário que representa o estado AS-IS (atual) da conta AWS.
> Usa Redis L1 cache + MongoDB L2 para persistência.

#### `inventory_state`

Estado completo AS-IS da conta AWS com versionamento.

```javascript
{
  "_id": ObjectId("..."),
  "account_id": "123456789012",
  "provider": "aws",
  "snapshot_at": ISODate("2026-02-04T19:30:00Z"),
  "version": 42,
  "resources": {
    "ec2": {
      "instances": [...],
      "volumes": [...],
      "security_groups": [...]
    },
    "s3": {
      "buckets": [...]
    },
    "rds": {
      "instances": [...],
      "clusters": [...]
    }
  },
  "total_resources": 5847,
  "hash": "sha256:abc123..."
}
```

**Índices:**

- `account_id: 1, version: -1` (último estado)
- `snapshot_at: -1` (histórico)

---

#### `inventory_drift`

Log de mudanças (delta) entre snapshots.

```javascript
{
  "_id": ObjectId("..."),
  "account_id": "123456789012",
  "detected_at": ISODate("2026-02-04T19:32:00Z"),
  "from_version": 41,
  "to_version": 42,
  "changes": {
    "added": [{"service": "ec2", "resource_type": "instances", "resource_id": "i-new123"}],
    "removed": [{"service": "ec2", "resource_type": "instances", "resource_id": "i-old456"}],
    "modified": [{
      "service": "ec2",
      "resource_type": "instances",
      "resource_id": "i-existing789",
      "field": "State",
      "old_value": "stopped",
      "new_value": "running"
    }]
  },
  "summary": {"total_added": 1, "total_removed": 1, "total_modified": 1}
}
```

**Índices:**

- `account_id: 1, detected_at: -1`
- `from_version: 1, to_version: 1`

---

#### `inventory_jobs`

Tracking de jobs de discovery.

```javascript
{
  "_id": ObjectId("..."),
  "job_id": "inv-abc123def456",
  "account_id": "123456789012",
  "provider": "aws",
  "services": ["ec2", "s3", "rds"],
  "regions": ["us-east-1"],
  "status": "COMPLETED",
  "created_at": ISODate("..."),
  "finished_at": ISODate("..."),
  "resource_count": 150
}
```

---

### 2. AWS Schemas Collection

#### `aws_schemas`

Cache de schemas extraídos do botocore (Horus Protocol).

```javascript
{
  "_id": ObjectId("..."),
  "service": "ec2",
  "resource": "DescribeInstances",
  "schema": {
    "input": {...},
    "output": {...}
  },
  "updated_at": ISODate("2026-01-31T17:00:00Z")
}
```

**Índices:**

- `service: hashed`
- `resource: 1`

---

### 3. Findings Collections

#### `findings`

Armazena findings de segurança identificados pelos scanners.

```javascript
{
  "_id": ObjectId("..."),
  "finding_id": "GUARD-2026-001234",
  "account_id": "123456789012",
  "resource_type": "ec2:instance",
  "resource_id": "i-1234567890abcdef0",
  "severity": "HIGH",
  "title": "Instance with public IP",
  "description": "EC2 instance has public IP without proper security group",
  "compliance_frameworks": ["CIS", "NIST"],
  "remediation": {
    "automatic": true,
    "steps": ["Remove public IP", "Configure private subnet"]
  },
  "created_at": ISODate("2026-01-31T17:00:00Z"),
  "status": "OPEN"
}
```

**Índices:**

- `account_id: 1, created_at: -1`
- `severity: 1`
- `status: 1`
- `resource_type: hashed`

---

#### `scans`

Histórico de scans executados.

```javascript
{
  "_id": ObjectId("..."),
  "scan_id": "scan-uuid-1234",
  "account_id": "123456789012",
  "scan_type": "full",
  "status": "completed",
  "started_at": ISODate("2026-01-31T17:00:00Z"),
  "completed_at": ISODate("2026-01-31T17:05:00Z"),
  "duration_seconds": 300,
  "findings_count": {
    "critical": 2,
    "high": 5,
    "medium": 12,
    "low": 25
  },
  "regions_scanned": ["us-east-1", "us-west-2"]
}
```

---

### 4. Threat Intel Collections

#### `cve_cache`

Cache de informações de CVEs.

```javascript
{
  "_id": ObjectId("..."),
  "cve_id": "CVE-2024-12345",
  "description": "...",
  "cvss_score": 8.5,
  "severity": "HIGH",
  "affected_products": [...],
  "fetched_at": ISODate("..."),
  "ttl": ISODate("...")  // Expira em 24h
}
```

---

#### `kev_entries`

CISA Known Exploited Vulnerabilities.

```javascript
{
  "_id": ObjectId("..."),
  "cve_id": "CVE-2024-12345",
  "vendor_project": "Apache",
  "product": "Log4j",
  "vulnerability_name": "Log4Shell",
  "date_added": ISODate("2024-12-10"),
  "short_description": "...",
  "required_action": "Apply updates",
  "due_date": ISODate("2024-12-24"),
  "known_ransomware_campaign_use": true
}
```

---

### 5. Audit Collections

#### `audit_logs`

Logs de auditoria para compliance.

```javascript
{
  "_id": ObjectId("..."),
  "timestamp": ISODate("2026-01-31T17:00:00Z"),
  "user_id": "villeneuve@guardian.ai",
  "action": "scan:start",
  "resource_type": "account",
  "resource_id": "123456789012",
  "ip_address": "192.168.1.100",
  "user_agent": "Guardian-CLI/1.0",
  "result": "success"
}
```

---

## 📈 Índices Estratégicos

### Performance Indexes

| Collection | Index | Type | Propósito |
|------------|-------|------|-----------|
| `account_*_state` | `timestamp` | DESCENDING | Query por data |
| `account_*_state` | `ComplianceScore, timestamp` | Composite | Filtro compliance |
| `account_*_state` | `SecurityRisk, timestamp` | Hashed+Date | Filtro risco |
| `aws_schemas` | `service` | HASHED | Lookup rápido |
| `findings` | `account_id, created_at` | Composite | Histórico por conta |

### TTL Indexes

| Collection | Campo | TTL | Propósito |
|------------|-------|-----|-----------|
| `cve_cache` | `ttl` | - | ExpireAfterSeconds |
| `audit_logs` | `timestamp` | 90 dias | Retenção compliance |

---

## 🔄 Dual-Write Strategy

O sistema usa estratégia Dual-Write para compatibilidade:

```text
Scanner → MongoManager.save_account_state()
               │
               ├── account_{id}_state           (Estrutura Original)
               │
               └── account_{id}_state_categorized  (Nova Estrutura)
```

**Benefícios:**

- Compatibilidade com código legado
- Nova estrutura para features avançadas
- Migração gradual sem downtime

---

## 🛡️ Repository Pattern

### Arquitetura

```text
MongoRepository (Main)
    │
    ├── RepositoryCore      ← Conexão base
    ├── IndexMixin          ← Gerenciamento de índices
    ├── ComplianceMixin     ← Queries de compliance
    ├── SecurityMixin       ← Queries de segurança
    ├── HistoryMixin        ← Histórico e auditoria
    └── StatsMixin          ← Agregações estatísticas
```

### Uso

```python
from guardian_agent.db.repository import MongoRepository

repo = MongoRepository(mongo_uri, "guardian_agent")

# Compliance queries
low_compliance = repo.get_low_compliance_resources("123456789012", threshold=70)
summary = repo.get_compliance_summary("123456789012")

# Security queries
critical = repo.get_security_risks_by_type("123456789012", "CRITICAL")
```

---

## 📁 Arquivos de Implementação

| Arquivo | Função |
|---------|--------|
| `db_manager/mongo_manager.py` | MongoManager base (239 linhas) |
| `db/repository/repository.py` | MongoRepository aggregator |
| `db/repository/core.py` | RepositoryCore base class |
| `db/repository/indexes.py` | IndexMixin (110 linhas) |
| `db/repository/compliance.py` | ComplianceMixin (129 linhas) |
| `db/repository/security.py` | SecurityMixin (42 linhas) |
| `db/repository/history.py` | HistoryMixin |
| `db/repository/stats.py` | StatsMixin |

---

## ✅ Checklist de Compliance

- [x] Schemas documentados
- [x] Índices definidos
- [x] Repository Pattern implementado
- [x] Dual-Write strategy
- [x] TTL para dados temporários
- [x] Audit logs

---

## 🏆 MongoDB Best Practices 2024/2025

> **Baseado em:** MongoDB 8.0 e melhores práticas enterprise.

### 1. Performance & Scalability

| Prática | Status | Descrição |
|---------|--------|-----------|
| **Indexação Estratégica** | ✅ | Índices compostos para queries frequentes |
| **Evitar Over-indexing** | ✅ | Máximo 10 índices por collection |
| **Sharding Ready** | ⚠️ | Preparar shard key se > 1TB |
| **Replica Sets** | ⏳ | Considerar para HA em produção |
| **Read Preference** | ✅ | `primaryPreferred` para reads |

### 2. Security Best Practices

| Prática | Status | Implementação |
|---------|--------|---------------|
| **RBAC (Role-Based Access)** | ✅ | User `guardian_admin` |
| **Authentication Enabled** | ✅ | SCRAM-SHA-256 |
| **Network Security** | ✅ | Bind IP restrito |
| **Encryption at Rest** | ⚠️ | Considerar para produção |
| **TLS/SSL** | ⏳ | Habilitar em produção |
| **Audit Logging** | ✅ | Collection `audit_logs` |

### 3. Schema Design Patterns

```text
✅ Embedding (1:1, 1:Few)     → Ex: Finding com Remediation
✅ Referencing (1:Many)       → Ex: Account → Findings  
✅ Bucket Pattern             → Ex: Métricas por hora
✅ Polymorphic Pattern        → Ex: Resources (EC2, S3, RDS)
```

### 4. Connection String (Produção)

```python
# Best Practice: Connection Pooling
MONGO_URI = (
    "mongodb://guardian_admin:guardian_secret_2024@"
    "192.168.1.11:27017/guardian_db"
    "?authSource=admin"
    "&directConnection=true"
    "&maxPoolSize=50"
    "&minPoolSize=10"
    "&serverSelectionTimeoutMS=5000"
    "&connectTimeoutMS=10000"
)
```

### 5. Monitoring Checklist

```bash
# Commands de monitoramento
db.serverStatus()                    # Status geral
db.currentOp()                       # Operações ativas
db.collection.stats()                # Stats da collection
db.collection.getIndexes()           # Listar índices
db.collection.explain("executionStats").find({...})  # Query plan
```

---

**G.'.A.'.D.'.U.** | Rule 24

*Ref: Issue #413 | 2026-02-04 - Updated with MongoDB 8.0 Best Practices*
