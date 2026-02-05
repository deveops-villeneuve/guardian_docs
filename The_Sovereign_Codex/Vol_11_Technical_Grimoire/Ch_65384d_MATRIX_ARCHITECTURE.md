---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_65384d_MATRIX_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/03_technology/MATRIX_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Matrix Architecture

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/MATRIX_ARCHITECTURE.md`*

---

# 🔺 Arquitetura Matrix Demo - Documento de Design

> **"A Ilusão Perfeita é alcançada quando o oficial não consegue distinguir o erro de um banco de dados real do erro de um simulacro."**

## 1. Visão Geral

Este documento define a arquitetura completa do **Demo Tier** do Guardian Agent, criando uma "Matrix" onde oficiais podem treinar sem impacto em recursos reais.

```
┌─────────────────────────────────────────────────────────────────┐
│                     GUARDIAN AGENT MATRIX                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   ┌─────────────┐     ┌─────────────┐     ┌─────────────┐       │
│   │   Go CLI    │────▶│  Session    │────▶│  AWS Real   │ PRO  │
│   │  (Armadura) │     │  Manager    │     │  us-east-1  │ TIER │
│   └─────────────┘     └──────┬──────┘     └─────────────┘       │
│                              │                                   │
│                              ▼ (Tier == DEMO)                    │
│                        ┌─────────────┐                          │
│                        │ LocalStack  │◀───── Chaos Monkey       │
│                        │  :4566      │       (20% erros)        │
│                        └─────────────┘                          │
│                                                                  │
│   ┌─────────────────────────────────────────────────────────┐   │
│   │                    ALTAR TRIPARTITE                      │   │
│   ├─────────────┬─────────────┬─────────────────────────────┤   │
│   │  MongoDB    │   Redis     │   Postgres                  │   │
│   │  guardian_  │   demo:*    │   demo_vault                │   │
│   │  demo       │   sessions  │   audit_logs                │   │
│   └─────────────┴─────────────┴─────────────────────────────┘   │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 2. Componentes

### 2.1 Session Manager (Go) - A Bússola de Soberania

**Local:** `src/guardian_cli_go/internal/aws/session_manager.go`

**Responsabilidade:** Intercepta criação de sessão AWS e redireciona baseado no Tier.

| Tier | Endpoint | Comportamento |
|------|----------|---------------|
| `demo` | `http://localhost:4566` | LocalStack |
| `pro` | AWS Real | Acesso direto |
| `enterprise` | AWS Real + Multi-Account | STS Assume Role |

**Interface:**
```go
func GetSovereignConfig(ctx context.Context, tier string) (aws.Config, error)
```

**Dependências:**
- `internal/identity` - Resolução de Tier
- `aws-sdk-go-v2` - Configuração AWS

---

### 2.2 Chaos Monkey (Python) - O Fôlego do Caos

**Local:** `src/guardian_agent/middleware/chaos_monkey.py`

**Responsabilidade:** Introduz falhas controladas para treinar resiliência.

| Tipo | Probabilidade | Efeito |
|------|---------------|--------|
| HTTP 500 | 10% | Erro interno simulado |
| HTTP 503 | 5% | Serviço indisponível |
| Latência | 15% | Delay 5-10s |
| Timeout | 5% | Conexão morta |

**Configuração:**
```python
CHAOS_CONFIG = {
    "enabled": True,
    "tier_filter": ["demo"],  # Só afeta Demo
    "probability": 0.2,       # 20% chance de caos
}
```

---

### 2.3 Auto-Healing (Go) - A Fênix

**Local:** `src/guardian_cli_go/internal/resilience/auto_healing.go`

**Responsabilidade:** Recuperação automática após falhas do Chaos Monkey.

**Estratégia:** Retry exponencial com jitter

```
Tentativa 1: Imediato
Tentativa 2: 1s + jitter
Tentativa 3: 2s + jitter
Tentativa 4: 4s + jitter
Tentativa 5: Falha definitiva + log
```

**Interface:**
```go
func WithRetry(fn func() error, maxRetries int) error
func WithCircuitBreaker(fn func() error, threshold int) error
```

