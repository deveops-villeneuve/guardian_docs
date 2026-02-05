---
codex: Guardian Agent Enterprise
volume: "Vol_02_Neural_Core"
volume_title: "A Mente da Máquina"
chapter_id: "Ch_69aae5_DATA_MODELS"
original_path: "Project_Documentations/04_Architecture/02_data/DATA_MODELS.md"
migration_date: "2026-01-31"
---

# Data Models

> *From 📗 A Mente da Máquina | Source: `Project_Documentations/04_Architecture/02_data/DATA_MODELS.md`*

---

# 📊 Data Models Completo - Guardian Agent

> Estrutura de dados detalhada para MongoDB, Redis e Postgres

## Altar Tripartite (Databases)

| Database        | Uso             | Porta | Versão |
| --------------- | --------------- | ----- | ------ |
| **MongoDB 4.4** | Dados primários | 27017 | 4.4+   |
| **Redis**       | Cache, sessões  | 6379  | 6.0+   |
| **Postgres**    | Auditoria       | 5432  | 13+    |

---

## MongoDB Collections

### `users`

```javascript
{
  "_id": ObjectId,
  "user_id": UUID,                    // Identificador único
  "email": String,                    // Email (unique)
  "name": String,                     // Nome completo
  "role": "admin" | "analyst" | "viewer",
  "tier": "demo" | "pro" | "enterprise",
  "entitlements": [                   // Feature flags
    "sandbox_access",
    "cloud_access",
    "oracle_view",
    "remediation",
    "multi_account"
  ],
  "organization_id": UUID,            // Organização (Enterprise)
  "mfa_enabled": Boolean,
  "certificate_serial": String,       // mTLS cert serial (Enterprise)
  "created_at": ISODate,
  "updated_at": ISODate,
  "last_login": ISODate,
  "login_count": Number,
  "preferences": {
    "theme": "dark" | "light",
    "notifications": Boolean,
    "default_regions": [String]
  }
}
// Índices: email (unique), organization_id, tier
```

### `scans`

```javascript
{
  "_id": ObjectId,
  "job_id": UUID,                     // Identificador do job
  "user_id": UUID,                    // Quem iniciou
  "account_id": String,               // AWS Account ID
  "status": "PENDING" | "RUNNING" | "COMPLETED" | "FAILED" | "CANCELLED",
  "scan_type": "full_discovery" | "quick_scan" | "compliance_check",
  "services_requested": [String],     // Serviços solicitados
  "services_scanned": [String],       // Serviços efetivamente scaneados
  "regions": [String],                // Regiões AWS
  "compliance_framework": "cis" | "soc2" | "pci-dss" | "hipaa",
  "priority": "low" | "normal" | "high",
  "started_at": ISODate,
  "completed_at": ISODate,
  "duration_seconds": Number,
  "progress": {
    "current_service": String,
    "current_region": String,
    "percentage": Number,
    "resources_scanned": Number
  },
  "summary": {
    "total_resources": Number,
    "findings_count": Number,
    "critical_count": Number,
    "high_count": Number,
    "medium_count": Number,
    "low_count": Number,
    "compliance_score": Number        // 0-100
  },
  "performance": {
    "scan_rate": Number,              // recursos/segundo
    "peak_memory_mb": Number,
    "api_calls": Number
  },
  "error_message": String,            // Se falhou
  "execution_logs": String            // Logs resumidos
}
// Índices: job_id (unique), user_id, account_id, status, started_at
```

### `findings`

