---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_cf4e14_README"
original_path: "utils/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `utils/README.md`*

---

# Utils - Utility Scripts

Utility scripts organized by function for the Guardian Agent Enterprise project.

## Directory Structure

```text
utils/
├── aws/          # AWS service synchronization and extraction
├── 00_docs/      # Documentation analysis, validation and maintenance
├── fixes/        # Code fixes for imports, scanners, and mocks
├── init/         # Project initialization utilities
├── isis/         # ISIS Mirror World mock generation and loading
├── testing/      # Test coverage, fixtures, and health verification
└── scan_infrastructure_inventory.py # Root-level inventory scanner
```

## Root Scripts

- `scan_infrastructure_inventory.py` - Comprehensive project scanner that generates the `INFRASTRUCTURE_INVENTORY.md` report (Containers, K8s, Services, etc.).
- `INFRASTRUCTURE_INVENTORY.md` - Auto-generated report detailing the project's infrastructure components.

## Subfolders

### `aws/`

Scripts for AWS service data extraction and synchronization with botocore.

- `extract_complete_aws.py` - Extract complete AWS service definitions
- `sync_from_botocore.py` - Sync service models from botocore

### `docs/` (now `00_docs/`)

Documentation maintenance, quality tools, and cycle workflow (run in sequence 00→16).

**Individual Scripts:**

- `00_scan.py` - 📋 Quick initial scan - identifies gaps
- `01_analyze.py` - 🔍 Deep top-down/bottom-up analysis
- `02_validate.py` - ✅ Validate links and references
- `03_sync.py` - 🔗 Sync structure with source code
- `04_fix.py` - 🔧 Create missing INDEX.md files
- `05_remediate.py` - ➕ Remediate specific paths
- `06_clean.py` - 🧹 Clean broken links
- `07_organize.py` - 📐 Organize with pillar structure
- `08_update.py` - 🔄 Update existing INDEX.md files
- `09_categorize_orphans.py` - 📊 Categorize orphans by domain
- `10_enrich_indexes.py` - 📝 Enrich INDEX.md with descriptions
- `11_cleanup_empty.py` - 🗑️ Remove/placeholder empty directories
- `12_validate_final.py` - 🏆 Final validation and health score

**Cycle Workflow Scripts:**

- `13_cycle_analyze.py` - 📊 Detect changes and affected pillars
- `14_cycle_plan.py` - 📋 Generate ordered update plan
- `15_cycle_execute.py` - ⚙️ Execute updates in sequence
- `16_cycle_report.py` - 📈 Generate cycle report and update history
- `run_cycle.py` - 🔄 **Master orchestrator** (full cycle workflow)

**Quick Start:**

```bash
python utils/00_docs/run_cycle.py           # Full cycle
python utils/00_docs/run_cycle.py --dry-run # Simulate
python utils/00_docs/run_cycle.py --analyze # Analysis only
```

**Workflow Recomendado (Validado Jan 2026):**

```bash
python utils/00_docs/04_fix.py           # Cria INDEX.md faltantes
python utils/00_docs/10_enrich_indexes.py # Referencia arquivos nos INDEX
python utils/00_docs/11_cleanup_empty.py  # Limpa diretórios vazios
python utils/00_docs/12_validate_final.py # Calcula health score
```

**Status de Efetividade (2026-01-27):**

| Script | Objetivo | Status |
|--------|----------|--------|
| `04_fix.py` | Criar INDEX.md faltantes | ✅ 100% (11.749/11.749) |
| `10_enrich_indexes.py` | Referenciar arquivos | ✅ 99.95% (21.177→25 órfãos) |
| `11_cleanup_empty.py` | Limpar vazios | ✅ 100% (0 vazios) |
| `12_validate_final.py` | Health score | ✅ 100% |

### `fixes/`

Code repair and import fix utilities.

- `fix_iam_imports.py` - Fix IAM-related imports
- `fix_s3_imports.py` - Fix S3-related imports
- `fix_scanner_errors.py` - Fix scanner error handling
- `fix_scanner_mocks.py` - Fix scanner mock implementations
- `fix_scanner_submodules.py` - Fix scanner submodule structure
- `fix_stress_imports.py` - Fix stress test imports

### `init/`

Project initialization utilities.

- `ensure_init_files.py` - Ensure **init**.py files exist in packages

### `isis/`

ISIS Mirror World utilities for high-fidelity AWS simulation.

- `complete_isis_mocks.py` - Complete ISIS mock implementations
- `generate_isis_mocks.py` - Generate ISIS mock data
- `load_isis_to_mongodb.py` - Load ISIS data to MongoDB
- `organize_isis_by_section.py` - Organize ISIS data by section

### `testing/`

Test infrastructure and coverage utilities.

### `architecture_inventory/`

Architecture analysis system for complete component mapping, gap detection and maturity scoring.

**Quick Start:**

```bash
python utils/architecture_inventory/run_all.py  # Full pipeline
```

**Scripts:**

| Script | Output |
|--------|--------|
| `01_scan_source.py` | `source_inventory.json` |
| `02_scan_docs.py` | `docs_inventory.json` |
| `03_map_components.py` | `component_tree.json` |
| `04_detect_gaps.py` | `gaps.json` |
| `05_calculate_maturity.py` | `maturity.json` |
| `06_generate_dashboard.py` | `gap_closure_progress.html` |

**Dashboard:** `static/dashboards/gap_closure_progress.html`

**Last Run (2026-01-27):**

- 📦 17 modules, 2094 files, 2278 classes, 2655 functions
- 📈 Overall Maturity: 75.3%
- ⚠️ Gaps: 15 (6 undocumented, 9 untested)

- `add_fixture_to_signature.py` - Add fixtures to test signatures
- `audit_test_coverage.py` - Audit test coverage metrics
- `fix_conftest_imports.py` - Fix conftest.py imports
- `inject_schema_fixtures.py` - Inject schema fixtures into tests
- `repair_schema_injection.py` - Repair schema injection issues
- `verify_test_health.py` - Verify test suite health
