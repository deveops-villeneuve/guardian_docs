---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_e234c1_README"
original_path: "Project_Documentations/18_Guardian_CLI/docs/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/docs/README.md`*

---

# Guardian CLI (Go)

Ferramenta de linha de comando em Go para análise de segurança e compliance AWS.

## Quick Start

```bash
# Build
go build -o dist/guardian-cli ./cmd/guardian-cli

# Listar categorias
./dist/guardian-cli categories

# Executar scan
./dist/guardian-cli scan --account 123456789012 --category compute

# Compliance check
./dist/guardian-cli compliance check --account 123456789012 --framework cis
```

## Comandos Disponíveis

| Comando | Descrição |
|---------|-----------|
| `scan` | Executar scans de segurança |
| `list` | Listar categorias, scanners, findings |
| `compliance` | Verificar compliance |
| `report` | Gerar relatórios |
| `validate` | Validar nomes de scanners |
| `describe` | Descrever um scanner |
| `categories` | Listar 29 categorias |

## Categorias (29)

```
guardian-cli categories

🛡️ Scanner Categories (29):
#   Category                       Scanners   Description
1   analytics                      30         Data analytics services
2   app_integration                23         Application integration
3   blockchain                     3          Blockchain services
4   business_applications          21         Business applications
5   business_productivity          8          Business productivity
6   compute                        49         Compute services
7   containers                     15         Container services
8   database                       30         Database services
9   developer_tools                39         Developer tools
10  end_user_computing             10         End user computing
11  financial                      5          Financial services
12  game_tech                      4          Game development
13  gen_ai                         7          Generative AI
14  iot                            18         IoT services
15  location                       6          Location services
16  machine_learning               64         ML/AI services
17  management                     121        Management & Governance
18  marketplace                    8          AWS Marketplace
19  media                          18         Media services
20  migration                      15         Migration services
21  mobile                         7          Mobile services
22  network                        22         Networking
23  resilience                     6          Resilience services
24  satellite                      2          Satellite services
25  security                       43         Security services
26  security_identity_compliance   28         Security, Identity & Compliance
27  storage                        27         Storage services
28  supply_chain                   2          Supply chain
29  uncategorized                  5          Uncategorized
```

## Exemplos de Uso

### Scan

```bash
# Categoria única
guardian-cli scan --account 123456789012 --category compute

# Múltiplas categorias
guardian-cli scan --account 123456789012 --category security,database

# Todas as categorias
guardian-cli scan --account 123456789012 --all

# Com região específica
guardian-cli scan --account 123456789012 --category compute --region eu-west-1
```

### List

```bash
# Listar categorias
guardian-cli list categories

# Listar scanners de uma categoria
guardian-cli list scanners --category security

# Listar findings
guardian-cli list findings --severity critical
```

### Compliance

```bash
# Check compliance
guardian-cli compliance check --account 123456789012 --framework cis

# Ver scores
guardian-cli compliance score --account 123456789012

# Listar frameworks
guardian-cli compliance frameworks
```

### Report

```bash
# Relatório de compliance
guardian-cli report compliance --account 123456789012 --framework soc2

# Relatório de findings
guardian-cli report findings --account 123456789012

# Resumo executivo
guardian-cli report summary --account 123456789012
```

## Build

```bash
# Desenvolvimento
go build -o dist/guardian-cli ./cmd/guardian-cli

# Produção (com otimizações)
CGO_ENABLED=0 go build -ldflags="-s -w" -o dist/guardian-cli ./cmd/guardian-cli

# Build Script (Cross-Platform)
./build_all.sh

# Os binários serão gerados na pasta bin/
# - bin/guardian-cli-linux-amd64
# - bin/guardian-cli-linux-arm64
# - bin/guardian-cli-windows-amd64.exe
# - bin/guardian-cli-darwin-amd64
# - bin/guardian-cli-darwin-arm64
```

## Estrutura do Projeto

```
guardian_cli_go/
├── cmd/
│   └── guardian-cli/
│       └── main.go          # Entry point
├── scanners.go              # 29 categorias + 627 scanners
├── scanners_test.go         # Testes
├── config/
│   └── config.go            # Configuração
├── docs/
│   ├── README.md            # Este arquivo
│   ├── CATEGORIES.md        # Diagramas por categoria
│   └── QUICKREF.md          # Referência rápida
├── go.mod
├── go.sum
└── build.sh                 # Script de build
```

## Profiling com pprof

O CLI suporta profiling nativo do Go via pprof.

### CPU Profiling

```bash
# Executar com CPU profiling
guardian-cli --profile=cpu scan --account 123456789012 --all

# Analisar o profile
go tool pprof cpu.prof

# Gerar flame graph (requer graphviz)
go tool pprof -http=:8080 cpu.prof
```

### Memory Profiling

```bash
# Executar com memory profiling
guardian-cli --profile=mem scan --account 123456789012 --all

# Analisar
go tool pprof mem.prof
```

### Block/Mutex Profiling

```bash
# Block profiling (detecta goroutines bloqueadas)
guardian-cli --profile=block scan --account 123456789012 --all

# Mutex profiling (detecta contenção)
guardian-cli --profile=mutex scan --account 123456789012 --all
```

### HTTP pprof Server

```bash
# Iniciar com servidor pprof HTTP
guardian-cli --pprof-port=6060 scan --account 123456789012 --all

# Acessar endpoints:
# http://localhost:6060/debug/pprof/
# http://localhost:6060/debug/pprof/profile   (CPU)
# http://localhost:6060/debug/pprof/heap      (Memory)
# http://localhost:6060/debug/pprof/goroutine (Goroutines)

# Capturar profile via curl
curl http://localhost:6060/debug/pprof/goroutine?debug=1
```

## Binários Disponíveis

| Plataforma | Arquivo | Tamanho |
|------------|---------|:-------:|
| Linux amd64 | `guardian-cli-linux-amd64` | 5.5MB |
| Linux arm64 | `guardian-cli-linux-arm64` | 5.3MB |
| Windows amd64 | `guardian-cli-windows-amd64.exe` | 5.6MB |
| macOS amd64 | `guardian-cli-darwin-amd64` | 5.5MB |
| macOS arm64 | `guardian-cli-darwin-arm64` | 5.3MB |

## Comparação com Python CLI

| Feature | Python (Typer) | Go |
|---------|:--------------:|:--:|
| Categorias | 29 | 29 |
| Scanners | 627+ | 627+ |
| Autocomplete | ✅ | - |
| Rich Output | ✅ | - |
| pprof Profiling | - | ✅ |
| Binary Size | ~50MB | ~5.5MB |
| Startup | ~200ms | ~5ms |
