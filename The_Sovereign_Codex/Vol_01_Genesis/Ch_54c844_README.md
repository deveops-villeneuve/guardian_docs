---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_54c844_README"
original_path: "Project_Documentations/02_01_Zero_Day_Genesis/Sources/GCP_Thoth/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/02_01_Zero_Day_Genesis/Sources/GCP_Thoth/README.md`*

---

# 📜 THOTH Mockups - Documentação Completa

> **"O Mundo Espelhado onde o GCP existe sem custos e sem riscos."**

---

## 📋 Índice

1. [O QUE é THOTH?](#o-que-é-thoth)
2. [POR QUE usar THOTH?](#por-que-usar-thoth)
3. [QUANDO usar THOTH?](#quando-usar-thoth)
4. [ONDE está THOTH?](#onde-está-thoth)
5. [COMO usar THOTH?](#como-usar-thoth)

---

## O QUE é THOTH?

### Definição

**THOTH (Theban Horizon of Technical Heuristics)** é o **Gêmeo Digital** da infraestrutura Google Cloud Platform (GCP). É um sistema de mockups que replica as respostas das APIs GCP (via Google Client Libraries e Discovery APIs), permitindo:

- Simulação de serviços críticos (Storage, IAM, Workspace)
- Testes sem custos reais
- Demonstrações offline
- Treino de agentes AI

### Componentes

```
┌─────────────────────────────────────────────────────────────────┐
│                      THOTH MIRROR WORLD                         │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│   📂 16_Mockups_THOTH_GCP/         ← Schemas JSON estáticos     │
│   ├── storage/ (Cloud Storage)                                  │
│   ├── iam/ (Identity & Access)                                  │
│   ├── workspace/ (Directory API)                                │
│   └── ... (Compute, SQL, etc)                                   │
│                                                                 │
│   🐍 thoth/session.py              ← Mock de Service Clients    │
│   ├── ThothSession                                              │
│   ├── MockClient                                                │
│   └── ThothResource                                             │
│                                                                 │
│   💾 Filesystem (JSON)             ← Runtime storage            │
│   └── Project_Documentations/16_Mockups_THOTH_GCP               │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Cobertura (Fases 1-3)

| Métrica | Valor |
|---------|-------|
| **Serviços GCP** | 3+ (Storage, IAM, Workspace) |
| **Operações** | Principais (List, Get) |
| **Recursos Simulados** | Buckets, Service Accounts, Users |

---

## POR QUE usar THOTH?

### Problema Resolvido

| Cenário | SEM THOTH | COM THOTH |
|---------|-----------|-----------|
| **Testes de Integração** | ❌ Custo GCP real | ✅ Gratuito |
| **Demo para Clientes** | ❌ Precisa Project ID/Creds | ✅ Funciona offline |
| **Treino de Agentes AI** | ❌ Risco de leak/custo | ✅ Seguro |
| **CI/CD Pipeline** | ❌ Dependência de Auth | ✅ Autônomo |

### Benefícios Técnicos

1. **Isolamento Total**: Nenhuma chamada sai para `googleapis.com`.
2. **Reprodutibilidade**: Mesmos dados sempre = testes determinísticos.
3. **Velocidade**: Respostas locais imediatas.
4. **Offline**: Funciona sem internet.

---

## QUANDO usar THOTH?

### Fluxo de Decisão

```
┌───────────────────────────────────────────────────────────────┐
│                 QUAL MODO USAR?                               │
├───────────────────────────────────────────────────────────────┤
│                                                               │
│  Precisa de dados REAIS do projeto GCP?                       │
│      │                                                        │
│      ├── SIM → 🌞 HORUS/GCP SDK (Produção Real)               │
│      │                                                        │
│      └── NÃO → É para TESTE/DEMO/TREINO?                      │
│               │                                               │
│               ├── SIM → 📜 THOTH (Mirror World)               │
│               │                                               │
│               └── NÃO → Pergunte novamente                    │
│                                                               │
└───────────────────────────────────────────────────────────────┘
```

---

## ONDE está THOTH?

### Localização dos Componentes

```
guardian_agent_enterprise/
│
├── Project_Documentations/
│   └── 16_Mockups_THOTH_GCP/       ← Espelho: Mockups para testes
│       ├── INDEX.md
│       ├── storage/                ← Cloud Storage
│       │   ├── client/
│       │   │   ├── ListBuckets.json
│       │   │   └── ...
│       ├── iam/                    ← IAM Service
│       ├── workspace/              ← Workspace Directory
│       └── ...
│
├── src/guardian_agent/
│   └── thoth/
│       └── session.py              ← Roteador Real/Mock
```

---

## COMO usar THOTH?

### 1. Ativar Modo Mock

Basta definir a variável de ambiente:

```bash
export GUARDIAN_GCP_MOCK=true
```

### 2. Executar Scanners

```bash
# O ThothSession detectará a variável e usará os Mocks
guardian-cli scan gcp
```

### 3. Verificar Ativação

Os logs do scanner indicarão o uso do modo Mock/Demo.

---

## 📊 Estrutura de Diretório por Serviço

Cada serviço em `16_Mockups_THOTH_GCP/` segue esta estrutura (espelho do ISIS):

```
{service}/
├── INDEX.md              ← Resumo do serviço
├── INDEX.json            ← Metadados do serviço
└── client/               ← Operações da API (Schemas/Responses)
    ├── {Operation1}.json
    ├── {Operation2}.json
    └── ...
```

---

> *"Assim como Thoth registrou a sabedoria dos deuses, este sistema registra o estado perfeito da nuvem."* 📜

*Última atualização: 2026-01-06*
