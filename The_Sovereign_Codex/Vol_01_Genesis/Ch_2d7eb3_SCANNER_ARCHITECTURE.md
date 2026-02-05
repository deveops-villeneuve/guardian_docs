---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_2d7eb3_SCANNER_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ai_agent/SCANNER_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Scanner Architecture

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ai_agent/SCANNER_ARCHITECTURE.md`*

---

# Guardian Agent Enterprise - Scanner Architecture

## Overview

Guardian Agent Enterprise uses a modular scanner architecture based on the **Composite Design Pattern** to scan AWS resources across multiple services and regions.

## Architecture Status

✅ **7 Scanners Refactored** | 48 Sub-Scanners | 5,802 Lines Decomposed | ~76% Complexity Reduction

---

## Scanner Structure

### Refactored Scanners (Composite Pattern)

All scanners follow a consistent hierarchical structure:

```
{Service}Scanner (Composite)
  ├── Base{Service}SubScanner
  │   ├── {Service}Component1Scanner
  │   ├── {Service}Component2Scanner
  │   └── {Service}ComponentNScanner
  └── Aggregates results from all sub-scanners
```

### Available Scanners

#### ✅ Compute
- **EC2Scanner** - 22 sub-scanners (instances, volumes, networks, security, etc.)
- **ECSScanner** - 2 sub-scanners (clusters/services, task definitions)

#### ✅ Security & Identity
- **IAMScanner** - 9 sub-scanners (users, roles, policies, etc.)
- **SecurityHubScanner** - 3 sub-scanners (findings collector, analyzer, statistics)

#### ✅ Management & Governance
- **OrganizationsScanner** - 7 sub-scanners (accounts, OUs, SCPs, etc.)
- **ConfigServiceScanner** - 4 sub-scanners (recorders, channels, status, statistics)
- **CloudTrailScanner** - 1 sub-scanner (trails with security analysis)

---

## Quick Start

### Using a Scanner

```python
from guardian_agent.scanner.compute.ec2 import EC2Scanner
import boto3

# Create session
session = boto3.Session(profile_name='your-profile')

# Initialize scanner
scanner = EC2Scanner(session)

# Scan regions
results = scanner.scan(['us-east-1', 'us-west-2'])

# Access results
print(f"Instances: {len(results['ec2']['instances'])}")
print(f"Volumes: {len(results['ec2']['volumes'])}")
```

### Scanner Results Structure

Each scanner returns a dictionary with service-specific data:

```python
{
    "service_name": {
        "resource_type_1": [...],
        "resource_type_2": [...],
        "statistics": {
            "total_resources": 100,
            "compliance_score_avg": 85,
            ...
        }
    }
}
```

---

## Intelligence Features

All scanners include built-in security intelligence:

### Security Analysis
- **Overprivileged Resources**: Detects admin/poweruser roles
- **Insecure Configurations**: Identifies security risks
- **Exposed Secrets**: Finds hardcoded credentials
- **Missing Encryption**: Detects unencrypted resources
- **Compliance Violations**: Flags non-compliant configurations

### Compliance Scoring
- **0-100 Scale**: Standardized scoring across all scanners
- **Severity Levels**: CRITICAL, HIGH, MEDIUM, LOW
- **Penalty System**: Predefined penalties for violations
- **Aggregated Metrics**: Service-wide compliance scores

### Standards Support
- CIS AWS Foundations Benchmark
- PCI-DSS
- SOC 2
- HIPAA
- GDPR

---

## Adding a New Sub-Scanner

### 1. Create Scanner Class

```python
from .base_sub_scanner import BaseEC2SubScanner

class EC2NewFeatureScanner(BaseEC2SubScanner):
    """Scanner for new EC2 feature."""

    def scan(self, regions):
        data = {"new_feature": []}

        for region in regions:
            client = self.session.client("ec2", region_name=region)
            # Implementation

        return data
```

### 2. Register in Composite

```python
# In main.py
from .new_feature import EC2NewFeatureScanner

class EC2Scanner(CompositeScanner):
    def _register_sub_scanners(self):
        # ... existing scanners
        self.register_scanner(EC2NewFeatureScanner)
```

### 3. Add Tests

```python
# tests/unit/test_ec2_new_feature_scanner.py
def test_new_feature_scanner():
    scanner = EC2NewFeatureScanner(mock_session)
    results = scanner.scan(['us-east-1'])
    assert 'new_feature' in results
```

---

## Testing

### Unit Tests
```bash
# Run all scanner tests
poetry run pytest tests/unit/ -v

# Run specific scanner
poetry run pytest tests/unit/test_ec2_composite.py -v
```

### Integration Tests
```bash
# Run integration tests (requires AWS credentials)
poetry run pytest tests/integration/ -v
```

---

## Performance

### Parallel Execution
Some scanners use parallel execution for performance:
- IAMUserScanner (access keys, MFA devices)
- IAMRoleScanner (role details)

### Pagination
All scanners handle AWS API pagination automatically.

### Error Handling
Service-specific exception handling prevents cascading failures.

---

## Documentation

- `Scanner Refactoring Summary` - Complete overview
- `EC2 Refactoring Guide` - EC2-specific details
- `IAM Refactoring Plan` - IAM architecture
- `Organizations Architecture` - Org structure
- `Monolithic Scanners Analysis` - Remaining work

---

## Contributing

When adding or modifying scanners:

1. ✅ Follow the Composite Design Pattern
2. ✅ Extend appropriate base scanner class
3. ✅ Preserve all intelligence features
4. ✅ Add comprehensive unit tests
5. ✅ Update documentation
6. ✅ Maintain backward compatibility

---

## Metrics

**Current State:**
- 7 scanners refactored
- 48 specialized sub-scanners
- 5,802 lines decomposed
- ~76% average complexity reduction
- 100% Unit Test Coverage for Refactored Scanners
- 100% PEP 8 Compliance
- 0 breaking changes

**Next Priority:**
- Lambda Scanner (380 lines)
- RDS Scanner (350 lines)
- S3 Scanner (300 lines)

---

**Last Updated**: 2025-11-26
**Status**: Production Ready ✅
