---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_495049_TEST_CONFIG"
original_path: "TEST_CONFIG.md"
migration_date: "2026-01-31"
---

# Test Config

> *From 🧪 Arsenal de Testes | Source: `TEST_CONFIG.md`*

---

# Guardian Agent Enterprise - Test Configuration Guide

## 📋 Centralized Configuration

All test configuration is now centralized in `test_config.py` at the project root.

### Usage in Test Files

```python
from test_config import TEST_CONFIG

# Access configuration
api_url = TEST_CONFIG["api_url"]
timeout = TEST_CONFIG["default_timeout"]

# Or use convenience exports
from test_config import API_URL, MONGODB_URL, DEFAULT_TIMEOUT
```

### Configuration Priority

1. **Environment Variables** (highest priority)
2. **test_config.py defaults** (based on GUARDIAN_TEST_MODE)
3. **Fallback values**

### Test Modes

#### Mocked Mode (Default)

```bash
# Uses localhost services
pytest tests/
```

#### Real Mode (Integration/E2E)

```bash
# Uses remote server (192.168.1.83)
GUARDIAN_TEST_MODE=real pytest tests/integration/
```

### Available Settings

| Setting | Mocked | Real (192.168.1.83) |
|---------|--------|---------------------|
| `api_url` | localhost:8000 | 192.168.1.83:8000 |
| `mongodb_url` | localhost:27017 | 192.168.1.83:27017 |
| `redis_url` | localhost:6379 | 192.168.1.83:6379 |
| `default_timeout` | 30s | 60s |
| `e2e_timeout` | 300s | 600s |

### Debugging Configuration

```bash
# Print current configuration
python test_config.py
```

### Migration Guide

**Before** (scattered configuration):

```python
# In test file
API_URL = os.getenv("API_URL", "http://192.168.1.5:8080")  # ❌ Hardcoded
```

**After** (centralized):

```python
# In test file
from test_config import API_URL  # ✅ Single source of truth
```

### Benefits

✅ **Single Source of Truth**: One file to update
✅ **Environment Aware**: Automatically switches based on mode
✅ **Type Safe**: Centralized validation
✅ **Easy Debugging**: `python test_config.py` shows all settings
✅ **No Duplication**: DRY principle
