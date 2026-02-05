---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_70fd6c_ATDD_GUARDIAN_CLI_GO"
original_path: "Project_Documentations/03_Testing/00_unit/ATDD_GUARDIAN_CLI_GO.md"
migration_date: "2026-01-31"
---

# Atdd Guardian Cli Go

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/ATDD_GUARDIAN_CLI_GO.md`*

---

# ATDD Specifications for Guardian CLI Go

## Overview
This document outlines the Acceptance Test-Driven Development (ATDD) scenarios for the `src/guardian_cli_go` module.
The Go CLI provides the high-performance command-line interface for Guardian Agent, handling scanner validation, authentication, and API communication.

## Files Covered
- `src/guardian_cli_go/scanners.go`
- `src/guardian_cli_go/internal/auth/device_flow.go`
- `src/guardian_cli_go/internal/engine/flight_verification.go`
- `src/guardian_cli_go/cmd/guardian-cli/main.go`

## Scanner Validation (`scanners.go`)

### `GetAvailableScanners`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| GO-SCAN-01 | List All Scanners | N/A | `GetAvailableScanners` is called | Return 412 scanners, sorted alphabetically |
| GO-SCAN-02 | Sort Order | N/A | `GetAvailableScanners` is called | Verify all adjacent items are in sorted order |

### `IsValidScanner`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| GO-VAL-01 | Valid Scanner | Input "ec2" | `IsValidScanner` is called | Return true |
| GO-VAL-02 | Case Insensitive | Input "EC2" (uppercase) | `IsValidScanner` is called | Return true |
| GO-VAL-03 | Invalid Scanner | Input "fake" | `IsValidScanner` is called | Return false |

### `ValidateScanners`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| GO-BATCH-01 | Mixed Input | List `["ec2", "s3", "invalid", "iam"]` | `ValidateScanners` is called | Return Valid: 3, Invalid: 1 |
| GO-BATCH-02 | All Keyword | List `["all", "ec2"]` | `ValidateScanners` is called | Return Valid: 2, first is "all" |

## Category Management (`scanners.go`)

### `GetCategory`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| GO-CAT-01 | Valid Category | Input "compute" | `GetCategory` is called | Return category with 49 scanners |
| GO-CAT-02 | Invalid Category | Input "nonexistent" | `GetCategory` is called | Return ok=false |

### `ValidateCategory`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| GO-CAT-03 | Compute Valid | Input "compute" | `ValidateCategory` is called | Return true |
| GO-CAT-04 | Fake Invalid | Input "fake_category" | `ValidateCategory` is called | Return false |

## Authentication (`internal/auth/device_flow.go`)

### `extractEmailFromToken`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| GO-AUTH-01 | Token with `sub` | JWT with `sub: user@example.com` | `extractEmailFromToken` is called | Return "user@example.com" |
| GO-AUTH-02 | Token with `email` | JWT with `email: user@example.com` | `extractEmailFromToken` is called | Return "user@example.com" |
| GO-AUTH-03 | Token without email | JWT with only `role: admin` | `extractEmailFromToken` is called | Return error |
| GO-AUTH-04 | Invalid Token | String "invalid.token" | `extractEmailFromToken` is called | Return error |

### `splitToken` / `decodeSegment`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| GO-AUTH-05 | Split JWT | String "a.b.c" | `splitToken` is called | Return 3 parts |
| GO-AUTH-06 | Decode Base64 | Encoded "SGVsbG8" | `decodeSegment` is called | Return "Hello" |

## Benefits of Complete Coverage
1. **Performance Assurance**: Go CLI is the high-performance path; table-driven tests ensure all edge cases are covered efficiently.
2. **Cross-Platform**: Tests validate behavior across different OS environments (Linux, macOS, Windows).
3. **Security**: Authentication tests ensure tokens are properly validated before granting access.
4. **Maintainability**: As new scanners are added (412+), tests automatically verify sorting and validation logic.