```javascript
{
  "_id": ObjectId,
  "finding_id": String,               // finding-<uuid8>
  "job_id": UUID,                     // Scan que gerou
  "account_id": String,               // AWS Account
  "service": String,                  // ec2, s3, iam, etc
  "resource_id": String,              // i-xxx, arn:aws:...
  "resource_type": String,            // Instance, Bucket, User
  "resource_arn": String,             // ARN completo
  "region": String,                   // us-east-1
  "severity": "CRITICAL" | "HIGH" | "MEDIUM" | "LOW",
  "severity_score": Number,           // 0-10
  "title": String,                    // Título curto
  "description": String,              // Descrição detalhada
  "impact": String,                   // Impacto potencial
  "remediation": String,              // Como corrigir
  "compliance_frameworks": [String],  // ["CIS", "SOC2"]
  "cis_control": String,              // CIS 2.1.1
  "security_issues": [{
    "type": String,
    "description": String,
    "evidence": Object
  }],
  "intelligence": {
    "risk_prediction": String,
    "attack_vectors": [String],
    "related_findings": [String]
  },
  "tags": Object,                     // Tags do recurso
  "detected_at": ISODate,
  "status": "OPEN" | "RESOLVED" | "SUPPRESSED" | "FALSE_POSITIVE",
  "resolved_at": ISODate,
  "resolved_by": UUID,
  "suppression_reason": String
}
// Índices: finding_id (unique), job_id, account_id, service, severity, status
```

### `resources`

```javascript
{
  "_id": ObjectId,
  "resource_id": String,              // Identificador único
  "arn": String,                      // ARN AWS completo
  "service": String,                  // Serviço AWS
  "resource_type": String,            // Tipo específico
  "account_id": String,               // AWS Account
  "region": String,                   // Região
  "name": String,                     // Nome/Tag
  "tags": Object,                     // Todas as tags
  "configuration": Object,            // Config específica do recurso
  "metadata": {
    "creation_date": ISODate,
    "owner": String,
    "environment": String
  },
  "compliance_status": {
    "cis": "COMPLIANT" | "NON_COMPLIANT" | "NOT_APPLICABLE",
    "soc2": "COMPLIANT" | "NON_COMPLIANT" | "NOT_APPLICABLE"
  },
  "risk_score": Number,               // 0-100
  "last_scanned": ISODate,
  "scan_count": Number,
  "finding_ids": [String]             // Findings associados
}
// Índices: resource_id, arn (unique), service, account_id
```

### `organizations` (Enterprise)

```javascript
{
  "_id": ObjectId,
  "org_id": UUID,
  "name": String,
  "aws_org_id": String,               // AWS Organizations ID
  "accounts": [{
    "account_id": String,
    "account_name": String,
    "role": String,                   // OU/Role
    "status": "ACTIVE" | "SUSPENDED"
  }],
  "settings": {
    "default_compliance_framework": String,
    "auto_remediation": Boolean,
    "notification_channels": Object
  },
  "subscription": {
    "tier": "enterprise",
    "starts_at": ISODate,
    "expires_at": ISODate,
    "seats": Number
  },
  "created_at": ISODate
}
```

---

## Redis Data Structures

### Sessions (Hash)

```text
Key: session:{session_id}
TTL: 3600 (1 hora)

Fields:
  user_id: UUID
  email: String
  tier: String
  role: String
  login_time: ISO timestamp
  ip_address: String
  user_agent: String
```

### Device Flow (Hash)

```text
Key: device_code:{code}
TTL: 600 (10 minutos)

Fields:
  user_code: String (XXXX-YYYY)
  client_id: String
  status: pending | approved | denied
  approved_by: email
  approved_at: timestamp
```

### Rate Limiting (Sorted Set)

```text
Key: ratelimit:{ip_address}
TTL: 60 (1 minuto)

Score: timestamp
Member: request_id
```

### Scan Cache (Hash)

```text
Key: cache:scan:{service}:{account_id}
TTL: 7200 (2 horas)

Fields:
  data: JSON serializado
  cached_at: timestamp
  ttl_remaining: seconds
```

### Metrics (String/Counter)

```text
Key: metrics:scans:total
Key: metrics:findings:total
Key: metrics:findings:critical
Key: metrics:users:active
```

### Demo Namespace

