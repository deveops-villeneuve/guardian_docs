---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_76c6d0_15_Knowledge_05_SCANNER_PATTERNS"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_05_SCANNER_PATTERNS.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 05 Scanner Patterns

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_05_SCANNER_PATTERNS.md`*

---

# 05 - Scanner Patterns

> How to create and modify AWS scanners

## Base Scanner Class

All scanners inherit from `BaseScannerWithErrorHandling`:

```python
from guardian_agent.scanner.base_scanner import BaseScannerWithErrorHandling

class MyScanner(BaseScannerWithErrorHandling):
    """Scanner for MyService."""

    def get_service_name(self) -> str:
        return "myservice"

    def scan(self, regions: list[str]) -> dict:
        results = {}

        for region in regions:
            client = self.session.client(self.get_service_name(), region_name=region)

            # Use _safe_call for error handling
            response = self._safe_call(
                client,
                "list_resources",
                "List MyService resources"
            )

            if response:
                results[region] = response.get("Resources", [])

        return {self.get_service_name(): results}
```

## Key Base Scanner Methods

| Method | Purpose |
|--------|---------|
| `_safe_call(client, method, description)` | Execute boto3 call with error handling |
| `_paginate_and_collect_optimized(...)` | Handle paginated API responses |
| `_handle_client_error(error, operation)` | Process ClientError exceptions |
| `_handle_throttling(operation)` | Handle rate limiting |

## Composite Scanner Pattern

For complex services, use the Composite pattern:

```python
# main.py - Composite scanner
from guardian_agent.scanner.composite_scanner import CompositeScanner
from .instances import InstanceSubScanner
from .volumes import VolumeSubScanner

class EC2Scanner(CompositeScanner):
    """Composite scanner for EC2."""

    def get_service_name(self) -> str:
        return "ec2"

    def _register_sub_scanners(self):
        self.register_scanner(InstanceSubScanner)
        self.register_scanner(VolumeSubScanner)
```

```python
# instances.py - Sub-scanner
from guardian_agent.scanner.supply_chain.base_sub_scanner import BaseSubScanner

class InstanceSubScanner(BaseSubScanner):
    """Sub-scanner for EC2 instances."""

    def get_resource_type(self) -> str:
        return "instances"

    def scan_resources(self, client, region: str) -> list:
        response = self.parent._safe_call(
            client,
            "describe_instances",
            "Describe EC2 instances"
        )
        return response.get("Reservations", [])
```

## Directory Structure for Scanners

```
src/guardian_agent/scanner/
├── base_scanner.py              # BaseScannerWithErrorHandling
├── composite_scanner.py         # CompositeScanner base
│
├── compute/
│   ├── ec2/
│   │   ├── __init__.py
│   │   ├── main.py              # EC2Scanner (composite)
│   │   ├── instances.py         # EC2InstanceScanner
│   │   └── volumes.py           # EC2VolumeScanner
│   ├── lambda_scanner.py
│   └── eks_scanner.py
│
├── storage/
│   └── s3_scanner.py
│
├── database/
│   └── rds_scanner.py
│
└── security/
    ├── kms_scanner.py
    └── secretsmanager_scanner.py
```

## Adding a New Scanner

1. **Create scanner file** in appropriate category folder
2. **Inherit from BaseScannerWithErrorHandling**
3. **Implement required methods**:
   - `get_service_name() -> str`
   - `scan(regions: list[str]) -> dict`
4. **Use base class helpers** for error handling
5. **Create test file** in matching test location
6. **Follow Rule 15** for comprehensive testing

## Example: Simple Scanner

```python
"""Scanner for AWS SNS."""
from guardian_agent.scanner.base_scanner import BaseScannerWithErrorHandling

class SNSScanner(BaseScannerWithErrorHandling):
    """Scanner for AWS SNS topics."""

    def get_service_name(self) -> str:
        return "sns"

    def scan(self, regions: list[str]) -> dict:
        all_topics = []

        for region in regions:
            client = self.session.client("sns", region_name=region)

            topics = self._paginate_and_collect_optimized(
                client,
                "list_topics",
                "Topics",
                f"List SNS topics in {region}"
            )

            for topic in topics:
                topic_arn = topic.get("TopicArn", "")
                attrs = self._safe_call(
                    client,
                    "get_topic_attributes",
                    f"Get attributes for {topic_arn}",
                    TopicArn=topic_arn
                )
                if attrs:
                    topic["Attributes"] = attrs.get("Attributes", {})
                    all_topics.append(topic)

        return {"sns": {"topics": all_topics}}
```

## Post-Scan Ingestion (Ledger)

While scanners (Python) discover resources, the **Go CLI** is responsible for "Consciousness" (Ingestion).

**File**: `src/guardian_cli_go/cmd/guardian-cli/scan_run.go`

```go
// The hook that connects Scanners to the Brain
if err := engine.IngestDiscovery(context.Background(), resources); err != nil {
    // ...
}
```

This triggers the **Valuation Engine** (Oracle) to assign financial value (`RevenueAtRisk`) to the discovered assets.
