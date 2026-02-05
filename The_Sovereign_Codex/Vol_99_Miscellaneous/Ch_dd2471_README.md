---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_dd2471_README"
original_path: "src/guardian_agent/scanner/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `src/guardian_agent/scanner/README.md`*

---

# Guardian Agent - Scanner Architecture

## Overview

The Guardian Agent scanner architecture has been completely reorganized following the **Composite Pattern** to eliminate technical debt and improve maintainability. All 97 previously uncategorized scanners are now organized into 15 logical clusters.

## Architecture Status

✅ **Phase 2.1 COMPLETED** (2025-12-20)
- **97 scanners** migrated from `uncategorized/`
- **15 composite scanners** created
- **35 unit tests** passing (100% success rate)
- **0 files** remaining in uncategorized folder

## Directory Structure

```
src/guardian_agent/scanner/
├── marketplace/                    # AWS Marketplace services (6 scanners)
├── management/
│   ├── cost_optimization/          # Cost & billing services (10 scanners)
│   ├── governance/                 # Governance & compliance (6 scanners)
│   ├── license_manager/            # License management (3 scanners)
│   └── operations/                 # Operations & management (12 scanners)
├── workflow/                       # Workflow orchestration (2 scanners)
├── connectors/                     # Data connectors (4 scanners)
├── eventbridge/                    # Event-driven architecture (4 scanners)
├── developer_tools/
│   ├── observability/              # Monitoring & observability (4 scanners)
│   ├── testing/                    # Testing & resilience (3 scanners)
│   └── platform/                   # Development platforms (2 scanners)
├── gen_ai/                         # Generative AI services (5 scanners)
├── business_productivity/          # Business applications (6 scanners)
├── financial/                      # Financial services (4 scanners)
├── supply_chain/                   # Supply chain & B2B (3 scanners)
├── game_tech/                      # Gaming & spatial computing (4 scanners)
├── compute/
│   └── containers/                 # Container services (6 scanners)
├── location/                       # Location services (4 scanners)
├── satellite/                      # Satellite & aerospace (1 scanner)
├── analytics/
│   └── search_and_data/            # Search & data analytics (5 scanners)
└── resilience/                     # Resilience & ARC (2 scanners)
```

## Composite Pattern

Each scanner cluster follows a standardized structure:

```
cluster_name/
├── __init__.py                     # Package initialization
├── base_sub_scanner.py             # Base class with parallel execution
├── main.py                         # Composite scanner
├── scanner1.py                     # Individual scanner
├── scanner2.py                     # Individual scanner
└── ...
```

### Example: Marketplace Cluster

```python
# marketplace/main.py
from ..composite_scanner import CompositeScanner
from .catalog import MarketplaceCatalogScanner
from .commerce_analytics import MarketplaceCommerceAnalyticsScanner
# ... other imports

class MarketplaceScanner(CompositeScanner):
    def get_service_name(self) -> str:
        return "marketplace"

    def _register_sub_scanners(self):
        self.register_scanner(MarketplaceCatalogScanner)
        self.register_scanner(MarketplaceCommerceAnalyticsScanner)
        # ... register others
```

## Key Features

### 1. Parallel Execution
All base scanners use `OptimizedExecutor` for concurrent region scanning:

```python
with OptimizedExecutor(max_workers=10) as executor:
    future_to_region = {
        executor.submit(self.scan_region, region): region
        for region in regions
    }
```

### 2. Result Aggregation
Standardized `_merge_results` method for consistent data merging across all scanners.

### 3. Inheritance Hierarchy
```
BaseScannerWithErrorHandling (base_scanner.py)
    ↓
BaseClusterSubScanner (base_sub_scanner.py)
    ↓
IndividualScanner (scanner_name.py)
```

## Testing

All composite scanners have corresponding unit tests in `tests/unit/src/guardian_agent/scanner/`:

```python
# Example test structure
class TestMarketplaceScanner:
    def test_initialization_registry(self):
        """Verify sub-scanner registration."""
        scanner = MarketplaceScanner(session=mock_session, db_manager=mock_db)
        assert len(scanner.sub_scanners) == 6

    def test_scan_structure(self):
        """Verify scan returns dict."""
        results = scanner.scan(regions=["us-east-1"])
        assert isinstance(results, dict)
```

**Test Statistics**:
- 15 composite scanner tests
- 35 individual test cases
- 100% pass rate

## Migration Report

For detailed information about the migration process, see:
- [PHASE_2_1_MIGRATION_REPORT.md](file:///home/villeneuve/Github/guardian_agent_enterprise/DOCS_RAD/PHASE_2_1_MIGRATION_REPORT.md)

## Next Steps

### Phase 2.2: Test Co-location
Move unit tests from `tests/unit/` to `src/.../tests/` for better maintainability.

### Phase 2.3: Coverage Reconciliation
Establish single source of truth for scanner coverage.

### Phase 2.4: Basic CI/CD
Add GitHub Actions for linting and code quality checks.

## Contributing

When adding new scanners:

1. **Identify the appropriate cluster** based on service category
2. **Create scanner file** inheriting from cluster's `BaseSubScanner`
3. **Register in composite** by adding to `_register_sub_scanners()`
4. **Add unit tests** to verify integration
5. **Update documentation** to reflect new scanner

## Documentation

- [Task Roadmap](file:///home/villeneuve/.gemini/antigravity/brain/3238d2cb-da5a-4ddb-983f-2c328115edec/task.md)
- [Walkthrough](file:///home/villeneuve/.gemini/antigravity/brain/3238d2cb-da5a-4ddb-983f-2c328115edec/walkthrough.md)
- [Migration Report](file:///home/villeneuve/Github/guardian_agent_enterprise/DOCS_RAD/PHASE_2_1_MIGRATION_REPORT.md)
- [Worklogs](file:///home/villeneuve/Github/guardian_agent_enterprise/DOCS_RAD/worklogs_tasks_fases.md)

---

*Last Updated: 2025-12-20*
*Status: Phase 2.1 Complete ✅*
