---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_a9424e_05_GARDENING_TOOLS"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/05_GARDENING_TOOLS.md"
migration_date: "2026-01-31"
---

# 05 Gardening Tools

> *From 📁 Miscellaneous | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/05_GARDENING_TOOLS.md`*

---

# 🛠️ 05. The Gardening Tools (Ferramentas de Cultivo)

> **"Um Jardineiro é tão bom quanto suas ferramentas. O Guardian oferece três interfaces distintas para três momentos do cultivo."**

Este documento define como as interfaces do Guardian (Bot, UI, CLI) permitem ao Jardineiro interagir com o **CFSC** para tomar decisões financeiras e técnicas.

---

## 1. O Triângulo de Ferramentas

Cada interface tem um propósito biológico específico:

### ⌚ O Sensor de Pulso (Antigo Bot - The Hand)

* **Persona:** Alex (CISO) e Ana (SRE) em movimento.
* **Propósito:** **Reflexo Imunológico**. Notificação instantânea de dor (ataque/custo) com opções binárias de resposta.
* **Metáfora:** Sentir a temperatura da planta.

### 🚁 A Copa / Visão Aérea (Antigo UI - Panopticon)

* **Persona:** Alex (Estratégia) e Carlos (CFO).
* **Propósito:** **Diagnóstico Sistêmico**. Visualizar a saúde da floresta inteira, mapas de calor de custo e topologia.
* **Metáfora:** Sobrevoar o jardim para ver onde falta água.

### ✂️ A Tesoura de Poda (Antigo CLI - Supreme Command)

* **Persona:** Ana (Engenharia) e Operadores.
* **Propósito:** **Cirurgia de Precisão**. Executar enxertos complexos, podas em massa e tratamentos de raiz.
* **Metáfora:** A mão na terra. Onde o trabalho duro acontece.

---

## 2. O Fluxo de Polinização (Deep Contextual Handoff)

O segredo da produtividade é que a informação (polén) viaja entre as ferramentas sem se perder.

```mermaid
sequenceDiagram
    autonumber
    
    box "Infraestrutura (Solo)" #f9f9f9
        participant AWS as ☁️ AWS (O Território)
        participant Shadow as 🌪️ Viveiro (Simulador)
    end

    box "Guardian Core (Tronco)" #e1f5fe
        participant Horus as 🦅 Horus (Olho)
        participant Ledger as 🧠 Ledger (Raiz Mestra)
        participant Casca as 🛡️ Casca Seletiva
        participant Isis as ⚕️ Isis (Curandeira)
    end

    box "Ferramentas do Jardineiro" #e8f5e9
        participant Sensor as ⌚ Sensor de Pulso (Bot)
        participant Copa as 🚁 A Copa (UI)
        participant Tesoura as ✂️ Tesoura (CLI)
    end

    Note over AWS, Horus: ⚡ ATO 1: O SINAL DE DOR<br/>Uma praga (Vulnerabilidade) drena a seiva.

    AWS->>Horus: ⚠️ Anomalia Detectada (High Cost Spike)
    Horus->>Ledger: Qual a Profundidade da Raiz desta planta?
    Ledger-->>Horus: Retorno: {App: "Checkout", Risco: R$ 50k/h, Raiz: 1.0 (Firme)}

    Horus->>Casca: Solicitar Poda de Emergência
    
    rect rgb(255, 240, 240)
        Note over Casca, Sensor: 🛑 A CASCA REAGE<br/>Risco Financeiro > Limite Autônomo.<br/>Chamar o Jardineiro.
        Casca-->>Sensor: 🚀 Alerta: Podar agora? [Sim/Não]
    end

    Note over Sensor, Copa: ⚡ ATO 2: O DIAGNÓSTICO<br/>Do Reflexo para a Visão Aérea.

    Sensor->>Copa: Deep Link (Contexto Completo)
    Copa->>Copa: Renderiza Mapa de Calor da Praga
    Note right of Copa: O Jardineiro vê que a praga<br/>se espalhou por 3 galhos.

    Note over Copa, Tesoura: ⚡ ATO 3: A AÇÃO CIRÚRGICA<br/>Da Visão para a Mão na Terra.

    Copa->>Tesoura: Gerar Snippet de Cura (Copy/Paste)
    Tesoura->>Shadow: guardian cultivate (Testar no Viveiro)
    Shadow-->>Tesoura: 🌱 Sucesso. Sem efeitos colaterais.
    Tesoura->>AWS: guardian heal --apply (Curar em Prod)
    
    AWS-->>Isis: Praga Eliminada.
    Isis->>Ledger: Atualizar Status = Saudável.
```

---

## 3. Design de Transição (Sem Perda de Contexto)

### 🌐 Transição 1: Alerta → Visão (Sensor → Copa)

* **Antes:** Recebia alerta "EC2 Error". Abria o dashboard e procurava o ID.
* **Agora:** Botão `[🔍 Analisar na Copa]`. Abre o dashboard focado no nó, com o zoom ajustado e o histórico financeiro carregado.

### 🔧 Transição 2: Visão → Ação (Copa → Tesoura)

* **Antes:** Via o erro no dashboard. Abria o terminal e digitava comandos de cabeça (perigoso).
* **Agora:** O Dashboard tem um botão `[Gerar Comando de Cura]`.
  * Copia para o clipboard: `guardian heal --target i-0abc --strategy isolate --context incident-99`
  * Garante sintaxe perfeita e anexa o ID do incidente para auditoria.

### 🏆 Transição 3: Ação → Colheita (Tesoura → Relatório)

* **Antes:** Comando rodava, tela preta. Ninguém sabia o valor gerado.
* **Agora:** Ao terminar, a CLI gera um **Card de Colheita**:
    > "🍂 **Poda Concluída.**
    > Economia gerada: R$ 500/mês.
    > Risco mitigado: Crítico."
  * Esse card é enviado automaticamente para o canal do Slack do time.

---

> **Conclusão:** as ferramentas não competem; elas colaboram. O Sensor avisa, a Copa orienta, a Tesoura resolve.