---

### 2.4 Policy Engine (Go) - O Decreto de Governança

**Local:** `src/guardian_cli_go/internal/governance/policy_engine.go`

**Responsabilidade:** Regras de negócio que limitam ações por Tier.

| Política | Demo | Pro | Enterprise |
|----------|------|-----|------------|
| Scans/hora | 10 | 100 | Ilimitado |
| Horário permitido | 08-22h | 24h | 24h |
| Regiões | us-east-1 | Multi | Multi |
| Remediation | ❌ | ✅ | ✅ |

---

### 2.5 UI Vault-Tec (Go) - O Espelho Verde

**Local:** `src/guardian_cli_go/internal/ui/renderer.go`

**Responsabilidade:** Renderização ASCII estilo Fallout.

**Elementos:**
- Barras de severidade `[||||||    ]`
- Animações de loading
- Cores monocromáticas (verde fósforo)
- Previsões do Oráculo em destaque

---

### 2.6 Audit Savings (Go) - O Livro do Tesoureiro

**Local:** `src/guardian_cli_go/cmd/audit_savings.go`

**Responsabilidade:** Calcula economia por usar Simulacro vs AWS Real.

**Métricas:**
- Total de scans Demo
- Custo estimado se fossem reais
- Economia acumulada

---

## 3. Fluxo de Dados

```mermaid
sequenceDiagram
    participant CLI as Go CLI
    participant SM as Session Manager
    participant LS as LocalStack
    participant CM as Chaos Monkey
    participant DB as MongoDB

    CLI->>SM: GetSovereignConfig(tier="demo")
    SM-->>CLI: Config(endpoint=localhost:4566)
    CLI->>LS: EC2.DescribeInstances()
    LS->>CM: Interceptar request
    alt Chaos ativado (20%)
        CM-->>LS: HTTP 500
        LS-->>CLI: Error
        CLI->>CLI: Auto-Healing (retry)
        CLI->>LS: EC2.DescribeInstances() [retry]
    else Normal (80%)
        LS-->>CLI: Instances[]
    end
    CLI->>DB: SaveFindings(guardian_demo)
    CLI->>CLI: RenderVaultTec(findings)
```

---

## 4. Estrutura de Arquivos Proposta

```
src/guardian_cli_go/
├── internal/
│   ├── aws/
│   │   └── session_manager.go      # 2.1
│   ├── resilience/
│   │   ├── auto_healing.go         # 2.3
│   │   └── circuit_breaker.go
│   ├── governance/
│   │   └── policy_engine.go        # 2.4
│   └── ui/
│       └── renderer.go             # 2.5
├── cmd/
│   └── audit_savings.go            # 2.6

src/guardian_agent/
├── middleware/
│   └── chaos_monkey.py             # 2.2
```

---

## 5. Ordem de Implementação

| Fase | Componente | Prioridade | Esforço |
|------|------------|------------|---------|
| 1 | Session Manager | 🔴 Crítico | 2h |
| 2 | Chaos Monkey | 🟠 Alto | 1h |
| 3 | Auto-Healing | 🟠 Alto | 2h |
| 4 | UI Vault-Tec | 🟡 Médio | 3h |
| 5 | Policy Engine | 🟢 Baixo | 2h |
| 6 | Audit Savings | 🟢 Baixo | 1h |

---

## 6. Critérios de Aceite

- [x] Demo Tier não faz chamadas AWS reais (Session Manager)
- [x] Chaos Monkey injeta erros 20% do tempo (chaos_monkey.py)
- [x] Auto-Healing recupera após 3 retries (auto_healing.go)
- [x] UI exibe barras ASCII de severidade (renderer.go)
- [x] Audit mostra economia em USD (audit_savings.go)
- [x] Policy Engine limita ações por Tier (policy_engine.go)

---

## 7. Referências

- [LocalStack Docs](https://docs.localstack.cloud/)
- [AWS SDK Go v2](https://aws.github.io/aws-sdk-go-v2/)
- [Circuit Breaker Pattern](https://martinfowler.com/bliki/CircuitBreaker.html)
