---
codex: Guardian Agent Enterprise
volume: "Vol_07_Report_Chronicles"
volume_title: "Crônicas de Relatórios"
chapter_id: "Ch_dd92de_06_THE_HARVEST_CYCLE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/06_THE_HARVEST_CYCLE.md"
migration_date: "2026-01-31"
---

# 06 The Harvest Cycle

> *From 📊 Crônicas de Relatórios | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/06_THE_HARVEST_CYCLE.md`*

---

# 🍂 O Ciclo de Colheita: Manual de Cultivo Tático

**Versão:** 3.0 (Organic Operations)
**Resumo:** Procedimentos padrão para lidar com Pragas (Segurança), Enxertos (Mudanças) e Poda (Custos).

"O Guardian não conserta máquinas; ele cura o jardim. Aqui definimos como o Jardineiro (Você) usa as ferramentas para garantir que a Seiva (Dinheiro) flua apenas para os frutos saudáveis."

---

## Cenário 1: Contendo uma Praga na Raiz (Critical Incident)

**O Problema:** Uma chave de acesso *root* é criada indevidamente na conta AWS principal às 02:00 da manhã.
**A Metáfora:** Um fungo tóxico está tentando acessar o sistema vascular da árvore principal para drenar a seiva.

### Passo 1: O Pulso de Dor (Detecção & Contexto)

* **Interface:** Sensor de Pulso (Telegram/Slack).
* **O Alerta para o Alex (CISO):**
    > "🍄 **Esporo Tóxico Detectado na Raiz Mestra.**
    >
    > * **Local:** Conta AWS #Production (Tronco).
    > * **Sintoma:** Chave Root criada por IP desconhecido (Rússia).
    > * **Risco de Seiva:** R$ 2.5 Milhões/hora (Vazamento de Dados Clientes).
    > * **Profundidade da Raiz (Confidence):** 1.0 (Logs confirmados).
    >
    > **Ação Sugerida:** Cauterizar Acesso."

### Passo 2: A Cauterização (Ação Autônoma)

Como a *Profundidade da Raiz* é 1.0 (Certeza Absoluta) e o Risco Financeiro é Alto, a **Casca Seletiva** autoriza a ação defensiva imediata.

* **Ação do Ramo Isis:** Bloqueia o usuário IAM e isola a VPC.
* **Feedback:** "🛡️ Praga isolada em 3s. Nenhuma seiva vital perdida."

### Passo 3: A Cura (Remediação Humana)

Alex acorda e valida a limpeza usando a **Tesoura de Poda (CLI)**.

```bash
$ guardian heal --target user:root --strategy rotate-keys

🌱 Iniciando Protocolo de Cura...
[✓] Chaves comprometidas podadas.
[✓] Novas credenciais geradas no Cofre Seguro.
[✓] Cicatriz (Log Forense) registrada: Hash x99...

🤝 Cadeia de Apoio:
   - Para o CFO: Multa LGPD (R$ 10M) evitada.
   - Para o Auditor: Evidência de defesa preservada.

```

---

## Cenário 2: O Enxerto Seguro (Deploy Complexo)

**O Problema:** A Ana (SRE) precisa implantar uma nova arquitetura de microserviços (um novo ramo) sem quebrar a Produção.
**A Metáfora:** Enxertar um ramo exótico no Tronco Principal. Se houver rejeição, a árvore adoece.

### Passo 1: Cultivo no Viveiro (Simulação)

Ana não planta direto na floresta. Ela usa o **Viveiro de Mudas (Shadow Executor)**.

```bash
$ guardian cultivate --source ./terraform-new-stack --mode nursery

🌱 Preparando Viveiro (Ambiente Espelho Local)...
[✓] DNA da Produção clonado (Topologia).
[✓] Solo isolado (Sem conexão com dados reais).
[✓] Custo do Teste: R$ 0,00.

```

### Passo 2: Teste de Compatibilidade (Validação)

Ana aplica o enxerto no Viveiro. O Guardian detecta que o novo ramo consome recursos demais.

* **Alerta da CLI:**

> "⚠️ **Rejeição Metabólica Detectada.**
> O novo ramo `payment-v2` exige instâncias `r5.4xlarge`, mas o orçamento do solo permite apenas `t3.medium`.
> **Risco de Homeostase:** Aumento de custo mensal de R$ 4.500 sem aumento proporcional de receita.
> **Sugestão:** Otimizar recursos antes de enxertar."

### Passo 3: O Enxerto Real (Grafting)

Ana ajusta o código (Terraform) para usar instâncias menores e tenta novamente. O sistema aprova.

```bash
$ guardian graft --target production --strategy canary

🌳 Iniciando Enxerto Controlado...
[✓] Ramo fundido a 10% da árvore (Canary Release).
[✓] Fluxo de Seiva: Estável.
[✓] Saúde da Casca: Intacta.

Soberania exercida. Novo ramo florescendo.

```

---

## Cenário 3: A Poda de Homeostase (FinOps Ativo)

**O Problema:** Um cluster de desenvolvimento está ligado e ocioso há 10 dias.
**A Metáfora:** Um galho seco que continua consumindo água inutilmente.

### Passo 1: O Diagnóstico de Seca

O sistema (FinOps) percebe que o ramo `dev-cluster-alpha` não produz fotossíntese (CPU < 1%) há uma semana.

### Passo 2: A Pergunta ao Jardineiro

O sistema envia uma mensagem ao dono do recurso (Pedro) via **Sensor de Pulso**:

> "🍂 **Galho Seco Identificado: `dev-cluster-alpha**`
>
> * **Desperdício de Seiva:** R$ 5.000/mês drenados.
> * **Estado:** Sem atividade há 168 horas.
>
>
> Você deseja podar este ramo para fortalecer o Tronco Principal?
> [ ✂️ Podar Agora ]  [ 💧 Regar (Manter) ]"

### Passo 3: A Poda (Ação)

Pedro clica em "Podar Agora".

* **Ação:** O Guardian remove os recursos AWS.
* **Fruto Gerado (Relatório):**

> "✂️ Poda Realizada.
> **Impacto no CFSC:** + R$ 60.000/ano (Margem Preservada).
> **Homeostase:** Restaurada.
> O Solo agradece."

---

## Resumo dos Novos Comandos (Cheat Sheet)

| Comando | Função Antiga | Significado Botânico |
| --- | --- | --- |
| `guardian cultivate` | `init / plan` | Preparar o solo e testar a muda no viveiro. |
| `guardian graft` | `apply / deploy` | Fundir o novo código à árvore viva (Produção). |
| `guardian prune` | `delete / destroy` | Cortar gastos, remover riscos ou eliminar pragas. |
| `guardian heal` | `restore / fix` | Cicatrizar feridas e restaurar a saúde sistêmica. |
