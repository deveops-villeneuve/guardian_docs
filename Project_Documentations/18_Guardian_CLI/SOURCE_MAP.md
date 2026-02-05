# 🖥️ Guardian CLI - Source Map

> Mapping between CLI Documentation and source code

## Python CLI Engine

| Component | Source Path | Description |
|-----------|-------------|-------------|
| **Main CLI** | `src/guardian_cli/` | Python CLI entry |
| **TUI** | `src/guardian_cli/tui/` | Textual interface |
| **Commands** | `src/guardian_cli/commands/` | CLI command modules |
| **Output** | `src/guardian_cli/output/` | Rich output formatting |

## Go CLI Engine

| Component | Source Path | Description |
|-----------|-------------|-------------|
| **Main CLI** | `src/guardian_cli_go/` | Go CLI entry |
| **TUI** | `src/guardian_cli_go/internal/tui/` | Bubble Tea TUI |
| **Commands** | `src/guardian_cli_go/cmd/` | Cobra commands |
| **Internal** | `src/guardian_cli_go/internal/` | Internal packages |

## Commands Reference

| Command | Python Source | Go Source |
|---------|---------------|-----------|
| scan | `src/guardian_cli/commands/scan.py` | `src/guardian_cli_go/cmd/scan/` |
| auth | `src/guardian_cli/commands/auth.py` | `src/guardian_cli_go/cmd/auth/` |
| pulse | - | `src/guardian_cli_go/cmd/pulse/` |
| tui | `src/guardian_cli/commands/tui.py` | `src/guardian_cli_go/cmd/tui/` |

## Tier System

| Tier | Source Path |
|------|-------------|
| Tier Manager | `src/guardian_cli_go/internal/tier/manager.go` |
| Tier Config | `src/guardian_cli_go/internal/tier/config.go` |
| Ascension | `src/guardian_cli_go/internal/tier/ascension.go` |

## Matrix Protocol

| Component | Source Path |
|-----------|-------------|
| Event Bus | `src/guardian_cli_go/internal/matrix/event.go` |
| Service | `src/guardian_cli_go/internal/matrix/service.go` |
| Pulse Init | `src/guardian_cli_go/internal/matrix/pulse.go` |

## Related Documentation

- Sovereign Codex: `The_Sovereign_Codex/Vol_13_CLI_Compendium/`

---

*Source Truth Mapping for CLI Documentation domain*
