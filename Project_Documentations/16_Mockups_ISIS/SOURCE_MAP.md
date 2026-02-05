# 🌐 Mockups ISIS - Source Map

> Mapping between ISIS World Mirror documentation and source code

## Mock Engine Core

| Component | Source Path | Description |
|-----------|-------------|-------------|
| **Mock Manager** | `src/guardian_agent/mocks/` | ISIS mock orchestration |
| **LocalStack Client** | `src/guardian_agent/clients/localstack.py` | AWS LocalStack 4.0 integration |
| **Chaos Engine** | `src/guardian_agent/mocks/chaos/` | Chaos injection for testing |

## AWS RA Mocks

| Service | Source Path | Type |
|---------|-------------|------|
| EC2 | `src/guardian_agent/mocks/aws/ec2/` | Compute Emulation |
| S3 | `src/guardian_agent/mocks/aws/s3/` | Storage Emulation |
| IAM | `src/guardian_agent/mocks/aws/iam/` | Identity Emulation |
| RDS | `src/guardian_agent/mocks/aws/rds/` | Database Emulation |
| Lambda | `src/guardian_agent/mocks/aws/lambda/` | Serverless Emulation |

## GCP Thoth Mocks

| Service | Source Path | Type |
|---------|-------------|------|
| Compute Engine | `src/guardian_agent/mocks/gcp/compute/` | VM Emulation |
| Cloud Storage | `src/guardian_agent/mocks/gcp/storage/` | Object Storage |
| BigQuery | `src/guardian_agent/mocks/gcp/bigquery/` | Data Warehouse |
| Cloud Functions | `src/guardian_agent/mocks/gcp/functions/` | Serverless |

## Azure Amon Mocks

| Service | Source Path | Type |
|---------|-------------|------|
| Virtual Machines | `src/guardian_agent/mocks/azure/vm/` | Compute Emulation |
| Blob Storage | `src/guardian_agent/mocks/azure/storage/` | Object Storage |
| Azure SQL | `src/guardian_agent/mocks/azure/sql/` | Database |
| Azure Functions | `src/guardian_agent/mocks/azure/functions/` | Serverless |

## ISIS Matrix Layer

| Component | Source Path |
|-----------|-------------|
| Matrix Controller | `src/guardian_agent/matrix/` |
| Threat Intel Seeds | `src/guardian_agent/matrix/isis_threat_intel_seeds.py` |
| Mock Isolation | `src/guardian_agent/matrix/isolation.py` |

## Related Documentation

- Mockup Base: [base_controller_mock.json](./base_controller_mock.json)
- Resource Base: [base_resource_mock.json](./base_resource_mock.json)
- Chaos Rules: [chaos_rules.json](./chaos_rules.json)
- Sovereign Codex: `The_Sovereign_Codex/Vol_14_Mockups_Multicloud/`

---

*Source Truth Mapping for Mockups Multicloud domain*
