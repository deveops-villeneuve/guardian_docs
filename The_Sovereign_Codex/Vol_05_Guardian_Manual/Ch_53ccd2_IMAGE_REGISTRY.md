---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_53ccd2_IMAGE_REGISTRY"
original_path: "docs/operations/IMAGE_REGISTRY.md"
migration_date: "2026-01-31"
---

# Image Registry

> *From 📓 O Manual do Guardião | Source: `docs/operations/IMAGE_REGISTRY.md`*

---

# Guardian Container Image Registry

## Current Active Images (192.168.1.11:5000)

| Image | Tag | Status | Last Updated |
|-------|-----|--------|--------------|
| guardian-telegram | v1.4 | 🟢 Active | 2026-01-31 |
| guardian-api | v4.0 | 🟢 Active | 2026-01-30 |
| guardian-mcp | v1.1 | 🟢 Active | 2026-01-30 |
| guardian-panopticon | v1.0 | 🟢 Active | 2026-01-28 |
| guardian-isis-api | v1.0 | 🟢 Active | 2026-01-29 |
| guardian-agent | v4.0 | 🟢 Active | 2026-01-16 |

## Version History

### guardian-telegram

| Version | Date | Changes |
|---------|------|---------|
| v1.4 | 2026-01-31 | PDF/MD export fix + debug logging |
| ~~v1.3~~ | Deleted | PDF/MD export |
| ~~v1.2~~ | Deleted | SOC handlers with relative imports |
| ~~v1.1~~ | Deleted | Initial SOC handlers |
| ~~v1.0~~ | Deleted | Base bot |

### guardian-mcp

| Version | Date | Changes |
|---------|------|---------|
| v1.1 | 2026-01-30 | FastAPI dependency fix |
| ~~v1.0~~ | Deleted | Initial release |

## Cleanup Policy

- Keep only latest stable version per service
- Tag format: `v{major}.{minor}`
- Delete old versions after successful deploy

## Commands

```bash
# List images
ssh villeneuve@192.168.1.11 "podman images | grep guardian"

# Remove old image
ssh villeneuve@192.168.1.11 "podman rmi 192.168.1.11:5000/guardian-{service}:v{old}"

# Prune unused
ssh villeneuve@192.168.1.11 "podman image prune -f"
```
