---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_1f7628_APPLICATION_EGO"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/02_core_identity/APPLICATION_EGO.md"
migration_date: "2026-01-31"
---

# Application Ego

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/04_Architecture/01_Application_Layers/02_core_identity/APPLICATION_EGO.md`*

---

# 🧠 Application EGO - Guardian Agent Core Identity

> **O "EU" da Aplicação - Estrutura Funcional Central**

Este documento define a identidade central (EGO) do Guardian Agent Enterprise, sua consciência operacional e como ele "pensa".

---

## 🌟 O EGO do Guardian Agent

```
┌─────────────────────────────────────────────────────────────┐
│                    GUARDIAN AGENT EGO                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│           ┌─────────────────────────────┐                   │
│           │      AI CONSCIOUSNESS       │                   │
│           │   (Arbitration + Oracle)    │                   │
│           └──────────────┬──────────────┘                   │
│                          │                                   │
│     ┌────────────────────┼────────────────────┐             │
│     │                    │                    │             │
│     ▼                    ▼                    ▼             │
│ ┌─────────┐       ┌───────────┐       ┌───────────┐        │
│ │ SCANNER │       │ ANALYZER  │       │ REMEDIATE │        │
│ │ (Eyes)  │       │ (Brain)   │       │ (Hands)   │        │
│ └────┬────┘       └─────┬─────┘       └─────┬─────┘        │
│      │                  │                   │               │
│      └──────────────────┼───────────────────┘               │
│                         ▼                                    │
│              ┌─────────────────────┐                        │
│              │    ORCHESTRATOR     │                        │
│              │  (Central Nervous)  │                        │
│              └─────────────────────┘                        │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🎯 Componentes do EGO

### 1. 👁️ Scanner (Os Olhos)

**Localização:** `src/guardian_agent/scanner/` (755 arquivos!)

O Scanner é a **percepção** do Guardian Agent. Ele vê o mundo AWS:

| Categoria | Tipos | Exemplos |
|-----------|-------|----------|
| **Compute** | EC2, Lambda, ECS | Instâncias, funções |
| **Storage** | S3, EBS, EFS | Buckets, volumes |
| **Database** | RDS, DynamoDB | Clusters, tabelas |
| **Security** | IAM, KMS, GuardDuty | Policies, keys |
| **Network** | VPC, CloudFront | Subnets, distribuições |
| **+ 25 categorias** | ... | ... |

```python
# O Scanner "vê" um recurso e retorna sua estrutura
scanner.scan_ec2() → List[EC2Instance]
scanner.scan_s3() → List[S3Bucket]
```

---

### 2. 🧠 Analyzer (O Cérebro)

**Localização:** `src/guardian_agent/analyzer/`

O Analyzer é o **pensamento analítico**. Ele processa o que o Scanner vê:

| Função | Propósito |
|--------|-----------|
| **Compliance** | Avalia conformidade com frameworks |
| **Risk Assessment** | Calcula pontuação de risco |
| **Cost Analysis** | Analisa gastos e otimizações |

```python
# O Analyzer "pensa" sobre os recursos
analyzer.analyze_compliance(resources) → ComplianceReport
analyzer.calculate_risk_score(findings) → RiskScore
```

---

### 3. ✋ Auto-Remediation (As Mãos)

**Localização:** `src/guardian_agent/ai_agent/auto_remediation/`

A Remediação são as **ações** do Guardian Agent. Ele corrige problemas:

| Ação | Exemplo |
|------|---------|
| **Encrypt** | Ativa encryption em S3 |
| **Restrict** | Fecha Security Groups |
| **Tag** | Adiciona tags de compliance |
| **Delete** | Remove recursos órfãos |

```python
# As "mãos" executam ações corretivas
remediation.apply_fix(finding) → RemediationResult
```

---

### 4. 🎭 Arbitration (O Juiz Interno)

**Localização:** `src/guardian_agent/ai_agent/arbitration/`

A Arbitragem é o **sistema de decisão**. Quando há conflito, ela decide:

```
Conflito: "Devo deletar este recurso?"
         ↓
    Arbitration
         ↓
Decisão: "Não, tem dependências ativas"
```

---

### 5. 🔮 Oracle (A Intuição)

**Localização:** `src/guardian_agent/ai_agent/oracle/`

O Oracle é a **previsão**. Ele antecipa problemas:

```
Oracle: "Este bucket terá breach em 7 dias se não encriptar"
```

---

### 6. 🎼 Orchestrator (Sistema Nervoso Central)

**Localização:** `src/guardian_agent/orchestrator.py`

O Orchestrator **coordena tudo**. Ele é a medula espinhal:

```python
class ScanOrchestrator:
    def run_full_scan(self):
        # 1. Coleta (Scanner)
        resources = self.scanner.scan_all()

        # 2. Análise (Analyzer)
        findings = self.analyzer.analyze(resources)

        # 3. Decisão (Arbitration)
        actions = self.arbitrator.decide(findings)

        # 4. Ação (Remediation)
        results = self.remediation.execute(actions)

        return ScanReport(resources, findings, results)
```

---

## 🌐 Fluxo de Consciência

```mermaid
flowchart LR
    subgraph PERCEPTION["👁️ Percepção"]
        SCAN[Scanner]
    end

    subgraph COGNITION["🧠 Cognição"]
        ANALYZE[Analyzer]
        ORACLE[Oracle]
        ARBITRATE[Arbitration]
    end

    subgraph ACTION["✋ Ação"]
        REMEDIATE[Remediation]
    end

    SCAN --> ANALYZE
    ANALYZE --> ORACLE
    ORACLE --> ARBITRATE
    ARBITRATE --> REMEDIATE
    REMEDIATE -.-> SCAN
```

---

## 📊 Métricas do EGO

| Componente | Arquivos | Complexidade |
|------------|----------|--------------|
| **Scanner** | 755 | Alta (21K schemas) |
| **AI Agent** | 55 | Média-Alta |
| **Analyzer** | 5 | Média |
| **Orchestrator** | 1 | Crítico |

---

## 🔗 Referências

- [NEURAL_NETWORK_ARCHITECTURE.md](./NEURAL_NETWORK_ARCHITECTURE.md)
- `AI_AGENT_ARCHITECTURE_GUIDE.md`

---

*Atualizado: 2026-01-02 | Release 06*
