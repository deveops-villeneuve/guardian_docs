# MCP Layer - Model Context Protocol

> **Layer**: Presentation (01)
> **Technology**: Python + MCP Protocol
> **Project**: `src/mcp`

---

## Overview

Guardian MCP Server expõe as funcionalidades do Guardian Agent via Model Context Protocol para integração com LLMs (Claude, GPT, etc).

## Tools Disponíveis

### Fase 1-4 (Implementadas)

| Tool | Namespace | Descrição |
|------|-----------|-----------|
| `scan` | scanner | Scan de recursos AWS |
| `compliance` | scanner | Avaliação de compliance |
| `findings` | scanner | Listar findings |
| `analyze` | analyze | Análise profunda de recursos |
| `report` | analyze | Gerar relatórios |
| `state` | analyze | Estado da conta AWS |
| `decree.search` | decree | Buscar decretos |
| `decree.get` | decree | Obter decreto por ID |
| `decree.stats` | decree | Estatísticas de decretos |
| `decree.evaluate` | decree | Avaliar recurso contra decreto |
| `decree.apply` | decree | Aplicar decreto |

### Fases Futuras (5-10)

- **5**: ISIS Mirror World Integration
- **6**: Threat Intelligence
- **7**: Attack Chain Analysis
- **8**: Cost Optimization
- **9**: Remediation Engine
- **10**: Policy as Code

## Architecture

```
src/mcp/
├── core_server.py    # MCP Server principal
├── tools/            # Implementação das tools
│   ├── scanner.py
│   ├── compliance.py
│   ├── findings.py
│   ├── analyze_resource.py
│   ├── generate_report.py
│   ├── account_state.py
│   └── decree.py
├── utils/            # Utilitários
└── logic/            # Business logic
```

## Related Documentation

- [MCP_ROADMAP.md](../../../../../src/mcp/MCP_ROADMAP.md)
- [src/mcp/README.md](../../../../../src/mcp/README.md)

---

*Part of Guardian Agent Enterprise - Presentation Layer*
