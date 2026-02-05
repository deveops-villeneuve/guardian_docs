# 📚 Operator Guides - Source Map

> Mapping between Operator Guides and source code

## CLI Tools

| Tool | Source Path | Description |
|------|-------------|-------------|
| **Guardian CLI (Python)** | `src/guardian_cli/` | Python CLI engine |
| **Guardian CLI (Go)** | `src/guardian_cli_go/` | Go CLI engine |
| **TUI Interface** | `src/guardian_cli/tui/` | Textual TUI |
| **Go TUI** | `src/guardian_cli_go/internal/tui/` | Bubble Tea TUI |

## Configuration

| Component | Source Path |
|-----------|-------------|
| Config Manager | `src/guardian_agent/config/` |
| Settings Model | `src/guardian_agent/config/settings.py` |
| Secrets Manager | `src/guardian_agent/config/secrets.py` |
| Environment | `src/guardian_agent/config/environment.py` |

## Deployment Scripts

| Script | Source Path |
|--------|-------------|
| Podman Deploy | `deploy/podman/deploy_sovereign.sh` |
| K8s Manifests | `k8s/` |
| Docker Compose | `docker-compose.yml` |

## Operational Commands

| Command | CLI Source |
|---------|------------|
| `scan` | `src/guardian_cli_go/cmd/scan/` |
| `pulse` | `src/guardian_cli_go/cmd/pulse/` |
| `auth` | `src/guardian_cli_go/cmd/auth/` |
| `tui` | `src/guardian_cli_go/cmd/tui/` |

## Monitoring & Health

| Component | Source Path |
|-----------|-------------|
| Health Check | `src/guardian_agent/api/routes/health.py` |
| Metrics | `src/guardian_agent/metrics/` |
| Logging | `src/guardian_agent/logging/` |

## Related Documentation

- Sovereign Codex: `The_Sovereign_Codex/Vol_05_Guardian_Manual/`

---

*Source Truth Mapping for Operator Guides domain*
