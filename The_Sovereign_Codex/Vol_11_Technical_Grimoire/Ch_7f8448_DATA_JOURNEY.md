---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_7f8448_DATA_JOURNEY"
original_path: "Project_Documentations/04_Architecture/02_data/DATA_JOURNEY.md"
migration_date: "2026-01-31"
---

# Data Journey

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/02_data/DATA_JOURNEY.md`*

---

# 🔀 Data Journey - Dual Path (ISIS vs Horus)

> **Jornada de Dados: Mundo Espelhado vs Mundo Real**

O Guardian Agent opera com duas jornadas de dados completamente distintas, cada uma servindo tiers diferentes e com características próprias.

---

## 🌐 Visão Geral: Duas Realidades

```
┌─────────────────────────────────────────────────────────────┐
│                    DUAL DATA UNIVERSE                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│    ┌─────────────────────┐     ┌─────────────────────┐      │
│    │   🪞 ISIS MIRROR    │     │   🦅 HORUS REAL     │      │
│    │   (Mundo Espelhado) │     │   (Mundo Real)      │      │
│    ├─────────────────────┤     ├─────────────────────┤      │
│    │ Tier: Demo          │     │ Tiers: Pro/Premium  │      │
│    │ Dados: Simulados    │     │        Ultra/Enter  │      │
│    │ Fonte: 21,744 JSON  │     │ Dados: AWS Real     │      │
│    │ Custo: $0           │     │ Fonte: boto3 API    │      │
│    │ Latência: ~100ms    │     │ Custo: Variável     │      │
│    └─────────────────────┘     │ Latência: ~1-5s     │      │
│                                 └─────────────────────┘      │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🪞 Caminho ISIS - Mundo Espelhado (Tier Demo)

### O que é ISIS?

ISIS é o **espelho benigno** do mundo real. Uma simulação completa da infraestrutura AWS usando 21,744 schemas JSON pré-gerados.

```mermaid
flowchart LR
    subgraph USER["👤 Demo User"]
        CLI["CLI: guardian go"]
    end

    subgraph ISIS["🪞 ISIS Mirror World"]
        SESSION["IsisSession"]
        SCHEMAS["21,744 JSON Schemas"]
        MATRIX["MatrixService"]
    end

    subgraph OUTPUT["📊 Output"]
        REPORT["Demo Report"]
        FINDINGS["Simulated Findings"]
    end

    CLI --> SESSION
    SESSION --> SCHEMAS
    SCHEMAS --> MATRIX
    MATRIX --> REPORT
    MATRIX --> FINDINGS

    style ISIS fill:#e1bee7,stroke:#7b1fa2
```

### Jornada de Dados ISIS

| Etapa | Componente | Ação |
|-------|------------|------|
| 1 | **CLI** | `guardian go` (modo demo) |
| 2 | **MatrixService** | Detecta `tier=demo` |
| 3 | **IsisSession** | Inicia sessão simulada |
| 4 | **ISIS Schemas** | Carrega JSONs do disco |
| 5 | **Analyzer** | Processa dados fake |
| 6 | **Report** | Gera relatório demo |

### Fonte de Dados ISIS

```
data/isis/
├── ec2/
│   ├── instances.json       # 1,500 instâncias fake
│   ├── volumes.json         # 3,000 volumes fake
│   └── security_groups.json # 500 SGs fake
├── s3/
│   ├── buckets.json         # 200 buckets fake
│   └── policies.json        # 400 policies fake
├── iam/
│   ├── users.json           # 150 users fake
│   ├── roles.json           # 300 roles fake
│   └── policies.json        # 500 policies fake
└── ... (21,744 arquivos total)
```

### Características ISIS

| Característica | Valor |
|----------------|-------|
| **Latência** | ~100ms (leitura de disco) |
| **Custo AWS** | $0 (zero chamadas API) |
| **Consistência** | 100% (dados estáticos) |
| **Realismo** | 95% (baseado em produção real) |
| **Uso** | Demos, onboarding, testes |

---

## 🦅 Caminho HORUS - Mundo Real (Tiers Pro+)

### O que é HORUS?

HORUS é o **protocolo de verdade**. Conexão direta com AWS real via boto3, obtendo o estado atual da infraestrutura do cliente.

