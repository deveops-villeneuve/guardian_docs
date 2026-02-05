---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_45d0c2_03_THE_LEDGER_CORE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/03_THE_LEDGER_CORE.md"
migration_date: "2026-01-31"
---

# 03 The Ledger Core

> *From 📁 Miscellaneous | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/03_THE_LEDGER_CORE.md`*

---

# 🧠 The Ledger: O Cerebelo do Negócio (Business Context Core)

> **"O Guardian não protege apenas servidores; ele protege fluxos de receita."**

## 1. Visão e Propósito

O **The Ledger** é a manifestação física do **CFSC (Crypto Financial Sovereign Core)**. Enquanto o **Horus** vê a infraestrutura (IPs, Portas), o **Ledger** calcula o valor financeiro em tempo real. Ele responde à pergunta: **"Quanto de Seiva (Dinheiro) este ativo gera?"**

### Fluxo de Enriquecimento de Contexto (Context Enrichment Flow)

```mermaid
sequenceDiagram
    participant Horus as 🦅 Horus (Sensor)
    participant Ledger as 🧠 The Ledger
    participant DB as 🗄️ Context DB
    participant Isis as ⚕️ Isis (Executor)

    Horus->>Horus: Detecta EC2 i-1234
    Horus->>Ledger: Query(ID="i-1234")
    Ledger->>DB: Lookup(NodeID)
    DB-->>Ledger: Return {App: "Checkout", Revenue: 50k, Strength: 1.0}
    Ledger-->>Horus: 🛡️ Contexto: [CRÍTICO] Não tocar!
    
    Horus->>Isis: Request Action (Com Contexto Anexado)
    Isis->>Isis: Avalia Regra (Se Valor > 10k -> Escalar)
    Isis-->>Horus: Ação: Notificar Humano (Custo Alto)
