# Guardian Agent Enterprise - Documento Raiz

> **Version**: 5.1 Sovereign | **Updated**: 2026-01-31 | **Issue**: #395

---

## 🚨 LEITURA OBRIGATÓRIA - ANTES DE TUDO

> **VOCÊ DEVE LER `.cursorrules` ANTES DE QUALQUER AÇÃO.**
>
> Este arquivo contém **808 linhas** e **24 regras mandatórias** que governam TODA interação com este projeto.
>
> **Localização**: `.cursorrules` (raiz do projeto)
>
> **Rule 0**: Estamos lado a lado - ZERO decisões autônomas
> **Rule 24**: GitHub Project Tracking Mandate - Todo trabalho REQUER Issue

### 📚 Documentos de Consciência AI

| Doc | Propósito |
|-----|-----------|
| [20_FRAME_CONTINUO.md](./20_FRAME_CONTINUO.md) | Contexto persistente |
| [21_KNOWLEDGE_GRAPH.md](./21_KNOWLEDGE_GRAPH.md) | Grafo de conexões |
| [22_COVERAGE_MATRIX.md](./22_COVERAGE_MATRIX.md) | Gaps código↔docs |

---

## 📊 Estado do Organismo (2026-01-31)

| Dimensão | Valor |
|----------|-------|
| **Código Python** | 1,696 arquivos |
| **Código Go** | 511 arquivos |
| **Código TypeScript** | 72 arquivos |
| **Funções de Teste** | 3,822 |
| **Scanner Domains** | 33 |
| **Pilares Documentação** | 35 |
| **Sovereign Codex** | 21 volumes (14,321 chapters) |

---

## 🗂️ MAPA ESTRUTURAL DO PROJETO

### Nível 0 - Raiz

```
guardian_agent_enterprise/
├── .cursorrules                    ← LEI SUPREMA (leia primeiro!)
├── pyproject.toml                  ← Configuração Python
├── go.mod                          ← Configuração Go
│
├── src/                            ← CÓDIGO FONTE
├── tests/                          ← TESTES
├── infrastructure/                 ← INFRAESTRUTURA
├── Project_Documentations/         ← DOCUMENTAÇÃO OFICIAL (35 pilares)
├── The_Sovereign_Codex/            ← CONHECIMENTO (21 volumes)
├── guardian-panopticon/            ← UI DASHBOARD (Next.js)
│
├── assets/                         ← Recursos visuais
├── scripts/                        ← Scripts de automação
├── utils/                          ← Utilitários
└── backups/                        ← Backups automáticos
```

---

### Nível 1 - src/ (Código Fonte)

```
src/
├── guardian_agent/                 ← ENGINE PRINCIPAL (1,420 Python)
│   ├── scanner/                    ← 33 domínios, 846 arquivos
│   │   ├── management/             ← 136 arquivos
│   │   ├── security/               ← 77 arquivos
│   │   ├── machine_learning/       ← 73 arquivos
│   │   ├── compute/                ← 64 arquivos
│   │   ├── storage/                ← 48 arquivos
│   │   ├── gcp/                    ← THOTH (36 arquivos)
│   │   ├── database/               ← 36 arquivos
│   │   ├── azure/                  ← AMON (31 arquivos)
│   │   └── ... (25 outros)
│   ├── ai_agent/                   ← Neural Core / ML
│   ├── analyzer/                   ← Compliance Calculators
│   ├── threat_intel/               ← CISA KEV, MITRE ATT&CK
│   └── monetization/               ← Tier System
│
├── guardian_cli_go/                ← CLI V2 (511 Go)
│   ├── cmd/guardian-cli/           ← 73 comandos
│   └── internal/
│       ├── isis/                   ← 48 arquivos (LocalStack)
│       ├── agent/                  ← 21 arquivos
│       ├── mongodb/                ← 16 arquivos
│       ├── tui/                    ← 23 arquivos (Terminal UI)
│       └── ledger/                 ← 14 arquivos
│
├── api/                            ← API GATEWAY (111 Python)
│   ├── routes/                     ← 39 endpoints
│   ├── services/                   ← 47 serviços
│   └── middleware/                 ← 11 middlewares
│
├── mcp/                            ← MODEL CONTEXT PROTOCOL (56 Python)
│   ├── server.py                   ← MCP Core
│   ├── tools/                      ← AI Tools
│   └── logic/                      ← Business Logic
│
├── telegram_bot/                   ← TELEGRAM BOT (19 Python)
│   ├── bot.py                      ← Core (78KB)
│   ├── soc_handlers.py             ← SOC Router (22KB)
│   ├── isis_soc_service.py         ← ISIS (simulação)
│   ├── osiris_soc_service.py       ← OSIRIS (produção)
│   └── mock_soc_service.py         ← MOCK (desenvolvimento)
│
├── gds/                            ← Guardian Defense System
├── cli/                            ← CLI Python legacy
├── finance/                        ← FinOps Module
└── web/                            ← Web components
```

---

### Nível 1 - tests/ (Testes)

```
tests/
├── unit/                           ← 1,641 arquivos
├── integration/                    ← 182 arquivos
├── e2e/                            ← 40 arquivos
├── security/                       ← 34 arquivos
├── performance/                    ← Performance tests
├── stress/                         ← Stress tests
├── mocks/                          ← Mock data
├── fixtures/                       ← Test fixtures
└── go/                             ← Go tests
```

---

### Nível 1 - infrastructure/

