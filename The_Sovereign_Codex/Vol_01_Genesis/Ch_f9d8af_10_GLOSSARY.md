---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_f9d8af_10_GLOSSARY"
original_path: "Project_Documentations/00_ROOT/10_GLOSSARY.md"
migration_date: "2026-01-31"
---

# 10 Glossary

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/10_GLOSSARY.md`*

---

# 📖 Glossário - Guardian Agent Enterprise

> **Termos e conceitos utilizados no projeto.**

---

## A

### **Auto-Remediation**

Sistema que aplica correções automáticas para vulnerabilidades detectadas. Localizado em `src/guardian_agent/ai_agent/auto_remediation/`.

---

## B

### **BaseScannerWithErrorHandling**

Classe base que todos os scanners AWS herdam. Fornece tratamento de erros padronizado e métodos como `_safe_call()`.

---

## C

### **Compliance Framework**

Conjunto de regras para verificação de conformidade. Suportados: CIS, GDPR, HIPAA, PCI-DSS, LGPD, SOC 2, ISO 27001.

### **Cycle (Ciclo)**

Processo de atualização sequencial da documentação pelos 17 pilares. Gerenciado por `run_cycle.py`.

---

## D

### **Demo Mode / Demo Tier**

Modo de demonstração que usa o ISIS Mirror World (dados simulados) sem conectar à AWS real. Ativado com flag `--demo`.

---

## F

### **FFM (Foundation Framework Model)**

Pilar 01 da documentação. Contém releases, roadmap estratégico, e visão do projeto.

### **FinOps**

Módulo de otimização financeira: Burn Rate tracking, alertas de custo, integração com Telegram Bot.

---

## G

### **Guardian CLI**

Interface de linha de comando em Go (`src/guardian_cli_go/`). V2 do projeto com suporte a sandbox e scans concorrentes.

### **Guardian Agent**

Engine principal de scanning em Python (`src/guardian_agent/`). Núcleo do projeto.

---

## H

### **Horus Protocol**

Protocolo de verdade para schemas AWS. Representa a "realidade" - dados extraídos diretamente do botocore. Localizado em `12_Schema_Horus_Protocol/`.

---

## I

### **INDEX.md**

Arquivo obrigatório em cada pasta de documentação. Lista e descreve o conteúdo do diretório. Regra definida no Truth Directive.

### **ISIS Mirror World**

Sistema de simulação de alta fidelidade que espelha a AWS. Usado para demo mode e testes offline. "Sombra" do Horus Protocol. Localizado em `16_Mockups_ISIS/`.

---

## M

### **Matrix Service**

Serviço gRPC para comunicação entre CLI Go e Engine Python. Definido em `src/guardian_agent/ai_agent/proto/matrix.proto`.

### **MCP (Model Context Protocol)**

Servidor que expõe ferramentas do Guardian Agent para LLMs. Permite integração com Claude, GPT, etc. Localizado em `src/mcp/`.

### **MockSandbox**

Ambiente de sandbox que usa JSON schemas para simular respostas AWS. Parte do Demo Tier.

---

## O

### **Osiris Plan**

Plano estratégico v4.0 do projeto. Define as 4 células de trabalho e metas de cobertura.

### **Orbital Map**

Documento que mapeia "sistemas satélite" (scripts/, utils/, infrastructure/) e suas responsabilidades.

---

## P

### **Pillar (Pilar)**

Um dos 17 diretórios numerados em `Project_Documentations/`. Cada pilar tem um propósito específico definido no Truth Directive.

### **Propagation**

Mecanismo do ciclo de documentação onde mudanças em um pilar disparam atualizações em pilares dependentes.

---

## S

### **Scanner**

Componente que analisa um serviço AWS específico. Todos herdam de `BaseScannerWithErrorHandling`. Total: 719 arquivos cobrindo 107 serviços.

### **Sovereignty Module (Admin Decrees)**

Sistema de configuração administrativa para regras personalizadas de compliance.

---

## T

### **Truth Directive (Diretriz da Verdade)**

Lei constitucional da documentação. Define: 16 pilares, protocolo Zero Gap, e regra "Code Change = Doc Change". Arquivo: `TRUTH_DIRECTIVE.md`.

---

## Z

### **Zero Gap Protocol**

Princípio do Truth Directive: nenhuma pasta pode ficar sem INDEX.md, nenhum código pode mudar sem atualizar a documentação.

---

*Última atualização: 2026-01-02*
