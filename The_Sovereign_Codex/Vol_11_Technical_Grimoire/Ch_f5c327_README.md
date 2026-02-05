---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_f5c327_README"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/bot/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/bot/README.md`*

---

# Bot Layer - Slack/Discord Integration

> **Layer**: Presentation (01)
> **Technology**: Python
> **Status**: Planned

---

## Overview

Camada de integração com plataformas de chat (Slack, Discord, Teams) para operações de segurança via conversação.

## Planned Features

| Feature | Platform | Description |
|---------|----------|-------------|
| `/guardian scan` | Slack | Trigger scan on-demand |
| `/guardian status` | Slack | Status da conta AWS |
| `/guardian decree list` | Slack | Listar decretos ativos |
| `/guardian alert` | All | Receber alertas de segurança |
| `/guardian remediate` | All | Aprovar remediações |

## Architecture (Planned)

```
src/bot/
├── slack/
│   ├── bot.py         # Slack Bolt handler
│   ├── commands/      # Slash commands
│   └── modals/        # Interactive modals
├── discord/
│   └── bot.py         # Discord.py handler
└── common/
    └── formatters.py  # Message formatters
```

## Integration Points

- **MCP Server**: Core functionality via tools
- **Decrees API**: `/api/decrees`
- **Scanner API**: `/api/scanner`
- **Notifications**: SNS/SES integration

## Related Documentation

- [MCP_ROADMAP.md](../../../../../src/mcp/MCP_ROADMAP.md) - Fase 11+
- `FRONTEND_IMPLEMENTATION_PLAN.md`

---

*Part of Guardian Agent Enterprise - Presentation Layer (Future)*
