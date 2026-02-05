---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_e9e38a_INTERNAL_SYSTEMS_IMPACT_ANALYSIS"
original_path: "Project_Documentations/05_Design/Temporal/INTERNAL_SYSTEMS_IMPACT_ANALYSIS.md"
migration_date: "2026-01-31"
---

# Internal Systems Impact Analysis

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/Temporal/INTERNAL_SYSTEMS_IMPACT_ANALYSIS.md`*

---

# Guardian Agent - Análise de Impacto nos Sistemas Internos

> A transição Temporal.io é transparente ou requer reescrita?

---

## 📋 Sumário Executivo

### ✅ Resposta: **TRANSPARENTE para sistemas internos**

A transição para padrão Temporal.io **NÃO requer reescrita** dos sistemas internos do Guardian Agent. Os componentes extraídos são **ADICIONAIS**, não substituições.

---

## 🔍 Análise Baseada na Documentação Real

### Arquitetura Atual (TOGAF)

```
Camadas TOGAF do Guardian Agent:
├── 00_business      → Capacidades, value stream (NÃO AFETADO)
├── 01_application   → API, CLI, Core (TRANSPARENTE)
├── 02_data          → MongoDB, DataOps (NÃO AFETADO)
├── 03_technology    → Infra, K8s, Containers (NÃO AFETADO)
└── 04_alm           → DevSecOps, GitOps (NÃO AFETADO)
```

### Módulos Internos Analisados

```
src/guardian_agent/
├── scanner/         # 755 arquivos - NENHUM USA HTTP EXTERNO
├── analyzer/        # 5 arquivos - IMPORTA via Python
├── decree_manager/  # Usa MongoDB diretamente
├── threat_intel/    # 4 arquivos usam httpx (NVD, CISA, MITRE)
├── ai_agent/        # 55 arquivos - Interno
├── orchestrator/    # Coordena via Python imports
└── db_manager/      # MongoDB nativo
```

### Padrão de Comunicação Interna

```python
# Como os módulos internos se comunicam HOJE:
from guardian_agent.scanner.security.iam import IAMScanner
from guardian_agent.decree_manager import DecreeManager
from guardian_agent.db_manager import DatabaseManager

# NÃO usam HTTP para comunicação interna!
# Comunicação é via import Python direto
```

---

## 📊 Matriz de Impacto por Componente

### Componentes INTERNOS (Nenhuma mudança)

| Componente | Arquivos | Usa HTTP? | Impacto |
|------------|----------|-----------|---------|
| `scanner/` | 755 | ❌ Não | **ZERO** |
| `analyzer/` | 5 | ❌ Não | **ZERO** |
| `decree_manager.py` | 1 | ❌ Não | **ZERO** |
| `orchestrator.py` | 1 | ❌ Não | **ZERO** |
| `db_manager.py` | 1 | ❌ Não | **ZERO** |
| `ai_agent/` | 55 | ❌ Não | **ZERO** |
| `gamification/` | 2 | ❌ Não | **ZERO** |
| `monetization/` | 3 | ❌ Não | **ZERO** |

### Componentes com HTTP (Externos apenas)

| Componente | Uso HTTP | Destino | Impacto |
|------------|----------|---------|---------|
| `threat_intel/nvd_client.py` | ✅ httpx | NVD API externa | **ZERO** |
| `threat_intel/cisa_kev_client.py` | ✅ httpx | CISA API externa | **ZERO** |
| `threat_intel/mitre_attack_client.py` | ✅ httpx | MITRE externa | **ZERO** |
| `threat_intel/notification_service.py` | ✅ httpx | Slack/Teams | **ZERO** |

**Conclusão:** HTTP é usado apenas para APIs **EXTERNAS** (NVD, CISA, MITRE), não para comunicação interna.

---

## 🧪 Impacto nos Testes

### Suite de Testes Atual

| Tipo | Quantidade | Impacto da Transição |
|------|------------|---------------------|
| Unit Tests | 396+ | **ZERO** - testam módulos isolados |
| Integration | 81+ | **ZERO** - testam comunicação interna |
| E2E | 10+ | **ZERO** - testam pipeline completo |
| Security | 23+ | **ZERO** - SAST/DAST independente |
| Stress | 9+ | **ZERO** - load testing independente |
| Performance | 7+ | **ZERO** - baseline independente |

### Por Que Testes Não Quebram

```python
# Teste atual (e continuará funcionando):
from guardian_agent.decree_manager import DecreeManager

def test_decree_evaluation():
    dm = DecreeManager()
    result = dm.evaluate_resource(...)
    assert result.violations == []

# A transição adiciona:
# - guardian-sdk-python (NOVO, não substitui)
# - guardian-api (NOVO, não substitui)
# - OpenAPI docs (NOVO, não substitui)
# - Examples (NOVO, não substitui)

