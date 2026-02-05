---
codex: Guardian Agent Enterprise
volume: "Vol_09_Planning_Scrolls"
volume_title: "Pergaminhos de Planejamento"
chapter_id: "Ch_ebcc08_IAM_REFACTORING_PLAN"
original_path: "Project_Documentations/10_Planning/IAM_REFACTORING_PLAN.md"
migration_date: "2026-01-31"
---

# Iam Refactoring Plan

> *From 📜 Pergaminhos de Planejamento | Source: `Project_Documentations/10_Planning/IAM_REFACTORING_PLAN.md`*

---

# IAM Scanner Refactoring - Implementation Plan

## Executive Summary

Refactor the monolithic `IAMScanner` (1,158 lines) into specialized sub-scanners using the Composite Design Pattern, following the successful pattern established with EC2Scanner.

## Current State Analysis

### IAMScanner Structure (1,158 lines)

**Main Components Identified:**
1. **Users** (~200 lines) - Users, access keys, MFA devices, SSH keys, signing certificates
2. **Roles** (~150 lines) - Roles, attached policies, instance profiles
3. **Policies** (~150 lines) - Customer managed policies, versions, entities
4. **Groups** (~100 lines) - Groups, members, attached/inline policies
5. **Instance Profiles** (~50 lines) - EC2 instance profiles
6. **Server Certificates** (~50 lines) - SSL/TLS certificates
7. **Virtual MFA Devices** (~50 lines) - Virtual MFA devices
8. **Identity Providers** (~100 lines) - OIDC and SAML providers
9. **Account Settings** (~100 lines) - Password policy, account summary, credential report
10. **Authorization Details** (~100 lines) - GetAccountAuthorizationDetails
11. **Access Analyzer** (~50 lines) - IAM Access Analyzer findings

### Key Observations

- **Heavy use of parallel execution**: `OptimizedExecutor` for users and roles
- **Complex enrichment logic**: Each user/role requires multiple API calls
- **Helper methods**: `_paginate_and_collect`, `_enrich_with_tags`, `_safe_call`
- **Performance optimizations**: Background thread for authorization details
- **Intelligence features**: Access key age analysis, CIS compliance checks

## Proposed Architecture

### Composite Pattern Structure

```
IAMScanner (Composite)
├── IAMUserScanner
├── IAMRoleScanner
├── IAMPolicyScanner
├── IAMGroupScanner
├── IAMInstanceProfileScanner
├── IAMServerCertificateScanner
├── IAMMFADeviceScanner
├── IAMIdentityProviderScanner
├── IAMAccountSettingsScanner
└── IAMAccessAnalyzerScanner
```

## Implementation Phases

### Phase 1: Analysis & Planning ✅

- [x] Analyze current IAMScanner structure
- [x] Identify components for extraction
- [x] Create implementation plan

### Phase 2: Base Infrastructure

**Goal**: Create foundation for IAM sub-scanners

#### 2.1 Create Directory Structure

```
src/guardian_agent/scanner/security_identity_compliance/iam/
├── __init__.py
├── main.py                          # IAMScanner (Composite)
├── base_sub_scanner.py              # BaseIAMSubScanner
├── users.py                         # IAMUserScanner
├── roles.py                         # IAMRoleScanner
├── policies.py                      # IAMPolicyScanner
├── groups.py                        # IAMGroupScanner
├── instance_profiles.py             # IAMInstanceProfileScanner
├── server_certificates.py           # IAMServerCertificateScanner
├── mfa_devices.py                   # IAMMFADeviceScanner
├── identity_providers.py            # IAMIdentityProviderScanner
├── account_settings.py              # IAMAccountSettingsScanner
├── access_analyzer.py               # IAMAccessAnalyzerScanner
└── legacy_iam_scanner.py            # Temporary - will be removed
```

#### 2.2 Create BaseIAMSubScanner

```python
from typing import Any, Dict
import logging
from ...base_scanner import BaseScannerWithErrorHandling

class BaseIAMSubScanner(BaseScannerWithErrorHandling):
    """Base class for IAM sub-scanners."""

    def get_service_name(self) -> str:
        return "iam"

    def scan(self, regions: list[str]) -> Dict[str, Any]:
        """IAM is global - ignore regions parameter."""
        return self.scan_iam()

    def scan_iam(self) -> Dict[str, Any]:
        """Override this method in sub-scanners."""
        raise NotImplementedError

    def _paginate_and_collect(self, client, paginator_name, result_key, operation_desc, **params):
        """Helper for pagination."""
        # Copy from current IAMScanner

    def _enrich_with_tags(self, client, resource, paginator_name, resource_param_key, resource_desc, resource_value_key=None):
        """Helper for tag enrichment."""
        # Copy from current IAMScanner
```

#### 2.3 Create IAMScanner Composite

```python
from ...composite_scanner import CompositeScanner
from .users import IAMUserScanner
from .roles import IAMRoleScanner
# ... other imports

class IAMScanner(CompositeScanner):
    """Composite scanner for IAM service."""

    def get_service_name(self) -> str:
        return "iam"

    def _register_sub_scanners(self):
        self.register_scanner(IAMUserScanner)
        self.register_scanner(IAMRoleScanner)
        # ... register others
```

### Phase 3: Core Components Extraction

#### 3.1 IAMUserScanner

**Responsibilities:**
- List users
- Enrich with: access keys, MFA devices, SSH keys, signing certificates, tags
- Parallel enrichment using `OptimizedExecutor`
- Access key intelligence (age, last used)

**Key Data:**
- `users`: List of enriched user objects

**Estimated Lines**: ~250

#### 3.2 IAMRoleScanner