```

### O Gap Estratégico Resolvido

Sem o Ledger, as decisões de segurança são baseadas apenas em CVSS ( severidade técnica).

* *Com o Ledger*, as decisões são baseadas em **Impacto Financeiro (P&L)**.

### A Metáfora Cognitiva

Se a API é o sistema nervoso, o Ledger é a **Memória Funcional e o Cerebelo**:

1. **Memória:** Sabe quem é dono de que (`Resource` -> `App`).
2. **Equilíbrio:** Pesa o custo do ataque versus o custo da defesa.

---

## 2. A Hierarquia de Valor (Tiers)

O sistema classifica aplicações em Tiers para automatizar a resposta a incidentes.

| Tier | Valor (R$/h) | Política de Resposta (Isis) |
| :--- | :--- | :--- |
| **Tier 1 (Crítico)** | > R$ 100k | **Sobrevivência:** Nunca desligar automaticamente. Escalação imediata. |
| **Tier 2 (Sustentação)** | R$ 10k - 100k | **Equilibrada:** Isolar nós comprometidos se redundância existir. |
| **Tier 3 (Periférico)** | < R$ 1k | **Custo Otimizado:** "Panic Kill" ao menor sinal de anomalia. |

---

## 3. Arquitetura Conceitual: O Grafo da Vida

Diferente de tabelas relacionais, o Ledger opera como um **Grafo Direcionado**, conectando ativos técnicos a entidades de negócio.

### 🧩 Os Nós do Grafo (Nodes)

1. **Business Unit (O Solo):** Quem paga a conta? (Ex: Marketing, Eng, Core Product).
2. **Application (O Organismo):** O sistema em si (Ex: Checkout, Blog, Data Lake).
    * *Atributo Crítico:* `RevenueAtRisk` (Quanto dinheiro perde se cair por 1h).
3. **Environment (O Habitat):** Onde vive? (Ex: Prod, Staging, Dev).
4. **Resource (A Célula):** O ativo AWS (EC2, RDS, S3).

### 🔗 As Conexões (Edges)

* `Resource` --[SUSTAINS]--> `Application`
* `Application` --[GENERATES]--> `Revenue`
* `Application` --[OWNED_BY]--> `Team`
* `Resource` --[COSTS]--> `Budget`

---

## 3. Data Model: O DNA do Negócio

Implementação prática via **Tags Obrigatórias** e **Metadados Enriquecidos**.

### 3.1. Taxonomia de Tags ( Enforcement via Policy)

O Guardian aplica (via *Architect*) a seguinte taxonomia:

| Tag Key | Valor Exemplo | Descrição |
| :--- | :--- | :--- |
| `guardian:app-id` | `checkout-api` | Identificador único da aplicação. |
| `guardian:env` | `prod` | Nível de criticidade do ambiente. |
| `guardian:tier` | `critical` | Define o SLA e a agressividade da defesa. |
| `guardian:owner` | `sre-team-alpha` | Quem recebe o alerta no Telegram (*The Hand*). |
| `guardian:cost-center` | `cc-1020` | Quem paga a fatura (*Active FinOps*). |

### 3.2. A Matriz de Valor (Financial Impact Table)

Uma tabela de lookup (armazenada no MongoDB/Ledger Core) que traduz o `guardian:app-id` em dinheiro.

```json
{
  "app_id": "checkout-api",
  "tier": "critical",
  "revenue_at_risk_per_hour": 50000.00,
  "sap_drain_rate": 120.50, // Custo Metabólico (R$/h)
  "root_depth": 1.0,        // Antigo Confidence Score (0.0 - 1.0)
  "data_sensitivity": "high (PII/PCI)",
  "max_downtime_allowed": "0m",
  "defense_mode": "paranoia",
  "ux_enforcement": {
    "show_financial_impact_on_alert": true,
    "cli_banner_message": "Warning: You are touching an asset worth R$ 50k/h."
  },
  "governance": {
    "last_validated": "2023-10-27T10:00:00Z",
    "bark_policy": "strict" // Antigo Membrane/Circuit Breaker
  }
}
```

### A "Profundidade da Raiz" (Root Depth / Confidence)

Para mitigar o risco de dados desatualizados (CMDB Drift), cada nó possui uma profundidade de raiz de 0.0 a 1.0.

* **1.0 (Raiz Profunda):** Humano confirmou. Autonomia total permitida (Poda/Enxerto).
* **0.5 (Raiz Superficial):** Crawler detectou. Requer aprovação para Poda.
* **Decaimento:** A raiz seca 0.1/mês sem validação (rega). **O Isis só executa 'Poda de Pânico' se Profundidade > 0.8.**

---

## 4. Integração Operacional: O Cérebro em Ação

Como o Ledger muda as decisões dos outros ramos da Árvore:

### ✅ Cenário A: Isis (Remediação)

* **Sem Ledger:** "EC2 com malware detectado. Matar instância."
* **Com Ledger:**
    1. Isis consulta Ledger: "Quem é `i-12345`?"
    2. Ledger responde: "É o Master Database do `checkout-api`. Receita em risco: R$ 50k/h."
    3. Isis Decisão: "Matar é muito caro. **Ação:** Isolar Security Group (Quarentena) e alertar Humano Crítico imediatamente."

### ✅ Cenário B: Active FinOps (Custo)

* **Sem Ledger:** "Instância `m5.2xlarge` com 5% de uso. Downsize sugerido."
* **Com Ledger:**
    1. FinOps consulta Ledger: "Para que serve essa máquina ociosa?"
    2. Ledger responde: "É o Servidor de Black Friday. Fica ocioso 11 meses, mas não pode falhar em Novembro."
    3. FinOps Decisão: "Manter provisionado (Exceção de Sazonalidade)."

---

## 5. Fases de Implementação (Roadmap Detalhado)

Para sair do "Zero" ao "Cerebelo Ativo", seguiremos este ciclo de maturidade:

### 🏳️ Fase 1: A Fundação (Schema & Storage)

*O esqueleto do sistema.*

* **Objetivo:** Definir onde e como os dados de negócio serão armazenados.
* **Ações:**
    1. Modelar o Schema MongoDB para `BusinessApplication` e `RiskContext`.
    2. Criar a API interna `POST /ledger/context` para cadastro manual via CLI.
* **Entrgável:** O Guardian "sabe" o que é uma aplicação, mesmo que vazia.

### 🔍 Fase 2: A Descoberta (Crawler & Enrichment)

*O sistema abre os olhos.*

* **Objetivo:** Povoar o Ledger com a realidade atual da AWS.
* **Ações:**
    1. **Tag Harvester:** O *Horus* varre todas as tags existentes (`Project`, `Service`, `Owner`) e tenta mapear automaticamente para a nova taxonomia.
    2. **Topology Inference:** Inferir agrupamentos lógicos (Ex: "Estes 3 EC2s estão no mesmo Load Balancer, logo são um App").
* **Entregável:** Um "Rascunho do Mapa" sugerido pela IA.

### 🏷️ Fase 3: O Batismo (Enforcement & Correction)

*A intervenção humana.*

* **Objetivo:** Validar o mapa e forçar a ordem.
* **Ações:**
    1. **Tagging Campaign:** CLI solicita aos donos: *"Detectei que você é dono da instância i-098. Confirma que ela é do app 'Checkout'?"*.
    2. **Architect Gatekeeper:** O Terraform passa a rejeitar deploys sem as tags `guardian:app-id` e `guardian:cost-center`.
* **Entregável:** 100% dos ativos críticos devidamente etiquetados e validados.

### 🧠 Fase 4: A Consciência (Integration Logic)

*O cérebro começa a funcionar.*

* **Objetivo:** Conectar o saber ao fazer.
* **Ações:**
    1. Atualizar o **Isis** para consultar o Ledger antes de qualquer `Stop/Terminate`.
    2. Atualizar o **Active FinOps** para ignorar recursos marcados como `seasonality:keep-alive`.
* **Entregável:** O fim dos "falsos positivos destrutivos". O Guardian se torna seguro para ambientes críticos.

### 🔮 Fase 5: A Predição (Revenue Intelligence)

*O oráculo financeiro.*

* **Objetivo:** Traduzir infraestrutura em P&L (Profit & Loss).
* **Ações:**
    1. Conectar com métricas de negócio (Ex: Qtd de Vendas/minuto).
    2. Calcular `RevenueAtRisk` em tempo real.
* **Entregável:** Um dashboard que mostra: *"Você tem R$ 200 de infra protegendo R$ 10.000.000 de receita."*

---

## 6. Referência da CLI (`guardian ledger`)

O Ledger é operado via CLI para batismo e relatórios:

| Comando | Descrição | Fase |
| :--- | :--- | :--- |
| `guardian ledger init` | Inicializa schemas e conexão com MongoDB. | 1 (Fundação) |
| `guardian scan` | Ingestão automática de contexto (Hook). | 2 (Descoberta) |
| `guardian ledger list-apps` | Lista aplicações descobertas e seus metadados. | 3 (Batismo) |
| `guardian ledger set-value` | Atribui valor financeiro (`RevenueAtRisk`). | 3 (Batismo) |
| `guardian ledger report` | Exibe o relatório de Risco vs. Receita. | 5 (Predição) |

## 7. Integração Técnica com o Ecossistema Atual (As-Is vs To-Be)

Como o Ledger se conecta ao código Go existente (`src/guardian_cli_go`) para fechar o gap.

### 6.1. Horus Hook (Scanner)

* **Ponto de Integração:** `cmd/guardian-cli/scan_cmd.go` (Função `runRealScan`)
* **Mudança:**
  * **Hoje:** O scanner apenas imprime no console ou salva JSON local.
  * **Com Ledger:** Após listar recursos (EC2/S3), o código injeta os dados no Ledger.
  * **Exemplo de Código:**

```go
        // scan_cmd.go (Conceitual)
        resources := aws.ListEC2Instances(region)
        
        // Novo Hook: Popula o grafo de descoberta
        ledger.IngestDiscovery(resources) 
