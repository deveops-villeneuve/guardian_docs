# 🌳 Arquitetura de Modelos de Dados

## O Protocolo Horus e o Mundo Espelho ISIS

> _"O Horus Protocol representa a Verdade (schemas reais). O ISIS Mirror World representa a Sombra (simulação fiel)."_

---

## 🎯 Visão Geral

O Guardian Agent Enterprise utiliza dois pilares complementares para modelagem de dados AWS:

```text
┌─────────────────────────────────────────────────────────────────┐
│                    DATA MODEL ARCHITECTURE                       │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   📜 12_Schema_Horus_Protocol      🌙 16_Mockups_ISIS            │
│   ════════════════════════         ═══════════════════           │
│   A VERDADE                        A SOMBRA                      │
│   Schemas extraídos do             Mock data para                │
│   botocore real                    simulação offline             │
│                                                                  │
│   415 serviços AWS                 415 serviços AWS              │
│   21,744 arquivos JSON             21,744 arquivos JSON          │
│   150 MB                           150 MB                        │
│                                                                  │
│   Fonte: AWS botocore              Fonte: Horus + faker          │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## � Métricas Atuais

| Métrica           | Horus Protocol     | ISIS Mirror     | The Ledger (Novo)       |
| ----------------- | ------------------ | --------------- | ----------------------- |
| **Serviços AWS**  | 415                | 415             | N/A (Business Entities) |
| **Arquivos/Docs** | 21,744 JSON        | 21,744 JSON     | Grafo Dinâmico (Mongo)  |
| **Propósito**     | A Verdade (Schema) | A Sombra (Mock) | **O Valor (Contexto)**  |
| **Cobertura**     | 100% botocore      | 100% espelho    | Apps & Receita          |

---

## 🏛️ Estrutura Hierárquica

```text
                    🌳 AWS_RESOURCES (Raiz)
                            │
         ┌──────────────────┼──────────────────┐
         │                  │                  │
    📦 COMPUTE         🗄️ DATABASE        🔐 SECURITY
    (85 serviços)      (45 serviços)      (60 serviços)
         │                  │                  │
    ├── ec2/           ├── rds/           ├── iam/
    ├── lambda/        ├── dynamodb/      ├── kms/
    ├── ecs/           ├── aurora/        ├── guardduty/
    ├── eks/           ├── elasticache/   ├── securityhub/
    └── ...            └── ...            └── ...
```

---

## � Categorias de Serviços

| Categoria      | Serviços | Exemplos                                    |
| -------------- | -------- | ------------------------------------------- |
| **Compute**    | 85+      | ec2, lambda, ecs, eks, fargate, batch       |
| **Storage**    | 40+      | s3, ebs, efs, fsx, glacier, backup          |
| **Database**   | 45+      | rds, dynamodb, aurora, neptune, documentdb  |
| **Security**   | 60+      | iam, kms, guardduty, securityhub, waf       |
| **Network**    | 50+      | vpc, route53, cloudfront, elb, apigateway   |
| **AI/ML**      | 35+      | bedrock, sagemaker, comprehend, rekognition |
| **Developer**  | 40+      | codebuild, codepipeline, codecommit         |
| **Management** | 60+      | cloudwatch, cloudtrail, config, ssm         |

---

## 🔄 Fluxo de Dados

```mermaid
flowchart LR
    subgraph SOURCE["� Fonte"]
        BC[botocore<br>AWS SDK]
    end

    subgraph HORUS["📜 Horus Protocol"]
        HP[12_Schema_Horus_Protocol/]
        HP -->|service/| S1[ec2/]
        HP -->|service/| S2[s3/]
        HP -->|service/| S3[iam/]
    end

    subgraph ISIS["🌙 ISIS Mirror"]
        IM[16_Mockups_ISIS/]
        IM -->|service/| M1[ec2/]
        IM -->|service/| M2[s3/]
        IM -->|service/| M3[iam/]
    end

    subgraph USAGE["⚡ Uso"]
        CLI[Guardian CLI]
        SCAN[Scanner Engine]
        MOCK[MockSandbox]
    end

    BC -->|Extract| HP
    HP -->|Generate| IM
    HP -->|Schema Validation| SCAN
    IM -->|Demo Mode| MOCK
    CLI -->|--demo| MOCK
    CLI -->|--real| SCAN
