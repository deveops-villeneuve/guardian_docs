---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_4095fa_ANTIGRAVITY_CHEATSHEET"
original_path: "Project_Documentations/09_Guides/ANTIGRAVITY_CHEATSHEET.md"
migration_date: "2026-01-31"
---

# Antigravity Cheatsheet

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/ANTIGRAVITY_CHEATSHEET.md`*

---

# Antigravity TUI Cheatsheet

> Quick reference for the terminal user interface (future implementation)

## 📟 Dashboard Views

| Key | View | Description |
|-----|------|-------------|
| `1` | Overview | Cluster health, active tokens, decay status |
| `2` | Admission | Recent webhook decisions, blocked resources |
| `3` | Tokens | RBAC decay status, rehydration queue |
| `4` | Heritage | Heartbeat status, succession phase |
| `5` | Alerts | Recent notifications, severity filter |

## ⌨️ Global Commands

| Key | Action |
|-----|--------|
| `q` / `Ctrl+C` | Quit |
| `?` / `h` | Help |
| `r` | Refresh current view |
| `Tab` | Cycle between panels |
| `Enter` | Select/Expand item |
| `Esc` | Back/Cancel |

## 🔐 Token Management

| Key | Action |
|-----|--------|
| `t` | List all tracked tokens |
| `d` | Show decay details for selected token |
| `R` | Request rehydration (requires approval) |
| `x` | Revoke token immediately |

## 🚨 Break-Glass Commands

| Key | Action |
|-----|--------|
| `!` | Manual panic trigger |
| `Ctrl+P` | Quick isolation (XDP drop) |
| `Ctrl+U` | Unlock after panic (requires MFA) |

## 📊 Filters

| Key | Action |
|-----|--------|
| `/` | Search/Filter |
| `n` | Filter by namespace |
| `s` | Filter by severity |
| `c` | Filter by cluster |

## 💓 Heritage Commands

| Key | Action |
|-----|--------|
| `H` | Send manual heartbeat |
| `S` | View succession chain |
| `V` | View vault status |

## 🎨 Color Legend

| Color | Meaning |
|-------|---------|
| 🟢 Green | Healthy / Normal |
| 🟡 Yellow | Warning / Degraded |
| 🔴 Red | Critical / Action Required |
| 🔵 Blue | Informational |
| ⚪ Gray | Disabled / N/A |

## 📝 Quick Examples

```bash
# Start TUI
antigravity tui

# Start with specific cluster
antigravity tui --cluster horus-prime

# Start in read-only mode
antigravity tui --readonly

# Start with debug logging
antigravity tui --log-level debug
```

## 🔗 Related

- [Full Documentation](./README.md)
- [Sovereignty Manifest](./SOVEREIGNTY_MANIFEST.md)
- [Configuration Reference](../../src/antigravity/configs/sovereign.yaml)
