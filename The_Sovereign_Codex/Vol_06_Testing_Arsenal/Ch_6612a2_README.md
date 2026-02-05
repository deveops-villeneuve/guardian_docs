---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_6612a2_README"
original_path: "Project_Documentations/03_Testing/00_unit/src/mcp/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/src/mcp/README.md`*

---

# 🔌 MCP Server - Unit Tests

> Caminho do Código: `tests/unit/src/mcp/`

## 📊 Visão Geral

O módulo `mcp` (Model Context Protocol) é o servidor MCP, contendo:

- **Tools**: Ferramentas expostas ao LLM
- **Utils**: Utilitários de formatação e validação

---

## 📂 Estrutura de Testes

```
tests/unit/src/mcp/
├── tools/                    # Testes de Ferramentas MCP
│   └── __pycache__/
└── utils/                    # Testes de Utilitários
    └── __pycache__/
```

---

## 📋 Arquivos de Teste

### Tools (`tools/`)

| Arquivo | Descrição |
|---------|-----------|
| `test_scan_tool.py` | Ferramenta de scan |
| `test_remediation_tool.py` | Ferramenta de remediação |
| `test_finding_tool.py` | Consulta de findings |
| `test_report_tool.py` | Geração de relatórios |
| `test_context_tool.py` | Context management |
| `test_analysis_tool.py` | Análise de compliance |
| `test_query_tool.py` | Queries ao banco |
| `test_action_tool.py` | Ações do agente |

### Utils (`utils/`)

| Arquivo | Descrição |
|---------|-----------|
| `test_schema_validator.py` | Validação de schemas |
| `test_formatters.py` | Formatadores de output |
| `test_context_manager.py` | Gerenciamento de contexto |
| `test_error_handler.py` | Tratamento de erros |
| `test_auth_utils.py` | Utilitários de auth |
| `test_config_loader.py` | Carregamento de config |

---

## 🧪 Executar Testes

```bash
# Todos os testes do MCP
pytest tests/unit/src/mcp/ -v

# Apenas tools
pytest tests/unit/src/mcp/tools/ -v

# Com cobertura
pytest tests/unit/src/mcp/ --cov=src/mcp --cov-report=html
```

---

## 📈 Métricas

- **Total de Testes**: 14+
- **Cobertura Atual**: ~75%
- **Target**: 75%

---

> Ver também: [tools/](./tools/) | [utils/](./utils/)
