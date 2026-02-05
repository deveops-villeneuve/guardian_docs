---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_80b5f3_ISIS_SELF_CORRECTION"
original_path: "Project_Documentations/18_Guardian_CLI/ISIS_SELF_CORRECTION.md"
migration_date: "2026-01-31"
---

# Isis Self Correction

> *From 📙 O Território Físico | Source: `Project_Documentations/18_Guardian_CLI/ISIS_SELF_CORRECTION.md`*

---

# Isis Self-Correction Protocol

## 1. Visão Geral

O **Protocolo de Auto-Correção Isis** transforma o módulo Isis de um observador passivo ("Mundo Espelho") em um sistema imunológico ativo. Ele permite que o Guardian Agent detecte vulnerabilidades críticas na infraestrutura AWS e execute ações de remediação autonômicas para neutralizar ameaças em tempo real.

## 2. Arquitetura do Sistema Imune

O protocolo opera em um ciclo fechado de **OODA Loop** (Observe, Orient, Decide, Act):

1. **Observe (Scanner):** O módulo `Scanner` (Horus) detecta anomalias e as registra no banco de dados (`guardian_isis.findings`).
2. **Orient (Isis):** O comando `isis remediate` consulta o banco de dados em busca de *findings* com severidade `CRITICAL` ou `HIGH`.
3. **Decide (Engine):** O `Remediation Engine` mapeia o problema para uma solução pré-aprovada (ex: Bucket Público -> Bloquear Acesso).
4. **Act (AWS Client):** O agente executa a chamada de API necessária para alterar o estado do recurso na nuvem.

### Diagrama de Fluxo

```mermaid
sequenceDiagram
    participant User
    participant CLI as Guardian CLI
    participant DB as MongoDB (Findings)
    participant Engine as Remediation Engine
    participant AWS as AWS Cloud

    User->>CLI: guardian-cli isis remediate
    CLI->>DB: GetFindings(Severity=CRITICAL|HIGH)
    DB-->>CLI: List of Findings
    loop For Each Finding
        CLI->>Engine: ExecuteFix(FindingID, ResourceID)
        alt Fix Available
            Engine->>AWS: Client.Remediate() (e.g. BlockPublicAccess)
            AWS-->>Engine: Success
            Engine-->>CLI: "✅ REMEDIATED"
        else No Fix
            Engine-->>CLI: "❌ No Auto-Fix"
        end
    end
```

## 3. Comandos e Uso

### Iniciar Remediação

Executa o ciclo de correção. Requer privilégios de **Tier Enterprise**.

```bash
# Comando Principal
guardian-cli isis remediate

# Alias
guardian-cli isis heal
```

### Exemplo de Saída

```text
🛡️  ISIS SELF-CORRECTION PROTOCOL INITIATED 🛡️
---------------------------------------------------
🔍 Scanning Mirror World for actionable findings... Found 3 findings.

⚡ ACTION REQUIRED: [CRITICAL] S3_PUBLIC_ACCESS on guardian-data (s3_bucket)
🔧 Applying Fix: Block Public Access on 'guardian-data'...
   ✅ REMEDIATED

⚡ ACTION REQUIRED: [HIGH] EC2_COMPROMISED on i-0123456789 (ec2_instance)
🔧 Applying Fix: Quarantine Instance 'i-0123456789'...
   ✅ REMEDIATED

---------------------------------------------------
📊 SUMMARY: Detected 2 Actionable | ✅ 2 Fixed | ❌ 0 Failed
```

## 4. Matriz de Remediação (V1.0)

A versão atual suporta as seguintes correções automatizadas:

| Finding ID | Gatilho (Issue String) | Ação Executada | Serviço Alvo |
| :--- | :--- | :--- | :--- |
| `s3-public-bucket` | `PUBLIC`, `BUCKET` | **BlockPublicAccess:** Ativa todas as travas de acesso público (BlockPublicAcls, IgnorePublicAcls, BlockPublicPolicy, RestrictPublicBuckets). | AWS S3 |
| `ec2-compromised` | `COMPROMISED` | **QuarantineInstance:** 1. Cria Security Group de quarentena. 2. Remove todas as regras de saída (Egress). 3. Substitui os SGs da instância pelo de quarentena. | AWS EC2 |
| `ec2-open-ssh` | `OPEN`, `SSH` | **RevokeIngress:** Revoga especificamente a regra de entrada para a porta 22 (TCP) do CIDR `0.0.0.0/0`. | AWS EC2 |

## 5. Segurança e Controles

* **Tier Gating:** Apenas usuários com `GUARDIAN_USER_TIER=enterprise` podem invocar o protocolo.
* **Fail-Safe:** O sistema falha de forma segura (log only) se não conseguir conectar ao banco de dados ou autenticar na AWS.
* **Auditabilidade:** Todas as ações são logadas no output padrão (futuramente integrado ao Audit Ledger).
