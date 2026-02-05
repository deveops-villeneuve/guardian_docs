# 📅 Planning & Roadmap - Source Map

> Mapping between Planning documentation and source code

## Sprint Management

| Component | Source Path | Description |
|-----------|-------------|-------------|
| **Project Config** | `pyproject.toml` | Project metadata |
| **Version** | `src/guardian_agent/__init__.py` | Version tracking |
| **Changelog** | `CHANGELOG.md` | Release history |
| **Requirements** | `requirements.txt` | Python dependencies |

## Architecture Inventory

| Script | Source Path |
|--------|-------------|
| Source Scanner | `utils/architecture_inventory/01_scan_source.py` |
| Docs Scanner | `utils/architecture_inventory/02_scan_docs.py` |
| Component Mapper | `utils/architecture_inventory/03_map_components.py` |
| Dashboard Generator | `utils/architecture_inventory/04_generate_dashboard.py` |
| Maturity Calculator | `utils/architecture_inventory/05_calculate_maturity.py` |
| Gap Finder | `utils/architecture_inventory/06_find_gaps.py` |
| Doc Maturity | `utils/architecture_inventory/07_doc_maturity.py` |
| Doc Dashboard | `utils/architecture_inventory/08_generate_doc_dashboard.py` |
| Pipeline Runner | `utils/architecture_inventory/run_all.py` |

## Core Source Modules

| Module | Source Path | Lines |
|--------|-------------|-------|
| Guardian Agent | `src/guardian_agent/` | Core engine |
| AI Agent | `src/guardian_agent/ai_agent/` | Neural core |
| API Layer | `src/guardian_agent/api/` | REST endpoints |
| Scanners | `src/guardian_agent/scanners/` | Multi-cloud |
| Defense | `src/guardian_agent/defense/` | GDS system |
| Tasks | `src/guardian_agent/tasks/` | Celery workers |
| Clients | `src/guardian_agent/clients/` | External APIs |

## CLI Source Modules

| CLI | Source Path |
|-----|-------------|
| Python CLI | `src/guardian_cli/` |
| Go CLI | `src/guardian_cli_go/` |
| Antigravity | `src/antigravity/` |

## Testing Infrastructure

| Component | Source Path |
|-----------|-------------|
| Test Config | `pytest.ini` |
| Test Fixtures | `tests/conftest.py` |
| Integration Tests | `tests/integration/` |
| Unit Tests | `tests/unit/` |
| E2E Tests | `tests/e2e/` |

## Deployment Planning

| Artifact | Source Path |
|----------|-------------|
| Kubernetes | `k8s/` |
| Podman | `deploy/podman/` |
| Dockerfiles | `docker/` |
| Scripts | `scripts/` |

## Configuration Sources

| Config | Source Path |
|--------|-------------|
| Settings | `src/guardian_agent/config/settings.py` |
| Environment | `src/guardian_agent/config/environment.py` |
| Secrets | `src/guardian_agent/config/secrets.py` |

## Related Documentation

- Sovereign Codex: `The_Sovereign_Codex/Vol_09_Planning_Scrolls/`
- Implementation Plan: `Project_Documentations/10_Planning/`

---

*Source Truth Mapping for Planning & Roadmap domain*
