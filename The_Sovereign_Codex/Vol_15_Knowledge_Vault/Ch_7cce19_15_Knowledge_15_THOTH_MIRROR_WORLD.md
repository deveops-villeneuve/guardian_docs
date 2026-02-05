---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_7cce19_15_Knowledge_15_THOTH_MIRROR_WORLD"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_15_THOTH_MIRROR_WORLD.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 15 Thoth Mirror World

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_15_THOTH_MIRROR_WORLD.md`*

---

# 15 - Thoth Mirror World (GCP Simulation)

> High-Fidelity GCP Simulation Framework | Phase 4 | January 2026

## Purpose

**Project Thoth** is the "Mirror World" for Google Cloud Platform. Unlike AWS (LocalStack), GCP lacks a comprehensive local emulator. Thoth fills this gap by simulating GCP APIs using a MongoDB backend, enabling offline development, testing, and AI training specifically for Guardian Agent Scanners.

---

## 🏗️ Architecture

### 1. The Dual-Core Session

The `ThothSession` (`src/guardian_agent/thoth/session.py`) acts as the gateway. It transparently switches between:

- **Real Mode**: Uses `google.cloud` SDKs with ADC (Application Default Credentials).
- **Mock Mode**: Returns `MongoMockProvider` when `GUARDIAN_GCP_MOCK=true`.

### 2. MongoMockProvider

Located in `src/guardian_agent/thoth/provider.py`, this provider:

- **Mimics Client Libraries**: Exposes methods like `list_buckets()`, `list_service_accounts()`.
- **Attribute Access**: Returns `MockObject` wrappers allowing component access via attributes (`bucket.name`) or headers (`bucket['name']`).
- **CamelCase Auto-Conversion**: Automatically maps Python snake_case attributes to GCP JSON camelCase fields (e.g., `storage_class` -> `storageClass`).

### 3. Persistence Layer (MongoDB)

- **Database**: `thoth_mirror` (default).
- **Collection**: `resources`.
- **Schema**:

    ```json
    {
        "service": "storage",
        "kind": "buckets",
        "project": "thoth-mirror-project",
        "region": "global",
        "data": { ...GCP JSON Discovery Format... }
    }
    ```

---

## 🛠️ Implementation Details

### Mock Objects

Scanners expect objects, not dicts. `MockObject` provides:

- Recursive attribute access (`obj.field.subfield`).
- Dictionary-like behavior (`obj.get('field')`, `obj['field']`).
- Iterables support (list of objects).

### Environment Configuration

- `GUARDIAN_GCP_MOCK`: Set to `true` to enable Thoth.
- `MONGO_URI`: Backend connection string (default: `mongodb://localhost:27017`).
- `GUARDIAN_TEST_MODE`: Must be `real` for integration tests to allow DB connection.

---

## 🧪 Testing Strategy

### Integration Tests

Location: `tests/integration/gcp/`

- **GCSScanner**: Verifies detection of Public Buckets and UBLA settings.
- **IAMScanner**: Verifies listing of Service Accounts and Key detection.
- **Execution**:

    ```bash
    GUARDIAN_TEST_MODE=real poetry run pytest tests/integration/gcp/test_thoth_integration.py
    ```

### Unit Tests

Location: `tests/unit/src/guardian_agent/thoth/`

- Verifies `MockObject` behavior.
- Verifies `ThothSession` switching logic.

---

## 🔄 Workflow

1. **Seed Data**: Load JSON mockups into MongoDB using `src/guardian_agent/utils/seed_thoth_resources.py`.
2. **Run Scanner**: Execute Guardian Agent command with Mock Mode enabled.
3. **Verify**: Check Scanner output against expected Seed Data.

> "As above, so below." - The Thoth Philosophy
