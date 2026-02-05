---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_4cee03_17_PILLAR_CONNECTIONS"
original_path: "Project_Documentations/00_ROOT/17_PILLAR_CONNECTIONS.md"
migration_date: "2026-01-31"
---

# 17 Pillar Connections

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/17_PILLAR_CONNECTIONS.md`*

---

# 🔗 Pillar Connections - Mapa de Dependências

> **Como os 17 pilares se conectam e propagam mudanças**

---

## 🌳 Árvore de Dependências

```mermaid
flowchart TD
    subgraph CONSTITUTIONAL["🔴 Constitucionais"]
        ROOT[00_ROOT<br>Núcleo]
        FFM[01_FFM<br>Releases]
        GENESIS[14_Genesis<br>Origin]
    end

    subgraph SOURCE["📦 Código Fonte"]
        SRC[01_Source<br>src/**]
    end

    subgraph DERIVED["🔵 Derivados do Código"]
        TEST[02_Testing<br>Tests]
        ARCH[03_Architecture<br>TOGAF]
        INFRA[03_infrastructure<br>K8s/Podman]
        ASIS[04_As_Is<br>Snapshot]
        COMP[07_Components<br>API/Scanner]
        TECH[08_Technical<br>Standards]
    end

    subgraph DESIGN["🎨 Design"]
        DESIGN5[05_Design<br>UI Patterns]
        GUIDES[09_Guides<br>How-to]
    end

    subgraph PLANNING["📋 Planejamento"]
        PLAN[10_Planning<br>Backlog]
        REPORTS[11_Reports<br>Análises]
        HIST[13_Historical<br>Archive]
    end

    subgraph DATA["📊 Data Layer"]
        HORUS[12_Horus<br>21K Schemas]
        ISIS[16_Mockups_ISIS<br>21K Mocks]
    end

    subgraph KNOWLEDGE["🧠 Conhecimento"]
        KNOW[15_Knowledge<br>AI Docs]
        CYCLES[06_Cycles<br>History]
    end

    %% ROOT connections
    ROOT -->|propagates| FFM
    ROOT -->|propagates| GENESIS
    ROOT -->|triggers| SRC

    %% FFM connections
    FFM -->|propagates| PLAN

    %% Source connections
    SRC -->|propagates| TEST
    SRC -->|propagates| ARCH
    SRC -->|propagates| ASIS
    SRC -->|propagates| COMP
    SRC -->|propagates| TECH

    %% Architecture chain
    ARCH -->|propagates| INFRA
    ARCH -->|propagates| DESIGN5
    ARCH -->|propagates| TECH

    %% Design chain
    DESIGN5 -->|propagates| GUIDES
    TECH -->|propagates| GUIDES

    %% Testing chain
    TEST -->|propagates| REPORTS
    REPORTS -->|propagates| HIST

    %% Data chain
    HORUS -->|generates| ISIS
```

---

## 📋 Matriz de Dependências

| Pilar | Depende de | Propaga para |
|-------|------------|--------------|
| `00_ROOT` | - | 01_FFM, 14_Genesis |
| `01_FFM` | 00_ROOT | 10_Planning |
| `01_Source` | 00_ROOT | 02, 03, 04, 07, 08 |
| `02_Testing` | 01_Source | 11_Reports |
| `03_Architecture` | 01_Source | 03_infra, 05, 08 |
| `03_infrastructure` | 03_Architecture | - |
| `04_As_Is` | 01_Source | - |
| `05_Design` | 03_Architecture | 09_Guides |
| `06_Cycles` | - | - (tracking only) |
| `07_Components` | 01_Source | 08_Technical |
| `08_Technical` | 01_Source, 03_Arch | 09_Guides |
| `09_Guides` | 05, 08 | - |
| `10_Planning` | 01_FFM | - |
| `11_Reports` | 02_Testing | 13_Historical |
| `12_Horus` | - | 16_ISIS (auto) |
| `13_Historical` | 11_Reports | - |
| `14_Genesis` | 00_ROOT | - |
| `15_Knowledge` | - | - (aggregate) |
| `16_ISIS` | 12_Horus | - (auto) |

---

## 🔄 Fluxos de Propagação

### Fluxo de Release

```
00_ROOT → 01_FFM → 10_Planning
    ↓
14_Genesis
```

### Fluxo de Código

```
01_Source → 02_Testing → 11_Reports → 13_Historical
    ↓
03_Architecture → 03_infrastructure
    ↓               ↓
05_Design → 09_Guides
    ↓
07_Components → 08_Technical
```

### Fluxo de Schemas

```
botocore → 12_Horus → 16_ISIS → MockSandbox
```

---

## 🎯 Regras de Propagação

1. **Mudança no ROOT** → Atualiza FFM e Genesis
2. **Mudança no código-fonte** → Atualiza Testing, Architecture, Components
3. **Mudança em schemas botocore** → Regenera Horus e ISIS
4. **Mudança em testes** → Atualiza Reports

---

## 📚 Referências

- [01_TRUTH_DIRECTIVE.md](./01_TRUTH_DIRECTIVE.md) - Lei de sincronização
- [pillar_dependencies.yaml](../../utils/00_docs/pillar_dependencies.yaml) - Configuração técnica
- [run_cycle.py](../../utils/00_docs/run_cycle.py) - Orquestrador de ciclo

---

*Atualizado: 2026-01-02 | Release 06*