```

---

## � Estrutura de Diretórios

### 12_Schema_Horus_Protocol (A Verdade)

```text
12_Schema_Horus_Protocol/
├── accessanalyzer/
│   ├── client/
│   │   ├── ListAnalyzers.json
│   │   ├── GetAnalyzer.json
│   │   └── ...
│   └── INDEX.md
├── ec2/
│   ├── client/
│   │   ├── DescribeInstances.json
│   │   ├── DescribeSecurityGroups.json
│   │   └── ...
│   └── INDEX.md
├── iam/
│   ├── client/
│   │   ├── ListUsers.json
│   │   ├── ListRoles.json
│   │   └── ...
│   └── INDEX.md
└── ... (415 serviços)
```

### 16_Mockups_ISIS (A Sombra)

```text
16_Mockups_ISIS/
├── accessanalyzer/
│   ├── client/
│   │   └── [mock responses]
│   └── INDEX.md
├── ec2/
│   ├── client/
│   │   └── [mock instances, vpcs, etc.]
│   └── INDEX.md
└── ... (415 serviços, espelho do Horus)
```

---

## 🎯 Uso no Código

### Scanner (Modo Real - Horus)

```python
# O scanner usa boto3 real, validado contra schemas Horus
from guardian_agent.scanner.compute.ec2.main import EC2Scanner

scanner = EC2Scanner(session)
result = scanner.scan(regions=["us-east-1"])
# Resposta validada contra 12_Schema_Horus_Protocol/ec2/
```

### MockSandbox (Modo Demo - ISIS)

```go
// O CLI em modo demo usa dados do ISIS
provider := sandbox.NewIsisProvider("16_Mockups_ISIS")
instances := provider.GetEC2Instances()
// Retorna dados realísticos do ISIS Mirror
```

---

## ✅ Status de Cobertura

| Antes (Dec 2025)          | Depois (Jan 2026)           |
| ------------------------- | --------------------------- |
| 17 schemas manuais        | 21,744 schemas auto-gerados |
| 3 serviços (EC2, IAM, S3) | 415 serviços AWS            |
| 74 gaps identificados     | **0 gaps**                  |
| Estrutura proposta        | **100% implementado**       |

---

## 🔗 Referências

| Documento                  | Propósito                           |
| -------------------------- | ----------------------------------- |
| `TRUTH_DIRECTIVE.md`       | Lei de sincronização Horus/ISIS     |
| `GLOSSARY.md`              | Definições de Horus Protocol e ISIS |
| `ISIS-Mirror-World (Wiki)` | Documentação detalhada do ISIS      |

---

## 📚 Documentos Relacionados (Sprint 47)

> **Sprint 47 - Data Management Implementation** adicionou documentação completa da camada de dados.

| Documento | Propósito |
|-----------|-----------|
| [29_GAP_ANALYSIS_DATA_MANAGEMENT.md](./29_GAP_ANALYSIS_DATA_MANAGEMENT.md) | Gap Analysis Apps↔Dados |
| [30_MONGODB_SCHEMA.md](./30_MONGODB_SCHEMA.md) | Collections, índices, Repository Pattern |
| [31_REDIS_ARCHITECTURE.md](./31_REDIS_ARCHITECTURE.md) | Streams, keys, TTL, Pub/Sub |
| [32_DATA_FLOW_ARCHITECTURE.md](./32_DATA_FLOW_ARCHITECTURE.md) | Fluxo de dados E2E |

### Arquitetura de Dados

```text
┌──────────────────────────────────────────────────────────────┐
│                 DATA MANAGEMENT LAYER                         │
├──────────────────────────────────────────────────────────────┤
│                                                               │
│  ┌─────────────┐   ┌─────────────┐   ┌─────────────┐         │
│  │   MongoDB   │   │    Redis    │   │   Tracing   │         │
│  │   Schema    │   │   Streams   │   │   Context   │         │
│  └─────────────┘   └─────────────┘   └─────────────┘         │
│         │                 │                  │                │
│         ▼                 ▼                  ▼                │
│  ┌─────────────┐   ┌─────────────┐   ┌─────────────┐         │
│  │ Repository  │   │   Health    │   │   Trace     │         │
│  │   Pattern   │   │  Monitoring │   │   Logger    │         │
│  └─────────────┘   └─────────────┘   └─────────────┘         │
│                                                               │
└──────────────────────────────────────────────────────────────┘
```

---

_Atualizado em 2026-01-31 | Sprint 47 - Data Management Implementation_
_Cobertura: 100% dos serviços AWS via botocore extraction_
_Alinhamento Apps↔Dados: 100%_

---

## 📁 Source Truth References

- Core Engine: `src/guardian_agent/`
- Config: `src/guardian_agent/config/`
- Codex: `The_Sovereign_Codex/`

_Updated: 2026-02-04 | Sprint 52 - Data Management v6.0_
