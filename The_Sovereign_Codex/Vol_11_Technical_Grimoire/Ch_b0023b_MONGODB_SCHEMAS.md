---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_b0023b_MONGODB_SCHEMAS"
original_path: "Project_Documentations/04_Architecture/02_data/MONGODB_SCHEMAS.md"
migration_date: "2026-01-31"
---

# Mongodb Schemas

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/02_data/MONGODB_SCHEMAS.md`*

---

# 📋 MongoDB JSON Schemas

> Esquemas de validação para collections MongoDB

## Uso

Os schemas são aplicados via `db.createCollection()` ou `collMod`:

```javascript
db.createCollection("users", {
  validator: { $jsonSchema: usersSchema }
});
```

---

## Schema: users

```javascript
const usersSchema = {
  bsonType: "object",
  required: ["user_id", "email", "tier", "role", "created_at"],
  properties: {
    _id: { bsonType: "objectId" },
    user_id: {
      bsonType: "string",
      description: "UUID único do usuário"
    },
    email: {
      bsonType: "string",
      pattern: "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$",
      description: "Email válido (unique)"
    },
    name: {
      bsonType: "string",
      minLength: 2,
      maxLength: 100
    },
    role: {
      enum: ["admin", "analyst", "viewer"],
      description: "Papel do usuário"
    },
    tier: {
      enum: ["demo", "pro", "enterprise"],
      description: "Tier de assinatura"
    },
    entitlements: {
      bsonType: "array",
      items: {
        enum: [
          "sandbox_access", "cloud_access", "oracle_view",
          "remediation", "multi_account", "mtls_auth",
          "custom_policies", "audit_stream", "api_access",
          "export_reports"
        ]
      }
    },
    organization_id: {
      bsonType: ["string", "null"]
    },
    mfa_enabled: {
      bsonType: "bool",
      default: false
    },
    certificate_serial: {
      bsonType: ["string", "null"],
      description: "Serial do certificado mTLS (Enterprise)"
    },
    created_at: { bsonType: "date" },
    updated_at: { bsonType: "date" },
    last_login: { bsonType: ["date", "null"] },
    login_count: {
      bsonType: "int",
      minimum: 0
    },
    preferences: {
      bsonType: "object",
      properties: {
        theme: { enum: ["dark", "light"] },
        notifications: { bsonType: "bool" },
        default_regions: {
          bsonType: "array",
          items: { bsonType: "string" }
        }
      }
    }
  }
};
```

---

## Schema: scans

```javascript
const scansSchema = {
  bsonType: "object",
  required: ["job_id", "user_id", "status", "started_at"],
  properties: {
    _id: { bsonType: "objectId" },
    job_id: {
      bsonType: "string",
      description: "UUID do job"
    },
    user_id: { bsonType: "string" },
    account_id: {
      bsonType: "string",
      pattern: "^[0-9]{12}$",
      description: "AWS Account ID (12 dígitos)"
    },
    status: {
      enum: ["PENDING", "RUNNING", "COMPLETED", "FAILED", "CANCELLED"]
    },
    scan_type: {
      enum: ["full_discovery", "quick_scan", "compliance_check"]
    },
    services_requested: {
      bsonType: "array",
      items: { bsonType: "string" }
    },
    services_scanned: {
      bsonType: "array",
      items: { bsonType: "string" }
    },
    regions: {
      bsonType: "array",
      items: {
        bsonType: "string",
        pattern: "^[a-z]{2}-[a-z]+-[0-9]$"
      }
    },
    compliance_framework: {
      enum: ["cis", "soc2", "pci-dss", "hipaa", "nist"]
    },
    priority: {
      enum: ["low", "normal", "high"]
    },
    started_at: { bsonType: "date" },
    completed_at: { bsonType: ["date", "null"] },
    duration_seconds: {
      bsonType: ["int", "null"],
      minimum: 0
    },
    progress: {
      bsonType: "object",
      properties: {
        current_service: { bsonType: "string" },
        current_region: { bsonType: "string" },
        percentage: {
          bsonType: "int",
          minimum: 0,
          maximum: 100
        },
        resources_scanned: { bsonType: "int" }
      }
    },
    summary: {
      bsonType: "object",
      properties: {
        total_resources: { bsonType: "int" },
        findings_count: { bsonType: "int" },
        critical_count: { bsonType: "int" },
        high_count: { bsonType: "int" },
        medium_count: { bsonType: "int" },
        low_count: { bsonType: "int" },
        compliance_score: {
          bsonType: "double",
          minimum: 0,
          maximum: 100
        }
      }
    },
    error_message: { bsonType: ["string", "null"] }
  }
};
```

---

## Schema: findings

```javascript
const findingsSchema = {
  bsonType: "object",
  required: ["finding_id", "job_id", "service", "severity", "status"],
  properties: {
    _id: { bsonType: "objectId" },
    finding_id: {
      bsonType: "string",
      pattern: "^finding-[a-f0-9]{8}$"
    },
    job_id: { bsonType: "string" },
    account_id: {
      bsonType: "string",
      pattern: "^[0-9]{12}$"
    },
    service: {
      bsonType: "string",
      description: "AWS service (ec2, s3, iam, etc)"
    },
    resource_id: { bsonType: "string" },
    resource_type: { bsonType: "string" },
    resource_arn: {
      bsonType: "string",
      pattern: "^arn:aws:[a-z0-9-]+:[a-z0-9-]*:[0-9]*:.+$"
    },
    region: {
      bsonType: "string",
      pattern: "^[a-z]{2}-[a-z]+-[0-9]$"
    },
    severity: {
      enum: ["CRITICAL", "HIGH", "MEDIUM", "LOW"]
    },
    severity_score: {
      bsonType: "double",
      minimum: 0,
      maximum: 10
    },
    title: {
      bsonType: "string",
      maxLength: 200
    },
    description: { bsonType: "string" },
    impact: { bsonType: "string" },
    remediation: { bsonType: "string" },
    compliance_frameworks: {
      bsonType: "array",
      items: { bsonType: "string" }
    },
    cis_control: {
      bsonType: ["string", "null"],
      pattern: "^[0-9]+\\.[0-9]+(\\.[0-9]+)?$"
    },
    security_issues: {
      bsonType: "array",
      items: {
        bsonType: "object",
        properties: {
          type: { bsonType: "string" },
          description: { bsonType: "string" },
          evidence: { bsonType: "object" }
        }
      }
    },
    intelligence: {
      bsonType: "object",
      properties: {
        risk_prediction: { bsonType: "string" },
        attack_vectors: {
          bsonType: "array",
          items: { bsonType: "string" }
        },
        related_findings: {
          bsonType: "array",
          items: { bsonType: "string" }
        }
      }
    },
    detected_at: { bsonType: "date" },
    status: {
      enum: ["OPEN", "RESOLVED", "SUPPRESSED", "FALSE_POSITIVE"]
    },
    resolved_at: { bsonType: ["date", "null"] },
    resolved_by: { bsonType: ["string", "null"] }
  }
};
```

---

## Schema: resources

```javascript
const resourcesSchema = {
  bsonType: "object",
  required: ["resource_id", "arn", "service"],
  properties: {
    _id: { bsonType: "objectId" },
    resource_id: { bsonType: "string" },
    arn: {
      bsonType: "string",
      pattern: "^arn:aws:[a-z0-9-]+:[a-z0-9-]*:[0-9]*:.+$"
    },
    service: { bsonType: "string" },
    resource_type: { bsonType: "string" },
    account_id: {
      bsonType: "string",
      pattern: "^[0-9]{12}$"
    },
    region: { bsonType: "string" },
    name: { bsonType: ["string", "null"] },
    tags: { bsonType: "object" },
    configuration: { bsonType: "object" },
    metadata: {
      bsonType: "object",
      properties: {
        creation_date: { bsonType: "date" },
        owner: { bsonType: "string" },
        environment: { bsonType: "string" }
      }
    },
    compliance_status: {
      bsonType: "object",
      properties: {
        cis: { enum: ["COMPLIANT", "NON_COMPLIANT", "NOT_APPLICABLE"] },
        soc2: { enum: ["COMPLIANT", "NON_COMPLIANT", "NOT_APPLICABLE"] },
        pci_dss: { enum: ["COMPLIANT", "NON_COMPLIANT", "NOT_APPLICABLE"] }
      }
    },
    risk_score: {
      bsonType: "int",
      minimum: 0,
      maximum: 100
    },
    last_scanned: { bsonType: "date" },
    finding_ids: {
      bsonType: "array",
      items: { bsonType: "string" }
    }
  }
};
```

---

## Schema: organizations

```javascript
const organizationsSchema = {
  bsonType: "object",
  required: ["org_id", "name"],
  properties: {
    _id: { bsonType: "objectId" },
    org_id: { bsonType: "string" },
    name: { bsonType: "string" },
    aws_org_id: {
      bsonType: ["string", "null"],
      pattern: "^o-[a-z0-9]+$"
    },
    accounts: {
      bsonType: "array",
      items: {
        bsonType: "object",
        required: ["account_id", "account_name"],
        properties: {
          account_id: {
            bsonType: "string",
            pattern: "^[0-9]{12}$"
          },
          account_name: { bsonType: "string" },
          role: { bsonType: "string" },
          status: { enum: ["ACTIVE", "SUSPENDED"] }
        }
      }
    },
    settings: {
      bsonType: "object",
      properties: {
        default_compliance_framework: { bsonType: "string" },
        auto_remediation: { bsonType: "bool" },
        notification_channels: { bsonType: "object" }
      }
    },
    subscription: {
      bsonType: "object",
      properties: {
        tier: { enum: ["enterprise"] },
        starts_at: { bsonType: "date" },
        expires_at: { bsonType: "date" },
        seats: { bsonType: "int" }
      }
    },
    created_at: { bsonType: "date" }
  }
};
```

---

## Índices Recomendados

```javascript
// users
db.users.createIndex({ "email": 1 }, { unique: true });
db.users.createIndex({ "organization_id": 1 });
db.users.createIndex({ "tier": 1 });

// scans
db.scans.createIndex({ "job_id": 1 }, { unique: true });
db.scans.createIndex({ "user_id": 1, "started_at": -1 });
db.scans.createIndex({ "account_id": 1, "status": 1 });
db.scans.createIndex({ "started_at": -1 });

// findings
db.findings.createIndex({ "finding_id": 1 }, { unique: true });
db.findings.createIndex({ "job_id": 1 });
db.findings.createIndex({ "account_id": 1, "severity": 1 });
db.findings.createIndex({ "service": 1, "status": 1 });
db.findings.createIndex({ "detected_at": -1 });

// resources
db.resources.createIndex({ "arn": 1 }, { unique: true });
db.resources.createIndex({ "service": 1, "account_id": 1 });
db.resources.createIndex({ "last_scanned": -1 });
```
