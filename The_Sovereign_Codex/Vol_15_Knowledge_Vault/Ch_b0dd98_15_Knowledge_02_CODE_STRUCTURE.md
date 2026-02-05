---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_b0dd98_15_Knowledge_02_CODE_STRUCTURE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_02_CODE_STRUCTURE.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 02 Code Structure

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_02_CODE_STRUCTURE.md`*

---

# 02 - Code Structure

> Directory organization and file locations

## Source Code Structure

```
src/
├── guardian_agent/              # Core scanner engine
│   ├── core/                    # Core Logic
│   │   └── identity/            # Identity & Entitlements
│   │       └── models.py        # UserTier, Entitlements
│   │
│   ├── scanner/                 # AWS service scanners (719 files)
│   │   ├── compute/             # EC2, Lambda, ECS, EKS
│   │   │   ├── ec2/             # EC2 composite scanner
│   │   │   │   ├── main.py      # EC2Scanner (composite)
│   │   │   │   ├── instances.py # EC2InstanceScanner
│   │   │   │   └── volumes.py   # EC2VolumeScanner
│   │   │   ├── lambda_scanner.py
│   │   │   └── eks_scanner.py
│   │   │
│   │   ├── storage/             # S3, EBS, EFS, Glacier
│   │   │   └── s3_scanner.py
│   │   │
│   │   ├── database/            # RDS, DynamoDB, ElastiCache
│   │   │   ├── rds_scanner.py
│   │   │   ├── dynamodb_scanner.py
│   │   │   └── elasticache_scanner.py
│   │   │
│   │   ├── security/            # KMS, SecretsManager, GuardDuty
│   │   │   ├── kms_scanner.py
│   │   │   ├── secretsmanager_scanner.py
│   │   │   └── guardduty_scanner.py
│   │   │
│   │   ├── network/             # VPC, CloudFront, APIGateway
│   │   │   ├── cloudfront_scanner.py
│   │   │   └── apigateway_scanner.py
│   │   │
│   │   ├── security_identity_compliance/  # IAM
│   │   │   └── iam/
│   │   │       ├── main.py      # IAMScanner (composite)
│   │   │       ├── users.py
│   │   │       └── roles.py
│   │   │
│   │   └── base_scanner.py      # BaseScannerWithErrorHandling
│   │
│   ├── ai_agent/                # ML and auto-remediation
│   │   ├── models/              # ML models
│   │   └── auto_remediation/    # Auto-fix engine
│   │
│   ├── analyzer/                # Compliance analysis
│   │   └── compliance/          # ComplianceCalculator
│   │
│   └── config/                  # Configuration
│
├── api/                         # FastAPI Gateway
│   ├── main.py                  # App entrypoint
│   ├── routes/                  # API endpoints
│   │   ├── scans.py
│   │   └── auth.py              # ✅ Auth & Entitlements
│   ├── services/                # Business logic
│   │   ├── auth_service.py      # ✅ Auth Service
│   │   └── jwt_handler.py
│   └── middleware/              # Auth, rate limiting
│
├── mcp/                         # Model Context Protocol
│   ├── server.py                # MCP main server
│   ├── tools/                   # 9 LLM tools
│   └── utils/                   # Cache, summarizer
│
└── cli/                         # Command-line interface
```

## Test Structure

```
tests/
├── unit/src/                    # Mirrors src/ structure
│   ├── guardian_agent/
│   │   ├── scanner/             # Scanner tests
│   │   │   ├── compute/
│   │   │   ├── storage/
│   │   │   ├── database/
│   │   │   └── security/
│   │   └── ai_agent/
│   ├── api/                     # API tests
│   └── mcp/                     # MCP tests
│
├── integration/                 # Integration tests
├── e2e/                         # End-to-end tests
└── performance/                 # Performance tests
```

## Key Files

| File | Purpose |
|------|---------|
| `src/guardian_agent/scanner/base_scanner.py` | Base class for all scanners |
| `src/guardian_agent/orchestrator.py` | Scan orchestration |
| `src/api/main.py` | API entrypoint |
| `src/mcp/server.py` | MCP server |
| `.cursorrules` | AI assistant rules |
| `pyproject.toml` | Project dependencies |
