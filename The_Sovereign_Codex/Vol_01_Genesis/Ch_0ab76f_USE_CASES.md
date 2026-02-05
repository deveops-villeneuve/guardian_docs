---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_0ab76f_USE_CASES"
original_path: "Project_Documentations/04_Architecture/00_business/USE_CASES.md"
migration_date: "2026-01-31"
---

# Use Cases

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/00_business/USE_CASES.md`*

---

# 📘 Use Cases - Guardian Agent

> Cenários de Uso Principais

## UC01: Security Scan Básico

**Ator:** Security Analyst
**Tier:** Todos
**Pré-condição:** Usuário autenticado, conta AWS configurada

### Fluxo Principal
1. Usuário executa `guardian-cli scan --account 123456789012 --all`
2. Sistema valida entitlements do usuário
3. Sistema descobre recursos AWS na conta
4. Sistema executa 412+ scanners
5. Sistema gera findings com severidade
6. Sistema exibe resultados no terminal

### Fluxo Alternativo (Demo Tier)
3a. Sistema redireciona para LocalStack
3b. Sistema usa dados simulados

---

## UC02: Compliance Check

**Ator:** Compliance Officer
**Tier:** Pro+
**Pré-condição:** Scan realizado

### Fluxo Principal
1. Usuário solicita `guardian-cli compliance check --framework cis`
2. Sistema mapeia findings para controles CIS
3. Sistema calcula score de compliance (0-100)
4. Sistema identifica gaps
5. Sistema gera recomendações

---

## UC03: Device Flow Authentication

**Ator:** Usuário CLI
**Tier:** Todos
**Pré-condição:** CLI instalado

### Fluxo Principal
1. Usuário executa `guardian-cli auth login`
2. CLI solicita device code ao servidor
3. Servidor retorna {device_code, user_code, verification_uri}
4. CLI exibe código ao usuário
5. Usuário acessa portal web e insere código
6. Servidor valida e aprova
7. CLI recebe access_token
8. CLI salva token localmente

---

## UC04: Auto-Remediation

**Ator:** Security Admin
**Tier:** Enterprise
**Pré-condição:** Finding crítico detectado

### Fluxo Principal
1. Sistema detecta S3 bucket público
2. Sistema verifica política de auto-remediation
3. Sistema executa playbook de correção
4. Sistema modifica ACL do bucket
5. Sistema registra ação no audit log
6. Sistema notifica usuário

---

## UC05: MCP Integration

**Ator:** AI Assistant (Claude, Cursor)
**Tier:** Pro+
**Pré-condição:** MCP Server running

### Fluxo Principal
1. AI solicita scan via MCP protocol
2. MCP Server valida request
3. MCP Server delega ao Scanner Engine
4. Scanner executa análise
5. MCP Server formata resultado
6. AI recebe findings estruturados

---

## UC06: Report Generation

**Ator:** Auditor
**Tier:** Todos
**Pré-condição:** Scans realizados

### Fluxo Principal
1. Usuário solicita relatório de compliance
2. Sistema agrega findings por framework
3. Sistema calcula métricas
4. Sistema gera documento (PDF/JSON)
5. Sistema entrega relatório

---

## UC07: Demo Tier Training

**Ator:** Novo Usuário
**Tier:** Demo
**Pré-condição:** Registro concluído

### Fluxo Principal
1. Usuário inicia scan no Demo Tier
2. Sistema usa LocalStack (não AWS real)
3. Chaos Monkey injeta falhas controladas (20%)
4. Auto-Healing recupera de erros
5. Usuário aprende sem custo AWS
6. Sistema rastreia economia

---

## Use Case Diagram

```mermaid
graph TB
    subgraph Actors
        A1[Security Analyst]
        A2[Compliance Officer]
        A3[Admin]
        A4[Auditor]
        A5[AI Assistant]
    end

    subgraph "Guardian Agent"
        UC1[Scan]
        UC2[Compliance]
        UC3[Auth]
        UC4[Remediation]
        UC5[MCP]
        UC6[Report]
    end

    A1 --> UC1
    A1 --> UC3
    A2 --> UC2
    A2 --> UC6
    A3 --> UC4
    A4 --> UC6
    A5 --> UC5
```
