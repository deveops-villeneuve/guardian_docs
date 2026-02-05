---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_997c32_ATDD_CLI"
original_path: "Project_Documentations/03_Testing/00_unit/ATDD_CLI.md"
migration_date: "2026-01-31"
---

# Atdd Cli

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/ATDD_CLI.md`*

---

# ATDD Specifications for CLI Module

## Overview
This document outlines the Acceptance Test-Driven Development (ATDD) scenarios for the `src/cli` module.
The CLI module manages scanner validation, categorization, and entry points for command-line execution.

## Files Covered
- `src/cli/scanners.py`

## Scanner Validation (`scanners.py`)

### `validate_scanners`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| CLI-VAL-01 | Valid Mixed List | List `["s3", "ec2"]` | `validate_scanners` is called | Returns `(["s3", "ec2"], [])` |
| CLI-VAL-02 | Invalid List | List `["invalid_service"]` | `validate_scanners` is called | Returns `([], ["invalid_service"])` |
| CLI-VAL-03 | Mixed Valid/Invalid | List `["s3", "typo_service"]` | `validate_scanners` is called | Returns `(["s3"], ["typo_service"])` |
| CLI-VAL-04 | "All" Keyword | List `["all"]` | `validate_scanners` is called | Returns `(["all"], [])` |

### `is_valid_scanner`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| CLI-CHK-01 | Known Scanner | Input "rds" | `is_valid_scanner` is called | Returns True |
| CLI-CHK-02 | Unknown Scanner | Input "unknown" | `is_valid_scanner` is called | Returns False |
| CLI-CHK-03 | Case Insensitivity | Input "Rds" | `is_valid_scanner` is called | Returns True |

## Scanner Categorization (`scanners.py`)

### `group_scanners_by_category`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| CLI-GRP-01 | Group Structure | N/A | `group_scanners_by_category` is called | Returns dict with keys ["Compute", "Storage", "Database", ...] |
| CLI-GRP-02 | Completeness | N/A | `group_scanners_by_category` is called | Ensure "s3" is in "Storage" list |

## Benefits of Complete Coverage
1.  **User Experience**: Ensures the CLI correctly helps users by distinguishing between valid requests and typos, providing clear valid/invalid lists (`CLI-VAL-03`).
2.  **Maintainability**: As new scanners are added (e.g., via `AVAILABLE_SCANNERS` list), tests ensure they are automatically recognized and categorized without logic changes.
3.  **Command Safety**: prevents execution of invalid scanner names which could cause downstream orchestrator errors.