**Responsibilities:**
- List roles
- Enrich with: attached policies, tags, instance profiles
- Parallel enrichment

**Key Data:**
- `roles`: List of enriched role objects

**Estimated Lines**: ~200

#### 3.3 IAMPolicyScanner

**Responsibilities:**
- List customer managed policies
- Get policy versions
- Get policy document
- List entities using policy
- Tags

**Key Data:**
- `policies`: List of policy objects with versions and entities

**Estimated Lines**: ~150

#### 3.4 IAMGroupScanner

**Responsibilities:**
- List groups
- Get group members
- Get attached/inline policies

**Key Data:**
- `groups`: List of group objects

**Estimated Lines**: ~120

### Phase 4: Security & Access Components

#### 4.1 IAMInstanceProfileScanner

**Responsibilities:**
- List instance profiles
- Enrich with tags

**Key Data:**
- `instance_profiles`: List of instance profile objects

**Estimated Lines**: ~80

#### 4.2 IAMServerCertificateScanner

**Responsibilities:**
- List server certificates
- Enrich with tags

**Key Data:**
- `server_certificates`: List of certificate objects

**Estimated Lines**: ~80

#### 4.3 IAMMFADeviceScanner

**Responsibilities:**
- List virtual MFA devices
- Enrich with tags

**Key Data:**
- `virtual_mfa_devices`: List of MFA device objects

**Estimated Lines**: ~80

### Phase 5: Advanced Features

#### 5.1 IAMIdentityProviderScanner

**Responsibilities:**
- List OIDC providers
- List SAML providers
- Enrich with tags

**Key Data:**
- `oidc_providers`: List of OIDC provider objects
- `saml_providers`: List of SAML provider objects

**Estimated Lines**: ~100

#### 5.2 IAMAccountSettingsScanner

**Responsibilities:**
- Get account password policy
- Get account summary
- Generate credential report
- Get account aliases

**Key Data:**
- `account_password_policy`: Password policy configuration
- `account_summary`: Account resource summary
- `credential_report`: CSV credential report
- `account_aliases`: List of account aliases

**Estimated Lines**: ~120

#### 5.3 IAMAccessAnalyzerScanner

**Responsibilities:**
- List Access Analyzers
- List findings
- Enrich with tags

**Key Data:**
- `access_analyzers`: List of analyzer objects
- `access_analyzer_findings`: List of findings

**Estimated Lines**: ~100

### Phase 6: Testing & Validation

#### 6.1 Unit Tests

Create `tests/unit/test_iam_composite.py`:

```python
def test_iam_scanner_registration():
    """Test that all sub-scanners are registered."""

def test_iam_scanner_aggregation():
    """Test that results are properly aggregated."""

def test_iam_user_scanner():
    """Test IAMUserScanner independently."""
```

#### 6.2 Integration Tests

Create `tests/integration/test_iam_integration.py` using moto.

#### 6.3 Remove LegacyIAMScanner

Once all tests pass, remove the legacy scanner.

## Special Considerations

### 1. IAM is Global

Unlike EC2, IAM is a global service. Sub-scanners should:
- Ignore the `regions` parameter
- Create client without region specification
- Return data without region tagging

### 2. Parallel Execution

Maintain the performance optimizations:
- Use `OptimizedExecutor` for user/role enrichment
- Keep background thread for authorization details
- Preserve rate limiting logic

### 3. Helper Methods

Move common helpers to `BaseIAMSubScanner`:
- `_paginate_and_collect`
- `_enrich_with_tags`
- `_safe_call`

### 4. Intelligence Features

Preserve intelligence features in appropriate scanners:
- Access key age analysis → `IAMUserScanner`
- CIS compliance checks → `IAMUserScanner`
- Credential report analysis → `IAMAccountSettingsScanner`

## Migration Strategy

### Step-by-Step Approach

1. **Create base infrastructure** (Phase 2)
2. **Extract one component at a time** (Phases 3-5)
3. **Test each component** independently
4. **Update composite scanner** to register new sub-scanner
5. **Comment out logic** in LegacyIAMScanner
6. **Verify parity** with integration tests
7. **Repeat** for next component

### Backward Compatibility

- Keep `LegacyIAMScanner` until all components are extracted
- Register `LegacyIAMScanner` last in composite
- Gradually comment out extracted logic

## Verification Plan

### Automated Tests

1. **Unit tests**: Verify each sub-scanner independently
2. **Integration tests**: Verify composite scanner with moto
3. **Parity tests**: Compare output before/after refactoring

### Manual Verification

1. Run scanner against real AWS account
2. Compare JSON output structure
3. Verify all fields are present
4. Check performance metrics

## Success Metrics

- **Code Reduction**: From 1,158 lines to ~100 lines per sub-scanner
- **Test Coverage**: 100% for composite pattern
- **Performance**: Maintain or improve current performance
- **Maintainability**: Each component < 150 lines

## Timeline Estimate

| Phase | Duration | Cumulative |
|-------|----------|------------|
| Phase 1: Planning | 0.5 days | 0.5 days |
| Phase 2: Infrastructure | 1 day | 1.5 days |
| Phase 3: Core Components | 2 days | 3.5 days |
| Phase 4: Security Components | 1 day | 4.5 days |
| Phase 5: Advanced Features | 1 day | 5.5 days |
| Phase 6: Testing & Cleanup | 1 day | 6.5 days |

**Total Estimated Time**: 6.5 days

## Next Steps

1. Create `task.md` checklist for IAM refactoring
2. Begin Phase 2: Base Infrastructure
3. Extract first component (IAMUserScanner)
4. Iterate through remaining components
