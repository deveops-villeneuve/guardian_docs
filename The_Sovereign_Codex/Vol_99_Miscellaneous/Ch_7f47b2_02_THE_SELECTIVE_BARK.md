---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_7f47b2_02_THE_SELECTIVE_BARK"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/02_THE_SELECTIVE_BARK.md"
migration_date: "2026-01-31"
---

# 02 The Selective Bark

> *From 📁 Miscellaneous | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/02_THE_SELECTIVE_BARK.md`*

---

# 🪵 02. The Selective Bark (A Casca Seletiva)

> **"A autonomia sem limites é o caminho para a infecção. O Guardian opera sob uma Casca Seletiva que protege a vida da árvore."**

Este documento define a **Casca Seletiva** (Selective Bark) que impede o Guardian de causar danos sistêmicos (necrose) devido a reflexos incorretos.

---

## 1. O Princípio da Homeostase (Proteção do CFSC)

Antes de qualquer ação de Poda autônoma (Isis), o sistema calcula o impacto na **Raiz Mestra (CFSC)**. O objetivo não é apenas "não quebrar", é "não perder dinheiro".

### A Lógica da Casca

```mermaid
graph TD
    A[Start: Poda Solicitada] --> B{Possui Tag de Dono?}
    B -- Não --> C[🛑 Bloqueio: Sem Jardineiro Responsável]
    B -- Sim --> D{Profundidade da Raiz > 0.8?}
    D -- Não --> E[🛑 Bloqueio: Raiz Rasa]
    D -- Sim --> F{Custo Risco > Custo Remédio?}
    F -- Não (Risco Baixo) --> G[🛑 Bloqueio: Custo Colateral Excessivo]
    F -- Sim (Risco Alto) --> H{Dentro do Limite de 5%?}
    H -- Não (Muitos Galhos) --> I[🛑 Bloqueio: Risco de Necrose (Blast Radius)]
    H -- Sim --> J[✅ Aprovação: Executar Poda]
    
    style C fill:#ffcccc,stroke:#ff0000
    style E fill:#ffcccc,stroke:#ff0000
    style G fill:#ffcccc,stroke:#ff0000
    style I fill:#ffcccc,stroke:#ff0000
    style J fill:#ccffcc,stroke:#00ff00
```

* **Lógica:**
  * Se `Risk_Cost < Remediation_Cost` -> **A Casca Endurece (Bloqueio)**. O sistema se recusa a agir.
  * Se `Risk_Cost > Remediation_Cost` -> **Permeável** (Permite ação, se a Raiz for Profunda).

---

## 2. Renovação de Votos (TTL da Raiz)

Para mitigar o risco de o mapa estar desatualizado, implementamos o **TTL de Raiz**.

* **Cenário:** O Guardian quer podar uma instância de Dev "seca".
* **Check de Governança:**
    1. A etiqueta `guardian:owner` foi validada nos últimos 30 dias? (Água recente?)
    2. A **Profundidade da Raiz** é > 0.8?
* **Ação:**
  * **Sim:** Executar Poda.
  * **Não (Raiz Seca):** Enviar confirmação ao Jardineiro ("Ainda cultivando isso?") antes de cortar.

---

## 1. Visão e Propósito

O **The Ledger** é o hardware onde roda o **CFSC (Crypto Financial Sovereign Core)**. Enquanto o **Horus** vê a infraestrutura (IPs, Portas) e o **Isis** executa ações, o **Ledger** mantém o estado financeiro da árvore. `Max_Concurrent_Pruning = 5%` (Configurável).

* **Cenário de Extinção:** Se uma praga exigir podar 50% da frota, a Casca **trava** e aciona o "Protocolo de Emergência Humana"### ⌚ O Sensor de Pulso (Antigo Bot - The Hand)
* **Persona:** Alex (CISO) e Ana (SRE) em movimento.
* **Propósito:** **Reflexo Imunológico**. Notificar perturbações no CFSC (ex: Drenagem Rápida de Seiva).
* **Metáfora:** Sentir a temperatura da planta.

---

## 3. Protocolo de Contenção de Necrose (Anti-Blast)

O Agente nunca pode podar mais de uma porcentagem fixa da floresta de uma vez só.

* **Política Global:** `Max_Concurrent_Pruning = 5%` (Configurável).
* **Cenário de Extinção:** Se uma praga exigir podar 50% da frota, a Casca **trava** e aciona o "Protocolo de Emergência Humana" (Sensor de Pulso -> Red Alert).

---

## 4. Profundidade da Raiz: O Índice de Certeza

Todo nó no *The Garden* possui uma força que determina a autonomia permitida.

| Profundidade | Origem | Autonomia Permitida |
| :--- | :--- | :--- |
| **1.0 (Profunda)** | Validação Humana explícita (Tagging). | ✅ Full Autonomy (Poda, Isolamento). |
| **0.5 - 0.9 (Média)** | Scanner/Heurística. | ⚠️ Limited (Apenas Isolamento). Requer Confirmação para Poda. |
| **< 0.5 (Superficial)** | Ativo novo/sem tags. | ❌ Read-Only. Apenas Alertas. |

> **Decaimento:** A profundidade cai 0.1 a cada mês sem revalidação.

---

## 5. Matriz de Decisão Tática

| Ação | Condição Necessária (E Lógica) | Fallback (Se a Casca Bloquear) |
| :--- | :--- | :--- |
| **Terminate EC2** | `RootDepth > 0.9` AND `Risk > Asset_Value` | Enviar "Pruning Request" para o Jardineiro via Slack. |
| **Isolate SG** | `RootDepth > 0.5` AND `Tier != Tier 0` | Alerta Crítico para SOC. |
| **Resize RDS** | `Seasonality != keep-alive` AND `Usage < 5%` | Sugestão no Relatório Mensal. |
| **Block IAM User** | `Activity = Anomalous` AND `User != BreakGlass` | MFA Challenge (Forçar Reautenticação). |
