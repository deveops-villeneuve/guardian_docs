---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_20057b_15_Knowledge_03_CODING_RULES"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_03_CODING_RULES.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 03 Coding Rules

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_03_CODING_RULES.md`*

---

# 03 - Coding Rules

> Essential rules for AI assistants (from .cursorrules v4.0)

## Rule 1: Code Analysis Before Implementation (MANDATORY)

- **ALWAYS** search existing codebase before writing new code
- **ALWAYS** read related files to understand context
- **ALWAYS** check for similar patterns, functions, or classes

## Rule 13: File Size Limits (MANDATORY)

- **MAXIMUM 250 LINES PER FILE** - No exceptions
- Large files must be split into smaller modules
- Test files: Split by test class or functionality

## Rule 15: Comprehensive Testing - No Shortcuts (MANDATORY)

- **NEVER** simplify tests to create false coverage
- **NEVER** use weak assertions like `assert isinstance(result, dict)`
- **ALWAYS** mock boto3 exceptions properly using real exception classes

### Correct Boto3 Mocking

```python
# ❌ WRONG: MagicMock breaks except blocks
client = MagicMock()
except client.exceptions.NoSuchEntityException:  # TypeError!

# ✅ CORRECT: Real exception class
class MockNoSuchEntityException(Exception):
    pass

client = MagicMock()
client.exceptions.NoSuchEntityException = MockNoSuchEntityException
```

### Correct Return Values

```python
# ❌ WRONG: MagicMock breaks comparisons
client.get_policy.return_value = MagicMock()
if policy.get("MinLength", 0) < 14:  # TypeError!

# ✅ CORRECT: Typed return values
client.get_policy.return_value = {"MinLength": 8}
```

## Rule 16: Documentation Navigation (MANDATORY)

**Entry Point**: `docs/README_AI.md`

**Before Starting Work**:
1. Read `docs/README_AI.md` for project overview
2. Read `.cursorrules` for behavior rules
3. Check `docs/standards/PYTHON_CODING_STANDARDS.md`

**Documents to IGNORE**:
- `docs/Historical/*` - Old planning documents
- `DOCS_RAD/` - Legacy folder

## Code Style Rules

### Imports

```python
# Standard library first
import logging
from typing import Any

# Third-party second
import boto3
from botocore.exceptions import ClientError

# Local imports last
from guardian_agent.scanner.base_scanner import BaseScannerWithErrorHandling
```

### Type Hints

```python
def scan(self, regions: list[str]) -> dict[str, Any]:
    """Scan AWS resources."""
    pass
```

### Docstrings

```python
def my_function(param: str) -> dict:
    """
    Brief description.

    Args:
        param: Description of param.

    Returns:
        Description of return value.
    """
    pass
```

## Go Code Standards (Phase 5/6)
*Refer to `docs/standards/GOLANG_CODING_STANDARDS.md`*

### Mandatory Rules
1. **Error Handling**: Explicit `if err != nil` checks. No `_` ignores for errors.
2. **Formatting**: `gofmt` is required.
3. **Concurrency**: Use `context.Context` for all IO/Long-running ops.
4. **Testing**: Table-Driven Tests pattern.
5. **Project Structure**: Follow `cmd/`, `internal/`, `pkg/` layout.

## Response Validation

- **ALWAYS** end responses with: ⭐⭐⭐⭐⭐
- This confirms all rules were followed