```

### 6.2. Isis Brain (Remediation Decision)

* **Ponto de Integração:** `internal/isis/` (Novo pacote `decision_engine`)
* **Mudança:**
  * **Hoje:** Lógica binária (Tem vulnerabilidade? -> Conserta).
  * **Com Ledger:** Lógica ponderada por negício.
  * **Exemplo de Código:**

```go
        func ShouldRemediate(resourceID string) bool {
             ctx := ledger.GetContext(resourceID)
             if ctx.RevenueAtRisk > 50000 {
                 return false // Exige aprovação humana (The Hand)
             }
             return true // Auto-remediate
        }
```

### 6.3. CLI Management (Interface Humana)

* **Ponto de Integração:** Novo comando `guardian ledger` em `main.go`.
* **Subcomandos:**
  * `guardian ledger init` -> Prepara as collections no MongoDB.
  * `guardian ledger import` -> Lê tags AWS existentes e cria Apps.
  * `guardian ledger set-value <app-id> --revenue 50000` -> Atribui valor financeiro.

### 6.4. Persistência (MongoDB)

* **Ponto de Integração:** `internal/mongodb`
* **Novas Collections:**
  * `ledger_entities` (Apps, Business Units)
  * `ledger_graph` (Edges/Conexões: Resource -> App)
  * `ledger_valuation` (Tabelas de risco financeiro)

---

> **Conclusão:** O Ledger transforma o Guardian de um "Executor de Scripts" em um "Gestor de Ativos", alinhando a tecnologia à batida do coração financeiro da empresa.
