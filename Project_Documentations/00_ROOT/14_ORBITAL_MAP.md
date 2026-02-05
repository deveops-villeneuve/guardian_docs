# 🛰️ The Orbital Map (Satellite Systems Registry)

> **"What is not mapped, cannot be governed."**

This document creates the **"16th Pillar"** (or extends the root) to govern the "Satellite Systems" - everything that floats outside the `src` (Habitation) and `Project_Documentations` (Library).

## 🌌 The Galaxy Map

| System (Folder/File) | Classification | Audit Status | Owner Pillar |
|---|---|---|---|
| `infrastructure/` | **CRITICAL** | 🟡 Partial | `03_Architecture` |
| `scripts/` | UTILITY | 🔴 DARK (47 items) | `08_Technical` |
| `utils/` | UTILITY | 🟢 Managed | `08_Technical` |
| `podman-guardian-mini/` | DEPLOYMENT | 🟡 Partial | `03_Architecture` |
| `podman-guardian-aws-full-deploy/` | DEPLOYMENT | 🟡 Partial | `03_Architecture` |
| `backups/` | ARTIFACT | ⚪ Ignored | `11_Reports` |
| `certs/` | SECURITY | 🔴 SENSITIVE | `03_Architecture` |
| `examples/` | REFERENCE | 🟢 Low Risk | `09_Guides` |
| `.github/` | PIPELINE | 🟢 Managed | `03_Architecture` |
| `mirror_tests_to_docs.py` | TOOL | 🟢 Core | `02_Testing` |
| `run_*.sh` | TOOL | 🟡 Scatterred | `02_Testing` |

## 🛡️ The Directive of Satellites

1. **The Passport Law (`README.md`)**:
    * Every Satellite Folder (`infrastructure`, `scripts`, `utils`, etc.) MUST have a `README.md` at its root.
    * This README must explain: **What is this? Why is it here? Who uses it?**

2. **The Gravity Well (Centralization)**:
    * We should aim to reduce satellites.
    * *Example*: `run_*.sh` scripts could be moved to `scripts/testing/`.
    * *Example*: `podman-*` folders could be consolidated into `infrastructure/deployments/`.

3. **The Scan**:
    * The `verify_docs_integrity.py` script will be updated to audit `SATELLITE_ROOTS` as well.

---
*Created by The Guardian Architect*

---

## 📁 Source Truth References

- Core Engine: `src/guardian_agent/`
- Config: `src/guardian_agent/config/`
- Codex: `The_Sovereign_Codex/`

*Updated: 2026-02-01 | Sprint 52*
