---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_0f1be6_jenkins_documentation"
original_path: "Project_Documentations/08_Technical/jenkins_documentation.md"
migration_date: "2026-01-31"
---

# Jenkins Documentation

> *From 📖 Grimório Técnico | Source: `Project_Documentations/08_Technical/jenkins_documentation.md`*

---

# Jenkins CI Infrastructure & Forensic Documentation

## 1. High-Level Architecture

The current Jenkins implementation runs on a centralized server (`192.168.1.48:8090`) operating directly on the host. It utilizes a shared Virtual Environment (`venv_jenkins`) for dependency management across granular pipeline jobs.

```mermaid
graph TD
    User[Developer] -->|Python Provisioning| API[Jenkins REST API]
    API -->|Inject XML| Jobs[Granular Jobs]

    subgraph Jenkins Server
        Jobs -->|Trigger| Job1[Guardian_API_Tests]
        Jobs -->|Trigger| Job2[Guardian_Scanner_Tests]
        Jobs -->|Trigger| Job3[Guardian_AI_Agent_Tests]

        Job1 --> Source[tests/unit/src/api]
        Job2 --> Source2[tests/unit/src/.../scanner]
        Job3 --> Source3[tests/unit/src/.../ai_agent]

        Source3 -->|Contains| ATDD[ATDD.md and Annotated Tests]
    end

    Source -->|Executes| Pytest[Pytest Runner]
    Pytest -->|Output| Reports[JUnit / HTML / Coverage]
```

## 2. Granular Pipeline Design (The Forensic Truth)

The monolithic `All_Unit_Tests` has been replaced by **6 focused jobs**, dynamically created by `jenkins/create_modular_jobs.py`.

| Job Name | Target Path (Filesystem) | Description |
| :--- | :--- | :--- |
| **Guardian_API_Tests** | `tests/unit/src/api` | FastAPI Endpoints |
| **Guardian_Scanner_Tests** | `tests/unit/src/guardian_agent/scanner` | AWS Scanners (EC2, S3, IAM, etc) |
| **Guardian_AI_Agent_Tests** | `tests/unit/src/guardian_agent/ai_agent` | AI Models, Workers, Auto-Remediation |
| **Guardian_Analyzer_Tests** | `tests/unit/src/guardian_agent/analyzer` | Compliance Logic |
| **Guardian_Core_Tests** | `tests/unit/src/guardian_agent` | Orchestrator, Database (Excludes submodules) |
| **Guardian_MCP_Tests** | `tests/unit/src/mcp` | Model Context Protocol |

### 2.1. Pipeline Parameters
Every pipeline exposes the following mandatory parameters:
*   **`TEST_MODE`**:
    *   `TOGETHER` (Default): Runs all tests in the target path in parallel/batch.
    *   `ONE_BY_ONE`: Iterates through every `test_*.py` file sequentially.
    *   `SINGLE_FILE`: Executes only the specific file chosen in `SINGLE_FILE_PATH`.
*   **`SINGLE_FILE_PATH`**: Dynamic Dropdown populated by Python globbing during job creation.
*   **`GENERATE_COVERAGE`**: Boolean/Checkbox (Default: `true`).

### 2.2. Strict 5-Stage Structure
Every pipeline adheres to a standardized 5-stage sequence: Checkout → Setup → Execute → Report → Cleanup.

## 3. Test Structure & ATDD Integration

The codebase enforces **Acceptance Test-Driven Development (ATDD)**.

### 3.1. Directory Structure
Tests are located in `tests/unit/src/...` mirroring the source code structure.
*   **Example**: `src/guardian_agent/ai_agent/models/anomaly_detector.py` is tested by `tests/unit/src/guardian_agent/ai_agent/models/test_anomaly_detector.py`.

### 3.2. ATDD Specifications
*   **`ATDD.md`**: Every test directory contains this file, defining 'Given-When-Then' scenarios.
*   **Markers**: Tests are annotated with `@pytest.mark.atdd("ID")` linking them to the spec.
*   **Verification**: The pipeline executes these tests using `pytest`, which respects these markers and configurations defined in `pytest.ini`.

## 4. Automation Lessons Learned (Technical Debt & Solutions)

### 4.1. Job Type Conflicts
*   **Issue**: Updating a Job type (Freestyle -> Pipeline) via XML fails.
*   **Fix**: `create_modular_jobs.py` performs a **Force Recreate** (`doDelete` -> `createItem`).

### 4.2. CSRF Handling ("Crumb")
*   **Issue**: REST API calls fail with 403.
*   **Fix**: Use `requests.Session()` to maintain `JSESSIONID` cookies alongside `Jenkins-Crumb`.

### 4.3. Shell Compatibility
*   **Issue**: `sh` steps fail on Debian/Ubuntu (Dash vs Bash).
*   **Fix**: Scripts are POSIX-compliant (e.g., using `case` instead of `[[`).

### 4.4. AVX/CPU Compatibility
*   **Issue**: TensorFlow/NumPy crash on legacy CI hardware (`SIGILL`).
*   **Fix**: `conftest.py` includes a probe (`probe_library`) that detects AVX support and mocks libraries if incompatible.

### 4.5. Remote Podman Deployment (CI/E2E)
*   **Context**: E2E tests run on a remote host (192.168.1.48).
*   **Issue**: `podman-compose` down causes "no such service" noise if services aren't running.
*   **Fix**: Dedicated `docker-compose.ci.yml` removes unused services (`flower`, `celery`) and disables host port bindings to prevent conflicts.
*   **Issue**: `HEALTHCHECK` warnings with Podman/Buildah default OCI format.
*   **Fix**: Explicitly set `BUILDAH_FORMAT=docker` in the build script.
*   **Issue**: Unprivileged User (Jenkins) failing execution.
*   **Fix**: Enabled user lingering (`loginctl enable-linger jenkins`) and configured `/etc/subuid` & `/etc/subgid` for rootless execution.
*   **Issue**: `podman-compose` env var syntax error (`ValueError`).
*   **Fix**: Changed `-e VAR` to `-e VAR=$VAR` format for podman-compose 1.3.0 compatibility.