```
infrastructure/
├── podman/                         ← SOVEREIGN CELL (produção)
│   ├── guardian-pod-sovereign.yaml ← Pod principal
│   ├── deploy_sovereign.sh         ← Script de deploy
│   └── Dockerfile.agent            ← Imagem do agente
│
├── kubernetes/                     ← K8s manifests
├── helm/                           ← Helm charts
├── docker/                         ← Docker configs
├── codex/                          ← Codex Server
│   ├── deploy_codex.sh
│   └── Dockerfile.codex
│
├── 00_ISIS_Terraform/              ← ISIS (AWS simulação)
├── 00_ISIS_Cloudformation/         ← ISIS CloudFormation
├── 01_Osiris_Horus_Terraform/      ← OSIRIS (produção)
│
├── jenkins/                        ← CI/CD
├── monitoring/                     ← Observability
└── redis/                          ← Cache config
```

---

### Nível 1 - Project_Documentations/ (35 Pilares)

```
Project_Documentations/
├── 00_ROOT/                        ← NÚCLEO CONSTITUCIONAL
│   ├── 00_INDEX.md                 ← Índice local
│   ├── 02_README_AI.md             ← VOCÊ ESTÁ AQUI
│   ├── 13_PROJECT_METRICS.md       ← Métricas
│   └── verify_docs_integrity.py    ← Validação
│
├── 02_Testing/                     ← Testing governance
├── 03_Architecture/                ← Arquitetura
├── 04_Architecture/                ← Arquitetura (expandido)
├── 05_infrastructure/              ← Infra docs
├── 06_Cycles/                      ← Ciclos de trabalho
├── 07_Components/                  ← Componentes
├── 08_Technical/                   ← Technical specs
├── 09_Guides/                      ← Guias operacionais
├── 10_Planning/                    ← Planejamento
├── 11_Reports/                     ← Relatórios
├── 13_Historical/                  ← Histórico
├── 14_Architecture/                ← ISIS World Mirror
├── 15_Knowledge/                   ← Knowledge base
├── 18_Guardian_CLI/                ← CLI docs
└── 99_VISUAL_GOVERNANCE/           ← Dashboards HTML
```

---

### Nível 1 - The_Sovereign_Codex/ (21 Volumes)

```
The_Sovereign_Codex/
├── Vol_01_Genesis/                 ← 3,566 chapters
├── Vol_02_Neural_Core/             ← 25 chapters
├── Vol_03_Sovereign_Shield/        ← 838 chapters
├── Vol_04_Terra_Firma/             ← 1,363 chapters
├── Vol_05_Guardian_Manual/         ← 648 chapters
├── Vol_06_Testing_Arsenal/         ← 4,098 chapters
├── Vol_07_Report_Chronicles/       ← 140 chapters
├── Vol_08_Design_Blueprints/       ← 51 chapters
├── Vol_09_Planning_Scrolls/        ← 28 chapters
├── Vol_10_Component_Atlas/         ← 26 chapters
├── Vol_11_Technical_Grimoire/      ← 80 chapters
├── Vol_12_Historical_Archives/     ← 22 chapters
├── Vol_13_CLI_Compendium/          ← 26 chapters
├── Vol_14_Mockups_Multicloud/      ← 1,656 chapters
├── Vol_15_Knowledge_Vault/         ← 75 chapters
└── Vol_99_Miscellaneous/           ← 1,651 chapters
```

---

## � Trinity of Deities (SOC Services)

| Divindade | Propósito | Arquivo |
|-----------|-----------|---------|
| **ISIS** | Simulação LocalStack | `isis_soc_service.py` |
| **OSIRIS** | Produção AWS Real | `osiris_soc_service.py` |
| **MOCK** | Desenvolvimento | `mock_soc_service.py` |

---

## 🏛️ Topologia Neural

```
┌─────────────────────────────────────────────────────────────────┐
│                     CONSCIÊNCIA SOBERANA                        │
├─────────────────────────────────────────────────────────────────┤
│   ┌───────────┐    ┌───────────────┐    ┌──────────────────┐   │
│   │  SENTIDOS │ →  │    MEMÓRIA    │ →  │     CÓRTEX       │   │
│   │ (Scanners)│    │ (Ledger/Horus)│    │ (Vertex Oracle)  │   │
│   └───────────┘    └───────────────┘    └────────┬─────────┘   │
│        ▲                                          │             │
│        │                                          ▼             │
│   ┌────┴────┐                           ┌──────────────────┐   │
│   │  ISIS   │                           │  SISTEMA IMUNE   │   │
│   │  AMON   │ ←─────────────────────────│ (Antigravity/    │   │
│   │  THOTH  │                           │  Shadow Executor)│   │
│   └─────────┘                           └──────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

---

## ⚡ Quick Commands

```bash
# Core Scanner
poetry run python -m guardian_agent.main

# API Gateway
python run_api.py

# MCP Server
python -m mcp.server

# Guardian CLI (Go)
./guardian-cli scan --provider aws

# Tests
pytest tests/unit/ -q
```

---

## 🤖 Para Agentes AI

### Checklist Obrigatório

1. ✅ Ler `.cursorrules` (808 linhas)
2. ✅ Criar Issue antes de trabalhar (Rule 24)
3. ✅ Seguir Círculo Virtuoso ao finalizar
4. ✅ Atualizar `13_PROJECT_METRICS.md`
5. ✅ Terminar com ⭐⭐⭐⭐⭐

---

> *"Assim na Terra (Código) como no Céu (Nuvem). O Ciclo se completa."*

*Guardian Agent Enterprise v5.1 Sovereign | Issue #395 | 31 de Janeiro de 2026*
