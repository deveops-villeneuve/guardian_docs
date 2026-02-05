---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_2b1807_LEDGER_USER_GUIDE"
original_path: "Project_Documentations/18_Guardian_CLI/LEDGER_USER_GUIDE.md"
migration_date: "2026-01-31"
---

# Ledger User Guide

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/LEDGER_USER_GUIDE.md`*

---

# Guia do Usuário: The Ledger (O Cerebelo Financeiro)

**Versão:** 1.0.0 (Guardian CLI v2.0)
**Módulo:** Business Context Core

---

## 📘 Visão Geral

O módulo **The Ledger** é o componente responsável por transformar o Guardian de um simples executor técnico para um parceiro estratégico. Ele permite que o agente entenda o **Valor Financeiro** e a **Criticidade de Negócio** de cada recurso que protege.

## 🚀 Começando

Para utilizar o Ledger, você deve interagir com o subcomando `guardian ledger`.

### 1. Inicialização

Antes de tudo, é necessário preparar o terreno (Coleções MongoDB e Índices).

```bash
guardian ledger init
```

*Saída esperada:* `✅ Ledger Repository Connected.`

### 2. Descoberta Automática

O Ledger se alimenta do `guardian scan`. Ao rodar um scan normal, o Guardian automaticamente tenta inferir o contexto de negócio das tags AWS (`Project`, `Service`, `App`).

```bash
guardian scan --account 123456789012 --region us-east-1
```

*Observe nos logs:*

```text
🧠 The Ledger: Ingesting Business Context...
   Context Ingestion Queued (Async)
```

### 3. Listagem de Aplicações

Para ver o que o Guardian descobriu (ou "sonhou"):

```bash
guardian ledger list-apps
```

| APP ID | NAME | RISK/HOUR | CRITICALITY |
| :--- | :--- | :--- | :--- |
| `checkout-svc` | Checkout Service | R$ 0.00 | MEDIUM |
| `frontend-ui` | Frontend Ui | R$ 0.00 | LOW |

### 4. Atribuição de Valor (O Batismo)

É aqui que o humano ensina a máquina. Você deve dizer ao Guardian quanto custa se aquela aplicação parar.

**Exemplo:** "O Checkout fatura R$ 50.000,00 por hora."

```bash
guardian ledger set-value "checkout-svc" --revenue 50000.00
```

### 5. Relatório de Predição

Depois de atribuir valores, você pode pedir ao Guardian uma previsão de **Receita em Risco**.

```bash
guardian ledger report
```

*Saída:*

```text
🔮  THE LEDGER: PREDICTION REPORT
============================================================
💰 Total Revenue at Risk:   R$ 50000.00 / hour
📅 Monthly Exposure (est):  R$ 36000000.00 / month

💡 Insight: Infrastructure failure is now quantifiable.
```

---

## 🧠 Como o Isis Usa Isso?

Com o Ledger ativo, o **Isis Decision Engine** (Módulo de Cura) muda seu comportamento:

1. **Antes de Matar/Desligar:** Ele consulta o Ledger.
2. **Verificação de FinOps:**
    * Se a aplicação tiver a tag `seasonality:keep-alive`, ele **NÃO** sugere downsize, mesmo que a CPU esteja baixa.
3. **Proteção de Receita:**
    * Se `RevenueAtRisk` > R$ 10k/hora, ações destrutivas automáticas são **Bloqueadas** e escaladas para um humano.

## 🛠️ Comandos de Referência

| Comando | Descrição |
| :--- | :--- |
| `init` | Prepara o banco de dados. |
| `list-apps` | Mostra o inventário de negócio. |
| `set-value <id> --revenue <val>` | Atribui valor em Reais/Hora. |
| `report` | Exibe o dashboard financeiro no terminal. |
