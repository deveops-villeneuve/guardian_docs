# 🧠 Neural Core - Source Map

> Mapping between Neural Core documentation and source code

## AI Agent Core

| Component | Source Path | Description |
|-----------|-------------|-------------|
| **AI Agent** | `src/guardian_agent/ai_agent/` | Main AI orchestration |
| **Cells Engine** | `src/guardian_agent/ai_agent/cells/` | Cellular intelligence |
| **Streaming** | `src/guardian_agent/ai_agent/cells/streaming/` | Real-time streaming |
| **Gemini Client** | `src/guardian_agent/ai_agent/gemini_assistant.py` | Google Gemini integration |

## Plugin Architecture

| Plugin | Source Path | Purpose |
|--------|-------------|---------|
| Scanner Plugin | `src/guardian_agent/ai_agent/plugins/scanner.py` | Security scanning |
| Remediation Plugin | `src/guardian_agent/ai_agent/plugins/remediation.py` | Auto-fix |
| Analysis Plugin | `src/guardian_agent/ai_agent/plugins/analysis.py` | Finding analysis |
| Reporting Plugin | `src/guardian_agent/ai_agent/plugins/reporting.py` | Report generation |

## Cellular Components

| Cell | Source Path | Function |
|------|-------------|----------|
| Nucleus | `src/guardian_agent/ai_agent/cells/nucleus.py` | Central coordination |
| Mitochondria | `src/guardian_agent/ai_agent/cells/mitochondria.py` | Energy management |
| Membrane | `src/guardian_agent/ai_agent/cells/membrane.py` | I/O boundary |
| DNA | `src/guardian_agent/ai_agent/cells/dna.py` | Configuration genome |

## LLM Integration

| Provider | Source Path |
|----------|-------------|
| Vertex AI | `src/guardian_agent/ai_agent/providers/vertex.py` |
| OpenAI | `src/guardian_agent/ai_agent/providers/openai.py` |
| Anthropic | `src/guardian_agent/ai_agent/providers/anthropic.py` |
| LM Studio | `src/guardian_agent/ai_agent/providers/lm_studio.py` |

## Shadow Executor (Antigravity)

| Component | Source Path |
|-----------|-------------|
| Go Executor | `src/antigravity/` |
| Matrix Protocol | `src/antigravity/internal/matrix/` |
| Pulse Commands | `src/antigravity/cmd/pulse/` |
| TUI Interface | `src/antigravity/internal/tui/` |

## Narrative Cross-Reference

| Codex Concept | Implementation | Description |
|---------------|----------------|-------------|
| Genesis (Vol 01) | `src/guardian_agent/__init__.py` | Origin and initialization |
| Neural Core (Vol 02) | `src/guardian_agent/ai_agent/` | This module |
| Sovereign Shield (Vol 03) | `src/guardian_agent/defense/` | Defense integration |
| Terra Firma (Vol 04) | `src/guardian_agent/clients/` | Infrastructure |
| Guardian Manual (Vol 05) | `src/guardian_cli/` | CLI integration |

## Related Documentation

- Vertex Architecture: [VERTEX_AI_REFERENCE_ARCHITECTURE.md](./VERTEX_AI_REFERENCE_ARCHITECTURE.md)
- Shadow Executor: [SHADOW_EXECUTOR_ARCHITECTURE.md](./SHADOW_EXECUTOR_ARCHITECTURE.md)
- Sovereign Codex: `The_Sovereign_Codex/Vol_02_Neural_Core/`
- Architecture: `Project_Documentations/03_Architecture/`
- Technical: `Project_Documentations/08_Technical/`

---

*Source Truth Mapping for AI and Neural Plugins domain*
