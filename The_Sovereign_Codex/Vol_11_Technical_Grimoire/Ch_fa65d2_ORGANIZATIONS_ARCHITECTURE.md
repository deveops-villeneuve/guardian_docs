---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_fa65d2_ORGANIZATIONS_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/03_technology/ORGANIZATIONS_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Organizations Architecture

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/ORGANIZATIONS_ARCHITECTURE.md`*

---

# Organizations Scanner Architecture

## Overview

The Organizations Scanner has been refactored from a monolithic 510-line scanner into 7 specialized sub-scanners using the Composite Design Pattern.

## Architecture Diagram

```mermaid
graph TD
    A[OrganizationsScanner<br/>Composite] --> B[OrganizationInfoScanner]
    A --> C[OrganizationAccountScanner]
    A --> D[OrganizationRootScanner]
    A --> E[OrganizationOUScanner]
    A --> F[OrganizationSCPScanner]
    A --> G[OrganizationPolicyTargetScanner]
    A --> H[OrganizationStatisticsScanner]

    B --> I[BaseOrganizationsSubScanner]
    C --> I
    D --> I
    E --> I
    F --> I
    G --> I
    H --> I

    I --> J[BaseScannerWithErrorHandling]

    style A fill:#4CAF50
    style H fill:#FF9800
    style I fill:#2196F3
```

## Component Breakdown

### 1. OrganizationInfoScanner (50 lines)
**Responsibility**: Organization metadata

**Scans**:
- Organization ID
- Master account ID
- Feature set
- Organization ARN

**Intelligence**: None (metadata only)

---

### 2. OrganizationAccountScanner (120 lines)
**Responsibility**: AWS accounts with intelligence

**Scans**:
- All accounts in organization
- Account status
- Joined method
- Email, timestamps

**Intelligence**:
- 🔴 **CRITICAL**: Suspended account detection
- ⚠️ **HIGH**: Unmanaged account detection (created directly)
- Compliance scoring (0-100)
- Security issue tracking

---

### 3. OrganizationRootScanner (90 lines)
**Responsibility**: Organization roots with policy analysis

**Scans**:
- Organization roots
- Policy types status

**Intelligence**:
- 🔴 **HIGH**: Disabled policy types detection
- Compliance scoring
- Policy violation tracking

---

### 4. OrganizationOUScanner (80 lines)
**Responsibility**: Organizational units

**Scans**:
- OUs under root
- OU hierarchy

**Intelligence**:
- ⚠️ **HIGH**: Missing OU detection (governance gap)

---

### 5. OrganizationSCPScanner (100 lines)
**Responsibility**: Service Control Policies

**Scans**:
- Service Control Policies
- AWS managed vs custom
- Policy metadata

**Intelligence**:
- ⚠️ **HIGH**: Dangerous SCP detection (FullAWSAccess)
- Compliance scoring
- Access restriction validation

---

### 6. OrganizationPolicyTargetScanner (70 lines)
**Responsibility**: Policy attachments

**Scans**:
- Policy targets
- SCP associations
- Attachment points

**Intelligence**: None (relationship mapping)

---

### 7. OrganizationStatisticsScanner (180 lines)
**Responsibility**: Aggregated metrics and intelligence summary

**Scans**:
- Re-scans minimal data for statistics
- Aggregates counts and metrics

**Intelligence**:
- Total accounts, suspended, unmanaged
- Missing OUs, dangerous SCPs
- Policy violations
- Average compliance score
- Final intelligence report with emojis

---

## Design Patterns

### Composite Pattern
The `OrganizationsScanner` acts as a composite that delegates to specialized sub-scanners.

### Base Scanner with Helpers
Common functionality is centralized in `BaseOrganizationsSubScanner`.

### Intelligence Preservation
All scanners maintain intelligence features with compliance scoring.

---

## Metrics

### Before Refactoring
- **Files**: 1
- **Lines**: 510
- **Complexity**: High (monolithic)

### After Refactoring
- **Files**: 8 (7 sub-scanners + 1 composite)
- **Lines per scanner**: ~90 average
- **Complexity**: Low (focused components)
- **Reduction**: 82% complexity reduction

---

**Last Updated**: 2025-11-26
**Status**: ✅ Complete
