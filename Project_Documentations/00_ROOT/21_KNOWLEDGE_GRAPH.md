# 🗺️ GRAFO DE CONHECIMENTO - Guardian Agent Enterprise

> **Issue**: #397 | **Atualizado**: 2026-01-31

---

## 📊 Grafo de Pilares

```mermaid
graph TD
    subgraph NÚCLEO["🔴 NÚCLEO CRÍTICO"]
        ROOT["00_ROOT<br/>Navegação"]
        TESTING["03_Testing<br/>43,860 arquivos"]
        ARCH["04_Architecture<br/>TOGAF"]
        COMP["07_Components<br/>API/Scanner/MCP"]
        HORUS["12_Schema_Horus<br/>21K schemas"]
        ISIS["16_Mockups_ISIS<br/>Mirror World"]
    end

    subgraph CÓDIGO["💻 src/ (15 componentes - 100%)"]
        GA["guardian_agent<br/>1,420 Python"]
        CLI_GO["guardian_cli_go<br/>442 Go"]
        API["api<br/>114 Python"]
        MCP["mcp<br/>56 Python"]
        TG["telegram_bot<br/>19 Python"]
        AG["antigravity<br/>17 Go"]
        GDS["gds<br/>3 Python"]
        REM["remediation<br/>5 bash"]
        GMB["guardian_master<br/>Go"]
        BOT["bot<br/>Go flags"]
        WEB["web<br/>Python"]
        GAE["guardian_enterprise<br/>Multi"]
    end

    subgraph INFRA["🏗️ INFRAESTRUTURA"]
        PODMAN["infrastructure/podman<br/>Sovereign Cell"]
        K8S["infrastructure/kubernetes<br/>K8s Manifests"]
    end

    %% Conexões do Núcleo
    ROOT --> TESTING
    ROOT --> ARCH
    ROOT --> COMP
    ARCH --> HORUS
    COMP --> ISIS
    
    %% Conexões com Código
    COMP --> GA
    COMP --> CLI_GO
    COMP --> API
    COMP --> MCP
    COMP --> TG
    GA --> GDS
    GA --> REM
    CLI_GO --> AG
    
    %% Conexões com Infra
    ARCH --> PODMAN
    ARCH --> K8S
```

---

## 🔗 Matriz de Conexões

| De | Para | Tipo |
|----|------|------|
| 00_ROOT | 03_Testing | Governa |
| 00_ROOT | 04_Architecture | Governa |
| 00_ROOT | 07_Components | Governa |
| 04_Architecture | 12_Schema_Horus | Documenta |
| 07_Components | 16_Mockups_ISIS | Implementa |
| 07_Components | src/ | Código |
| 04_Architecture | infrastructure/ | Deploy |
| 03_Testing | Vol_06_Testing | Espelha |

---

## 🧭 Fluxo de Navegação

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│   .cursorrules  ─────────────────────────────────────────┐  │
│        │                                                  │  │
│        ▼                                                  │  │
│   00_ROOT                                                 │  │
│        │                                                  │  │
│   ┌────┼────┬────────────┬─────────────┐                 │  │
│   ▼    ▼    ▼            ▼             ▼                 │  │
│ 03_   04_   07_         12_           16_                │  │
│ Test  Arch  Comp        Horus         ISIS               │  │
│   │    │     │            │             │                │  │
│   │    │     └────────────┼─────────────┘                │  │
│   │    │                  │                              │  │
│   │    └──────────────────┤                              │  │
│   │                       │                              │  │
│   └───────────────────────┘                              │  │
│              │                                           │  │
│              ▼                                           │  │
│         src/ + tests/ + infrastructure/                  │  │
│                                                          │  │
└──────────────────────────────────────────────────────────┘
```

---

## 📁 Hierarquia por Volume de Arquivos

```
03_Testing ████████████████████████████████████████ 43,860
02_01_Zero_Day_Genesis ████████ 3,279
16_Mockups_ISIS ███ 1,226
12_Schema_Horus ███ 1,224
21_Mockups_RA_AWS ███ 1,223
17_Decree_Schema █ 676
19_Mockups_THOTH █ 658
02_Source_Code ▏ 322
04_Architecture ▏ 92
00_ROOT ▏ 41
```

---

*Grafo atualizado: 2026-01-31 | Issue #397*
