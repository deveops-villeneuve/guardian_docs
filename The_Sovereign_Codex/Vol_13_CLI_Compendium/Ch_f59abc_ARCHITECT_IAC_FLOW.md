---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_f59abc_ARCHITECT_IAC_FLOW"
original_path: "Project_Documentations/18_Guardian_CLI/ARCHITECT_IAC_FLOW.md"
migration_date: "2026-01-31"
---

# Architect Iac Flow

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/ARCHITECT_IAC_FLOW.md`*

---

# 🏗️ Guardian Architect: Fluxo de IaC (Infrastructure as Code)

> **"O Construtor que traduz intenção em realidade soberana."**

Este documento detalha o fluxo técnico do módulo **Architect**, responsável pela ingestão de estados de infraestrutura e sua transmutação em múltiplos formatos de Código (Terraform, CloudFormation, AWS CLI).

---

## 1. O Fluxo de Transmutação (The Flow)

O processo ocorre em três fases distintas: **Ingestão**, **Transmutação** e **Materialização**.

```mermaid
sequenceDiagram
    autonumber
    participant User as User (DevOps)
    participant CLI as Guardian CLI
    participant Parser as CSV/State Parser
    participant Generator as IaC Generator
    participant Files as Output Files

    Note over User, Files: Fase 1: Ingestão da Realidade (Import)

    User->>CLI: guardian-cli architect import --file infra.csv (ou state)
    CLI->>Parser: Parse(Input)
    
    alt is CSV (Planilha)
        Parser->>Parser: Ler colunas (LogicID, Type, Params)
    else is TFState (Future)
        Parser->>Parser: Ler resources[], instances, attributes
    end

    Parser-->>CLI: ArchitectPlan (Struct Interna)

    Note over User, Files: Fase 2: Transmutação (Generate)

    CLI->>Generator: Generate(Plan, Format)
    
    par Parallel Generation
        Generator->>Generator: Build Terraform Modules (00_provider.tf, 10_network.tf...)
        Generator->>Generator: Build CloudFormation (template.yaml)
        Generator->>Generator: Build AWS CLI Scripts (install.sh)
    end

    Note over User, Files: Fase 3: Materialização (Output)

    Generator-->>CLI: Map[Filename]Content
    CLI->>Files: Write Files to Disk
    
    Files-->>User: ✅ Código Gerado com Sucesso!
```

---

## 2. Componentes Técnicos

A arquitetura reside em `src/guardian_cli_go/internal/architect/`.

### 2.1 Parser (`parser.go`)

Responsável por normalizar a entrada. Atualmente capaz de ler Planilhas CSV (padrão "Ent") e mapeá-las para a struct interna `ArchitectPlan`.

* **Capacidade Futura:** Ingestão direta de arquivos `.tfstate` para reconstrução de módulos.

### 2.2 Generator (`generator.go`)

O núcleo poliglota. Recebe um `ArchitectPlan` agnóstico e o converte para a linguagem de destino solicitada.

#### Suporte de Saída

1. **Terraform (`.tf`):** Gera código HCL modularizado (Network, Compute, Security, Data). Inclui blocos `import {}` para facilitar a adoção de recursos existentes.
2. **CloudFormation (`template.yaml`):** Gera um template YAML único e compatível com AWS Native.
3. **AWS CLI (`install.sh`):** Gera scripts Bash executáveis para provisionamento imperativo.

---

## 3. Estrutura de Comandos

O acesso a estas capacidades é feito via CLI:

```bash
# Importar e Converter (CSV -> Terraform)
guardian-cli architect import --file infra.csv --format terraform

# Exportar Realidade (AWS -> Multi-Format Bundle)
guardian-cli architect export --all
# Gera:
# ├── infrastructure.csv
# ├── terraform/ (Módulos .tf)
# ├── cloudformation/ (template.yaml)
# └── scripts/ (install.sh)
```

---

## 4. Onde Encontrar o Código

* **CLI Entrypoint:** `src/guardian_cli_go/cmd/guardian-cli/architect_cmd.go`
* **Lógica Interna:** `src/guardian_cli_go/internal/architect/*.go`
