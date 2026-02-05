---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_80801d_SEQUENCE_DIAGRAMS"
original_path: "Project_Documentations/07_Components/mcp/SEQUENCE_DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Sequence Diagrams

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/mcp/SEQUENCE_DIAGRAMS.md`*

---

# 🔌 MCP Server - Sequence Diagrams

> Diagramas de sequência do Model Context Protocol Server

---

## 1. MCP Tool Discovery

```mermaid
sequenceDiagram
    autonumber
    participant AI as AI Agent (Claude/Cursor)
    participant Client as MCP Client
    participant Server as MCP Server
    participant Registry as Tool Registry

    AI->>Client: Initialize MCP connection
    Client->>Server: Connect (stdio/HTTP)
    Server->>Registry: get_available_tools()
    Registry-->>Server: tools[]

    Server-->>Client: {
        Note right of Server: capabilities: {tools},<br/>serverInfo: {name, version}
    }

    Client->>Server: tools/list
    Server->>Registry: list_tools()
    Registry-->>Server: [scan_aws, check_compliance, generate_report, ...]

    Server-->>Client: {tools: [{name, description, inputSchema}, ...]}
    Client-->>AI: Available tools registered

    Note over AI,Registry: AI can now call tools
```

---

## 2. Scan Tool Execution

```mermaid
sequenceDiagram
    autonumber
    participant AI as AI Agent
    participant MCP as MCP Server
    participant Logic as Scan Logic
    participant Scanner as Scanner Engine
    participant AWS as AWS/LocalStack
    participant DB as MongoDB

    AI->>MCP: tools/call {name: "scan_aws", arguments: {...}}
    MCP->>MCP: Validate input schema

    alt Invalid input
        MCP-->>AI: {error: "Invalid arguments"}
    end

    MCP->>Logic: execute_scan(params)
    Logic->>Logic: Determine tier (demo/pro/enterprise)

    alt Demo tier
        Logic->>Scanner: scan(endpoint: LocalStack)
    else Pro/Enterprise
        Logic->>Scanner: scan(endpoint: AWS)
    end

    Scanner->>AWS: API calls
    AWS-->>Scanner: resources
    Scanner->>Scanner: Analyze findings
    Scanner-->>Logic: findings[]

    Logic->>DB: Store findings
    Logic->>Logic: Format response
    Logic-->>MCP: {findings, summary}

    MCP-->>AI: {content: [{type: "text", text: JSON(result)}]}
```

---

## 3. Compliance Check Flow

```mermaid
sequenceDiagram
    autonumber
    participant AI as AI Agent
    participant MCP as MCP Server
    participant Compliance as Compliance Tools
    participant Calculator as Compliance Calculator
    participant DB as MongoDB

    AI->>MCP: tools/call {name: "check_compliance", arguments: {framework: "cis"}}
    MCP->>Compliance: check(framework)

    Compliance->>DB: GET findings(account_id)
    DB-->>Compliance: findings[]

    Compliance->>Calculator: calculate_score(findings, framework)
    Calculator->>Calculator: Map findings to controls

    loop For each control
        Calculator->>Calculator: Check if passing
        Calculator->>Calculator: Calculate weight
    end

    Calculator->>Calculator: Aggregate score
    Calculator-->>Compliance: {score: 85, passing: 42, failing: 8}

    Compliance-->>MCP: compliance_result
    MCP-->>AI: {content: "Compliance score: 85%..."}
```

---

## 4. Report Generation Flow

```mermaid
sequenceDiagram
    autonumber
    participant AI as AI Agent
    participant MCP as MCP Server
    participant Report as Report Tools
    participant Generator as Report Generator
    participant Template as Template Engine
    participant Storage as File Storage

    AI->>MCP: tools/call {name: "generate_report", arguments: {format: "pdf"}}
    MCP->>Report: generate(params)

    Report->>Generator: create_report(type, format)
    Generator->>Generator: Gather data
    Generator->>Template: load_template(type)
    Template-->>Generator: template

    Generator->>Generator: Populate template
    Generator->>Generator: Generate charts
    Generator->>Generator: Render to format

    alt PDF
        Generator->>Generator: PDF rendering
    else JSON
        Generator->>Generator: JSON serialization
    else CSV
        Generator->>Generator: CSV export
    end

    Generator->>Storage: Save report
    Storage-->>Generator: file_path
    Generator-->>Report: {path, size, format}

    Report-->>MCP: result
    MCP-->>AI: {content: "Report generated at /path/to/report.pdf"}
```

---

## 5. Batch Processing Flow

```mermaid
sequenceDiagram
    autonumber
    participant AI as AI Agent
    participant MCP as MCP Server
    participant Batch as Batch Processor
    participant Queue as Task Queue
    participant Workers as Worker Pool
    participant DB as MongoDB

    AI->>MCP: tools/call {name: "batch_scan", arguments: {accounts: [...]}}
    MCP->>Batch: process_batch(accounts)

    Batch->>Batch: Create batch_id
    Batch->>DB: INSERT batch {status: "processing"}

    loop For each account
        Batch->>Queue: enqueue(account)
    end

    Batch-->>MCP: {batch_id, status: "queued", count: N}
    MCP-->>AI: "Batch scan started..."

    par Worker execution
        Workers->>Queue: Dequeue
        Workers->>Workers: Execute scan
        Workers->>DB: UPDATE batch progress
    end

    Note over AI,DB: AI can poll for progress
    AI->>MCP: tools/call {name: "batch_status", arguments: {batch_id}}
    MCP->>DB: GET batch
    DB-->>MCP: batch_status
    MCP-->>AI: {completed: 5, total: 10, results: [...]}
```

---

## Estrutura de Arquivos

```
src/mcp/
├── __init__.py
├── server.py                    # Entry point
├── core_server.py               # MCP protocol (Diagram 1)
├── http_app.py                  # HTTP transport
├── config.py                    # Settings
├── demo.py                      # Demo mode
├── logic/
│   ├── __init__.py
│   └── scan_logic.py            # Diagram 2
├── tools/
│   ├── __init__.py
│   ├── scan_tools.py            # Diagram 2
│   ├── compliance_tools.py      # Diagram 3
│   └── report_tools.py          # Diagram 4
├── utils/
│   ├── batch/
│   │   └── models.py            # Diagram 5
│   └── aws_helpers.py
└── data/
    └── mock_data.json           # Demo data
```