```mermaid
flowchart LR
    subgraph USER["👤 Enterprise User"]
        CLI["CLI: guardian scan"]
    end

    subgraph HORUS["🦅 Horus Real World"]
        SESSION["HorusSession"]
        BOTO["boto3 Client"]
        AWS["AWS APIs"]
    end

    subgraph DATA["💾 Persistence"]
        MONGO[(MongoDB)]
        CACHE[(Redis)]
    end

    subgraph OUTPUT["📊 Output"]
        REPORT["Real Report"]
        FINDINGS["Real Findings"]
    end

    CLI --> SESSION
    SESSION --> BOTO
    BOTO --> AWS
    AWS --> CACHE
    AWS --> MONGO
    MONGO --> REPORT
    CACHE --> FINDINGS

    style HORUS fill:#c8e6c9,stroke:#388e3c
```

### Jornada de Dados HORUS

| Etapa | Componente | Ação |
|-------|------------|------|
| 1 | **CLI** | `guardian scan` (modo real) |
| 2 | **Auth** | Valida credenciais AWS |
| 3 | **HorusSession** | Inicia sessão real |
| 4 | **boto3** | Chama APIs AWS |
| 5 | **Scanner** | Coleta recursos reais |
| 6 | **MongoDB** | Persiste dados |
| 7 | **Analyzer** | Processa compliance |
| 8 | **Report** | Gera relatório real |

### Fonte de Dados HORUS por Tier

| Tier | APIs Permitidas | Rate Limit | Features |
|------|-----------------|------------|----------|
| **Pro** | 10 serviços | 100 req/min | Básico |
| **Premium** | 25 serviços | 500 req/min | + AI insights |
| **Ultra** | 50 serviços | 1000 req/min | + Auto-remediation |
| **Enterprise** | Ilimitado | Custom | + Multi-account |

### Características HORUS

| Característica | Valor |
|----------------|-------|
| **Latência** | 1-5s (API calls) |
| **Custo AWS** | ~$0.01/1000 requests |
| **Consistência** | Eventual (estado live) |
| **Realismo** | 100% (dados reais) |
| **Uso** | Produção, compliance, auditorias |

---

## 🔄 Comparativo Dual-Path

```
┌─────────────────┬────────────────────┬────────────────────┐
│ Aspecto         │ 🪞 ISIS (Demo)     │ 🦅 HORUS (Real)    │
├─────────────────┼────────────────────┼────────────────────┤
│ Dados           │ Simulados (JSON)   │ Reais (AWS API)    │
│ Latência        │ ~100ms             │ ~1-5s              │
│ Custo           │ $0                 │ Variável           │
│ Persistência    │ Não                │ MongoDB            │
│ Autenticação    │ Não requer         │ AWS Credentials    │
│ Tiers           │ Demo               │ Pro/Premium/Ultra  │
│ Remediação      │ Simulada           │ Real (com approval)│
│ Compliance      │ Demo reports       │ Auditable reports  │
└─────────────────┴────────────────────┴────────────────────┘
```

---

## 📊 Modelo de Dados por Path

### ISIS Data Model

```json
{
  "source": "isis",
  "tier": "demo",
  "session_id": "isis-demo-12345",
  "data_type": "simulated",
  "timestamp": "2026-01-02T12:00:00Z",
  "resources": {
    "count": 1500,
    "from_disk": true,
    "schema_version": "21744"
  }
}
```

### HORUS Data Model

```json
{
  "source": "horus",
  "tier": "enterprise",
  "session_id": "horus-prod-67890",
  "data_type": "real",
  "aws_account_id": "123456789012",
  "timestamp": "2026-01-02T12:00:00Z",
  "resources": {
    "count": 15000,
    "from_aws": true,
    "regions": ["us-east-1", "eu-west-1"]
  }
}
```

---

## 🎯 Switch de Contexto

```python
# Código simplificado do switch
def get_data_session(tier: str):
    if tier == "demo":
        return IsisSession()  # Mundo espelhado
    else:
        return HorusSession()  # Mundo real

# Uso
session = get_data_session(user.tier)
resources = session.scan_all()
```

---

## 🔗 Referências

- [DATA_MODELS.md](./DATA_MODELS.md)
- [../../02_Testing/DUAL_PATH_ARCHITECTURE.md](../../02_Testing/DUAL_PATH_ARCHITECTURE.md)
- [ISIS Mirror World Wiki](https://github.com/deveops-villeneuve/guardian_agent_enterprise/wiki/ISIS-Mirror-World)

---

*Atualizado: 2026-01-02 | Release 06*
