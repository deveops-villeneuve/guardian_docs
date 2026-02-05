---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_9f21e7_15_Knowledge_04_TESTING_GUIDE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_04_TESTING_GUIDE.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 04 Testing Guide

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_04_TESTING_GUIDE.md`*

---

# 04 - Testing Guide

> Testing patterns, commands, and best practices

## Quick Commands

```bash
# Run all unit tests
pytest tests/unit/ -q

# Run specific scanner tests
pytest tests/unit/src/guardian_agent/scanner/ -q

# Run with coverage
pytest tests/unit/ --cov=src --cov-report=term-missing

# Run specific test file
pytest tests/unit/src/guardian_agent/scanner/security/test_iam_scanner.py -v

# Collect tests without running
pytest tests/unit/ --collect-only -q
```

## Test File Location

Tests mirror the source structure:

| Source File | Test File |
|-------------|-----------|
| `src/guardian_agent/scanner/storage/s3_scanner.py` | `tests/unit/src/guardian_agent/scanner/storage/test_s3_scanner.py` |
| `src/mcp/server.py` | `tests/unit/src/mcp/test_server.py` |

## Test Structure Pattern

```python
"""
Tests for MyScanner.
⭐⭐⭐⭐⭐
"""

import pytest
from unittest.mock import MagicMock
from botocore.exceptions import ClientError


class TestMyScannerInit:
    """Tests for initialization."""

    def test_get_service_name(self):
        """Should return correct service name."""
        from guardian_agent.scanner.my_scanner import MyScanner

        mock_session = MagicMock()
        scanner = MyScanner(mock_session)

        assert scanner.get_service_name() == "myservice"


class TestMyScannerScan:
    """Tests for scan method."""

    @pytest.fixture
    def mock_session(self):
        return MagicMock()

    def test_scan_returns_dict(self, mock_session):
        """Should return dictionary with results."""
        from guardian_agent.scanner.my_scanner import MyScanner

        mock_client = MagicMock()
        mock_client.list_resources.return_value = {"Resources": []}
        mock_session.client.return_value = mock_client

        scanner = MyScanner(mock_session)
        result = scanner.scan(["us-east-1"])

        assert isinstance(result, dict)
        assert "myservice" in result
```

## Boto3 Exception Mocking

```python
# Create real exception class
class MockNoSuchEntityException(Exception):
    pass

def create_client_mock():
    """Create properly configured client mock."""
    client = MagicMock()

    # Set up exception class
    client.exceptions.NoSuchEntityException = MockNoSuchEntityException

    # Set up typed return values (not MagicMock!)
    client.list_users.return_value = {"Users": []}
    client.get_account_summary.return_value = {
        "SummaryMap": {
            "Users": 5,
            "MFADevices": 3,
            "AccountMFAEnabled": 1
        }
    }

    return client
```

## Common Test Patterns

### Test Error Handling

```python
def test_handles_access_denied(self, mock_session):
    """Should handle AccessDenied gracefully."""
    mock_session.client.return_value.list_resources.side_effect = ClientError(
        {"Error": {"Code": "AccessDenied", "Message": "Access Denied"}},
        "ListResources"
    )

    scanner = MyScanner(mock_session)
    result = scanner.scan(["us-east-1"])

    assert isinstance(result, dict)
```

### Test Empty Results

```python
def test_handles_empty_results(self, mock_session):
    """Should handle empty resource list."""
    mock_client = MagicMock()
    mock_client.list_resources.return_value = {"Resources": []}
    mock_session.client.return_value = mock_client

    scanner = MyScanner(mock_session)
    result = scanner.scan(["us-east-1"])

    assert result.get("resources") == []
```

## 5. Guardian Arena (LocalStack)

The **Guardian Arena** provides high-fidelity integration testing using LocalStack.

### Key Commands

```bash
# Verify End-to-End Integration (CLI -> API -> LocalStack)
python tests/manual/test_localstack_integration.py

# List Active Scenarios
guardian-cli isis scenario list

# Trigger "Open Door" Scenario
guardian-cli isis scenario start open-door
```

## Current Test Metrics

```
Total Unit Tests: 1,161
Test Files: 531
All Passing: ✅
```
