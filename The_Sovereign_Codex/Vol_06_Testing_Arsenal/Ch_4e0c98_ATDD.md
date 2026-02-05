---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_4e0c98_ATDD"
original_path: "tests/unit/src/api/middleware/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/api/middleware/ATDD.md`*

---

# ATDD Specifications for API Middleware

## Authorization Middleware

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| MW01 | RBAC Role Check | User with Role A | Dependency `require_role(Role B)` | Raises 403 Forbidden |
| MW02 | Scope Validation | Token with scope X | Dependency `require_scope(scope Y)` | Raises 403 Forbidden |

## Security Middleware

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| MW03 | Security Headers | Any request | Middleware is active | Response contains HSTS and CSP headers |
