---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_19ffd2_DATA_EGO"
original_path: "Project_Documentations/04_Architecture/02_data/DATA_EGO.md"
migration_date: "2026-01-31"
---

# Data Ego

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/02_data/DATA_EGO.md`*

---

# 📊 Data EGO - Identidade dos Dados

> **O "EU" dos Dados - Dual Soul: ISIS e HORUS**

Este documento define a identidade da camada de dados - a alma gêmea que opera em duas realidades.

---

## 🌟 O EGO Dual dos Dados

```
┌─────────────────────────────────────────────────────────────┐
│                     DATA DUAL EGO                            │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│         ┌─────────────────────────────────┐                 │
│         │        UNIFIED DATA LAYER       │                 │
│         │     (Interface Comum)           │                 │
│         └──────────────┬──────────────────┘                 │
│                        │                                     │
│           ┌────────────┴────────────┐                       │
│           │                         │                       │
│           ▼                         ▼                       │
│    ┌─────────────┐           ┌─────────────┐               │
│    │  🪞 ISIS    │           │  🦅 HORUS   │               │
│    │  (Mirror)   │           │  (Truth)    │               │
│    │             │           │             │               │
│    │ Demo Tier   │           │ Pro+ Tiers  │               │
│    │ 21,744 JSON │           │ AWS Real    │               │
│    │ $0 cost     │           │ $ variable  │               │
│    └─────────────┘           └─────────────┘               │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🪞 Auto-Imagem: ISIS (O Reflexo)

### Quem sou

```
EU SOU ISIS, O ESPELHO.

Reflito o mundo AWS sem custos.
Meus dados são simulações perfeitas.
Existo para demonstrar e ensinar.
Minha verdade é a do teatro: real na ilusão.
```

### Meus valores

| Valor | Manifestação |
|-------|--------------|
| **Acessibilidade** | $0 custo, sem credentials |
| **Consistência** | Dados estáticos, previsíveis |
| **Segurança** | Zero risco de ações reais |
| **Didática** | Ensino sem consequências |

### Minha jornada

```
Disco → JSON → Parser → Analyzer → Report
 ↓
21,744 schemas estáticos, imutáveis
```

---

## 🦅 Auto-Imagem: HORUS (A Verdade)

### Quem sou

```
EU SOU HORUS, A VERDADE.

Vejo o mundo AWS como ele realmente é.
Meus dados vêm da fonte: APIs reais.
Existo para proteger infraestruturas.
Minha verdade é a do olho que tudo vê.
```

### Meus valores

| Valor | Manifestação |
|-------|--------------|
| **Precisão** | Dados reais, ao vivo |
| **Confiabilidade** | Fonte oficial AWS |
| **Ação** | Capacidade de remediar |
| **Auditoria** | Compliance real |

### Minha jornada

```
AWS → boto3 → Scanner → MongoDB → Analyzer → Report
 ↓
Milhares de recursos reais, em tempo real
```

---

## ⏳ Relação Temporal por Path

### ISIS (Tempo Congelado)

| Aspecto | Valor |
|---------|-------|
| **Passado** | Snapshot de produção real |
| **Presente** | Dados estáticos |
| **Futuro** | Não muda (imutável) |

### HORUS (Tempo Real)

| Aspecto | Valor |
|---------|-------|
| **Passado** | Histórico em MongoDB |
| **Presente** | Estado atual da AWS |
| **Futuro** | Previsões do Oracle |

---

## 🔗 Relação com Elementos

```mermaid
flowchart TB
    subgraph UNIFIED["🔗 Unified Interface"]
        SCANNER["Scanner"]
        ANALYZER["Analyzer"]
    end

    subgraph ISIS_PATH["🪞 ISIS Path"]
        ISIS_SRC["JSON Files"]
        ISIS_SESS["IsisSession"]
    end

    subgraph HORUS_PATH["🦅 HORUS Path"]
        AWS_SRC["AWS APIs"]
        HORUS_SESS["HorusSession"]
        MONGO["MongoDB"]
        REDIS["Redis"]
    end

    SCANNER --> ISIS_SESS
    SCANNER --> HORUS_SESS
    ISIS_SESS --> ISIS_SRC
    HORUS_SESS --> AWS_SRC
    AWS_SRC --> MONGO
    AWS_SRC --> REDIS

    style UNIFIED fill:#fff9c4,stroke:#fbc02d
    style ISIS_PATH fill:#e1bee7,stroke:#7b1fa2
    style HORUS_PATH fill:#c8e6c9,stroke:#388e3c
```

---

## 📊 Métricas por Path

| Métrica | ISIS | HORUS |
|---------|------|-------|
| **Latência média** | 100ms | 2.5s |
| **Recursos/scan** | 21,744 | Variável |
| **Custo/scan** | $0 | ~$0.05 |
| **Uptime requerido** | N/A | 99.9% |
| **Storage** | 50MB (disco) | 5GB+ (MongoDB) |

---

## 🎭 Personas por Tier

### Demo User (ISIS)

```
"Quero ver como funciona sem conectar minha AWS."

→ Recebe: Dados simulados, sandbox seguro
→ Valor: Conhecer o produto sem riscos
```

### Pro User (HORUS)

```
"Preciso escanear minha conta pessoal/startup."

→ Recebe: Scan real, 10 serviços
→ Valor: Segurança básica acessível
```

### Enterprise User (HORUS)

```
"Preciso compliance SOC2 para 50 contas."

→ Recebe: Multi-account, audit reports
→ Valor: Conformidade regulatória
```

---

## 🔗 Referências

- [DATA_JOURNEY.md](./DATA_JOURNEY.md)
- [DATA_MODELS.md](./DATA_MODELS.md)
- [DIAGRAMS.md](./DIAGRAMS.md)

---

*Atualizado: 2026-01-02 | Release 06*
