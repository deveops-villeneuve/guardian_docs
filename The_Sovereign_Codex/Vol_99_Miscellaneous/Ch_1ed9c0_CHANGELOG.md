---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_1ed9c0_CHANGELOG"
original_path: "libs/guardian-sdk-python/CHANGELOG.md"
migration_date: "2026-01-31"
---

# Changelog

> *From 📁 Miscellaneous | Source: `libs/guardian-sdk-python/CHANGELOG.md`*

---

# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-01-03

### Added

- **Core Client**
  - `GuardianClient` - Main entry point with async context manager support
  - `GuardianConfig` - Configuration with environment variable support
  - Automatic retry with exponential backoff for transient failures
  - Rate limit handling with automatic retry-after

- **Services**
  - `ScanService` - Create, get, list, and wait for security scans
  - `FindingsService` - List, get, update, acknowledge, and resolve findings
  - `DecreesService` - List, get, evaluate, and apply security decrees
  - `ComplianceService` - Get compliance summaries by framework (CIS, SOC2, HIPAA, PCI-DSS)

- **Models**
  - `Scan`, `ScanResult`, `ScanStatus` - Scan data models
  - `Finding`, `FindingSeverity`, `FindingStatus` - Finding data models
  - `Decree`, `DecreeAction`, `DecreeCategory`, `EvaluationResult` - Decree data models
  - `Pagination`, `PaginatedResponse` - Pagination helpers

- **Exceptions**
  - `GuardianError` - Base exception class
  - `AuthenticationError` - 401 errors
  - `AuthorizationError` - 403 errors
  - `NotFoundError` - 404 errors
  - `ValidationError` - 400 errors with field details
  - `RateLimitError` - 429 errors with retry-after
  - `ServerError` - 5xx errors
  - `TimeoutError` - Request timeouts
  - `ConnectionError` - Connection failures

- **Utilities**
  - `HTTPClient` - Async HTTP client with httpx
  - `retry_with_backoff` - Decorator for automatic retries

- **Testing**
  - 77 unit tests with 100% pass rate
  - Comprehensive fixtures for all models

### Dependencies

- `httpx>=0.25.0` - Modern async HTTP client
- `pydantic>=2.0.0` - Data validation
- `tenacity>=8.0.0` - Retry utilities

[Unreleased]: https://github.com/guardian-security/guardian-sdk-python/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/guardian-security/guardian-sdk-python/releases/tag/v0.1.0