```text
Prefix: demo:*
Todas as chaves Demo são prefixadas para isolamento
```

---

## Postgres Tables

### `audit_logs`

```sql
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMPTZ DEFAULT NOW(),
    user_id UUID NOT NULL,
    user_email VARCHAR(255),
    action VARCHAR(50) NOT NULL,      -- LOGIN, SCAN_START, FINDING_VIEW
    resource_type VARCHAR(50),        -- scan, finding, resource
    resource_id VARCHAR(255),
    ip_address INET,
    user_agent TEXT,
    details JSONB,
    success BOOLEAN DEFAULT TRUE,
    error_message TEXT
);

CREATE INDEX idx_audit_timestamp ON audit_logs(timestamp DESC);
CREATE INDEX idx_audit_user ON audit_logs(user_id);
CREATE INDEX idx_audit_action ON audit_logs(action);
```

### `compliance_history`

```sql
CREATE TABLE compliance_history (
    id SERIAL PRIMARY KEY,
    scan_id UUID NOT NULL,
    account_id VARCHAR(20) NOT NULL,
    framework VARCHAR(20) NOT NULL,   -- cis, soc2, pci-dss
    score DECIMAL(5,2) NOT NULL,      -- 0.00 - 100.00
    previous_score DECIMAL(5,2),
    delta DECIMAL(5,2),
    findings_count INTEGER,
    critical_count INTEGER,
    high_count INTEGER,
    recorded_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_compliance_account ON compliance_history(account_id);
CREATE INDEX idx_compliance_framework ON compliance_history(framework);
CREATE INDEX idx_compliance_time ON compliance_history(recorded_at DESC);
```

### `cost_savings` (Audit Savings)

```sql
CREATE TABLE cost_savings (
    id SERIAL PRIMARY KEY,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    demo_scans INTEGER DEFAULT 0,
    real_scans INTEGER DEFAULT 0,
    localstack_hours DECIMAL(10,2) DEFAULT 0,
    estimated_aws_cost DECIMAL(10,2) DEFAULT 0,
    actual_cost DECIMAL(10,2) DEFAULT 0,
    savings DECIMAL(10,2) DEFAULT 0,
    recorded_at TIMESTAMPTZ DEFAULT NOW()
);
```

---

## Diagrama ER Completo

```mermaid
erDiagram
    USERS ||--o{ SCANS : initiates
    USERS }|--|| ORGANIZATIONS : belongs_to
    SCANS ||--o{ FINDINGS : generates
    SCANS ||--o{ RESOURCES : discovers
    RESOURCES ||--o{ FINDINGS : has
    USERS ||--o{ AUDIT_LOGS : creates
    SCANS ||--o{ COMPLIANCE_HISTORY : records

    USERS {
        uuid user_id PK
        string email UK
        string tier
        string role
        uuid organization_id FK
    }

    ORGANIZATIONS {
        uuid org_id PK
        string name
        string aws_org_id
        json accounts
    }

    SCANS {
        uuid job_id PK
        uuid user_id FK
        string status
        float compliance_score
        datetime started_at
    }

    FINDINGS {
        string finding_id PK
        uuid job_id FK
        string resource_id FK
        string severity
        string status
    }

    RESOURCES {
        string resource_id PK
        string arn UK
        string service
        string account_id
    }

    AUDIT_LOGS {
        int id PK
        uuid user_id FK
        string action
        datetime timestamp
    }

    COMPLIANCE_HISTORY {
        int id PK
        uuid scan_id FK
        string framework
        float score
    }
```

---

## Namespace Isolation (Demo vs Production)

| Layer    | Production       | Demo                |
| -------- | ---------------- | ------------------- |
| MongoDB  | `guardian_prod`  | `guardian_demo`     |
| Redis    | Keys sem prefixo | `demo:*`            |
| Postgres | Schema `public`  | Schema `demo_vault` |

O middleware intercepta o tier do usuário e redireciona automaticamente.