# Nenhum IMPORT interno é modificado!
```

---

## 🔄 O Que Muda vs O Que Não Muda

### ❌ NÃO MUDA (Sistemas Internos)

| Item | Motivo |
|------|--------|
| Scanner imports | Python imports diretos, não HTTP |
| Decree Manager | Acessa MongoDB diretamente |
| Orchestrator | Coordena via imports |
| Testes unitários | Testam módulos isolados |
| Testes integração | Testam comunicação Python-to-Python |
| DB Manager | MongoDB nativo |
| AI Agent | Lógica interna |

### ✅ MUDA (Adições Externas)

| Item | O Que É | Impacto Interno |
|------|---------|-----------------|
| `guardian-api/` | Novo repo com proto | **Nenhum** - é adicional |
| `guardian-sdk-python/` | Novo pacote PyPI | **Nenhum** - é para externos |
| OpenAPI docs | Documentação da API REST | **Nenhum** - documenta o que existe |
| Examples | Código de exemplo | **Nenhum** - demonstra uso |

---

## 📐 Diagrama de Impacto

```
┌─────────────────────────────────────────────────────────────────┐
│                    SISTEMAS INTERNOS                             │
│              (NÃO AFETADOS PELA TRANSIÇÃO)                      │
│                                                                  │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐        │
│  │ Scanner  │→→│ Analyzer │→→│ Decree   │→→│ MongoDB  │        │
│  │ 755 files│  │ 5 files  │  │ Manager  │  │          │        │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘        │
│       ↑             ↑             ↑             ↑               │
│       │    Python imports diretos, sem HTTP    │               │
│       └─────────────────────────────────────────┘               │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │                      TESTES                               │   │
│  │  Unit: 396+ | Integration: 81+ | E2E: 10+ | Security: 23+│   │
│  │                 ✅ TODOS CONTINUAM PASSANDO               │   │
│  └──────────────────────────────────────────────────────────┘   │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
                              │
                              │ A transição adiciona:
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                     NOVOS COMPONENTES                            │
│              (EXTERNOS, NÃO MODIFICAM INTERNOS)                 │
│                                                                  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │ guardian-api │  │ guardian-sdk │  │   OpenAPI    │          │
│  │  (proto)     │  │  -python     │  │   + Examples │          │
│  │              │  │              │  │              │          │
│  │ Para clientes│  │ Para clientes│  │ Para clientes│          │
│  │ EXTERNOS     │  │ EXTERNOS     │  │ EXTERNOS     │          │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🎯 Cenários Específicos

### Cenário 1: E se eu mudar a API REST?

```python
# Se você mudar src/guardian_agent/api/routes/decrees.py:
# 1. Sistemas internos: NÃO AFETADOS (não usam HTTP)
# 2. Testes unitários: NÃO AFETADOS (testam via import)
# 3. Testes integração: POSSIVELMENTE (se testam API HTTP)
# 4. SDK externo: PRECISA ATUALIZAR

# Mas isso é o comportamento ATUAL, não muda com a transição!
```

### Cenário 2: E se eu mudar o DecreeManager?

```python
# Se você mudar src/guardian_agent/decree_manager.py:
# 1. Sistemas internos: PODEM PRECISAR AJUSTE (se API mudar)
# 2. Testes unitários: PODEM PRECISAR AJUSTE
# 3. SDK externo: NÃO AFETADO (consome via REST/gRPC)

# A transição MELHORA isso porque:
# - SDK abstrai mudanças internas
# - Clientes externos ficam blindados
```

### Cenário 3: E se eu adicionar novo Scanner?

```python
# Se você adicionar src/guardian_agent/scanner/new_service/:
# 1. Sistemas internos: Só precisa registrar
# 2. Testes: Adicionar novos testes
# 3. SDK: Automaticamente exposto via API
# 4. OpenAPI: Auto-gerado ou manual

# Transição é TRANSPARENTE!
```

---

## 📋 Checklist de Verificação

### Antes de Implementar Transição

- [x] Sistemas internos usam imports Python? **SIM**
- [x] HTTP é usado apenas para APIs externas? **SIM**
- [x] Testes não dependem de SDK externo? **SIM**
- [x] MongoDB é acessado diretamente? **SIM**
- [x] Orquestração é via Python? **SIM**

### Resultado: ✅ TRANSIÇÃO TRANSPARENTE

---

## 📊 Resumo Final

| Pergunta | Resposta |
|----------|----------|
| Sistemas internos precisam reescrita? | **NÃO** |
| Testes vão quebrar? | **NÃO** |
| Scanner precisa modificação? | **NÃO** |
| Decree Manager precisa modificação? | **NÃO** |
| MongoDB/DB Manager precisa modificação? | **NÃO** |
| Orchestrator precisa modificação? | **NÃO** |
| API REST atual muda? | **NÃO** - apenas documenta |

### Conclusão

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  A transição Temporal.io adiciona CAMADAS EXTERNAS:        │
│                                                             │
│  • guardian-api (proto)      → Para geração de clientes    │
│  • guardian-sdk-python       → Para desenvolvedores externos│
│  • OpenAPI docs              → Para documentação            │
│  • Examples                  → Para onboarding             │
│                                                             │
│  NÃO modifica:                                             │
│  • Imports internos Python                                  │
│  • Comunicação MongoDB                                      │
│  • Lógica de negócio                                        │
│  • Suite de testes (396+ unit, 81+ integration)            │
│                                                             │
│  ✅ TRANSIÇÃO 100% TRANSPARENTE                            │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

*Documento: Análise de Impacto em Sistemas Internos v1.0*
*Data: 2026-01-03*
*Baseado em: Documentação real do Guardian Agent Enterprise*
