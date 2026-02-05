# 🧠 FRAME CONTÍNUO - Consciência AI do Guardian Agent

> **Propósito**: Documento de contexto persistente para superar limitações de memória de trabalho
>
> **Issue**: #397 | **Atualizado**: 2026-01-31

---

## 📌 LEITURA OBRIGATÓRIA ANTES DE QUALQUER AÇÃO

```
.cursorrules (808 linhas, 24 regras) → LEI SUPREMA
```

---

## 🏛️ OS 35 PILARES (Por Criticidade e Volume)

### 🔴 CRÍTICOS (Leia Sempre)

| Pilar | Propósito | Arquivos |
|-------|-----------|----------|
| **00_ROOT** | Índices, navegação, regras | 41 |
| **03_Testing** | Testes, ATDD, Coverage | 43,860 |
| **04_Architecture** | TOGAF, Decisões, Infra | 92 |
| **07_Components** | API, Scanner, MCP, Bot | 27 |
| **12_Schema_Horus_Protocol** | AWS Schemas (21K+) | 1,224 |
| **16_Mockups_ISIS** | Mirror World | 1,226 |

### 🟡 REFERÊNCIA (Consulte quando necessário)

| Pilar | Propósito | Arquivos |
|-------|-----------|----------|
| **02_Source_Code_Management** | Gestão de código | 322 |
| **05_Design** | UI Patterns, Mockups | 58 |
| **08_Technical** | Standards, CI/CD | 14 |
| **10_Planning** | Fases, Backlog | 17 |

### 🟢 SUPORTE (Histórico/Referência)

| Pilar | Propósito | Arquivos |
|-------|-----------|----------|
| **06_Cycles** | SDLC, DevOps, ALM | 11 |
| **09_Guides** | How-to, Tutoriais | 31 |
| **11_Reports** | Análises, Audits | 80 |
| **13_Historical** | Arquivo, Legacy | 31 |

### ☁️ MOCKUPS MULTICLOUD

| Pilar | Cloud | Arquivos |
|-------|-------|----------|
| **16_Mockups_ISIS** | AWS (LocalStack) | 1,226 |
| **19_Mockups_THOTH_GCP** | GCP | 658 |
| **20_Mockups_AMON_AZURE** | Azure | 2 |
| **21_Mockups_RA_AWS_CLOUD** | AWS (Prod) | 1,223 |

---

## 🗺️ CAMINHOS MENTAIS

### 👨‍💻 Para Implementar Código

```
.cursorrules → 02_README_AI → 07_Components → src/
```

### 🧪 Para Testes

```
.cursorrules → 03_Testing/INDEX.md → tests/
```

### 📚 Para Documentar

```
.cursorrules → 06_Cycles → utils/00_docs/run_cycle.py
```

### 🏗️ Para Infraestrutura

```
.cursorrules → 05_infrastructure → infrastructure/podman/
```

---

## 🔱 TRINITY OF DEITIES

| Divindade | Arquivo | Propósito |
|-----------|---------|-----------|
| **ISIS** | `isis_soc_service.py` | Simulação LocalStack |
| **OSIRIS** | `osiris_soc_service.py` | Produção AWS Real |
| **MOCK** | `mock_soc_service.py` | Desenvolvimento |

---

## 📊 MÉTRICAS ATUAIS (2026-01-31)

| Métrica | Valor |
|---------|-------|
| Python | 1,696 arquivos |
| Go | 511 arquivos |
| TypeScript | 72 arquivos |
| Test Functions | 3,822 |
| Scanner Domains | 33 |
| Pilares | 35 |
| Codex Volumes | 21 (14,321 chapters) |

---

## 🔄 CÍRCULO VIRTUOSO

Após CADA task, execute:

1. Identificar colunas afetadas
2. Atualizar `13_PROJECT_METRICS.md`
3. Commit com referência à Issue
4. Fechar Issue com summary

---

## 📚 THE SOVEREIGN CODEX (21 Volumes)

| Volume | Propósito | Chapters |
|--------|-----------|----------|
| Vol_01_Genesis | Base do sistema | 3,566 |
| Vol_06_Testing_Arsenal | Arsenal de testes | 4,098 |
| Vol_14_Mockups_Multicloud | Mockups cloud | 1,656 |
| Vol_99_Miscellaneous | Diversos | 1,651 |

---

## 🧰 SCRIPTS PRINCIPAIS (utils/00_docs/)

| Script | Propósito |
|--------|-----------|
| `run_cycle.py` | Orquestrador do ciclo |
| `verify_docs_integrity.py` | Validação de integridade |
| `cleanup_all_empty.py` | Limpeza de vazios |
| `discover_orphan_docs.py` | Encontra órfãos |
| `migrate_orphan_docs.py` | Migra órfãos |

---

## ⚡ PROTOCOLOS RÁPIDOS

### Nova Funcionalidade

```
1. gh issue create (Rule 24)
2. Implementar
3. Testar (pytest)
4. Commit com Closes #NNN
5. Círculo Virtuoso
```

### Correção de Bug

```
1. Identificar Issue existente ou criar
2. Corrigir
3. Testar
4. Commit com Fixes #NNN
```

---

*Este documento é o Frame Contínuo - sua memória persistente.*

*Atualizado: 2026-01-31 | Issue #397*
