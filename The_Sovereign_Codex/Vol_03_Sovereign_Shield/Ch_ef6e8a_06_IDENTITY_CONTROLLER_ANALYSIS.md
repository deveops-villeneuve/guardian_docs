---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_ef6e8a_06_IDENTITY_CONTROLLER_ANALYSIS"
original_path: "Project_Documentations/05_Design/06_IDENTITY_CONTROLLER_ANALYSIS.md"
migration_date: "2026-01-31"
---

# 06 Identity Controller Analysis

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/05_Design/06_IDENTITY_CONTROLLER_ANALYSIS.md`*

---

# Análise de Convergência: IdentityController × Arquitetura Matrix

> Guardian Agent Enterprise - Fase 4.1: DNA de Identidade
> Análise Comparativa | December 2025

## 📊 Visão Geral: O Que Temos vs. O Que Propõe

### O Que Já Existe (Guardian Agent)

```
src/guardian_agent/
├── scanner/security_identity_compliance/
│   └── iam/                          # IAM SCANNER (Detecção)
│       ├── roles.py                  # Coleta roles existentes
│       ├── policies.py               # Coleta políticas existentes
│       ├── users.py                  # Coleta usuários
│       ├── groups.py                 # Coleta grupos
│       └── identity_providers.py     # Provedores externos
│
├── ai_agent/
│   ├── memory/                       # MEMÓRIA EPISÓDICA ✅
│   │   ├── episodic_memory.py       # Aprende de ações passadas
│   │   └── memory_consolidator.py   # Valida aprendizado
│   │
│   ├── cells/                        # CÉLULAS (Planejado)
│   │   └── iam_cell.py              # ← AQUI ENTRA IdentityController
│   │
│   └── arbitration/                  # ÁRBITRO (Planejado)
│       └── conflict_arbiter.py      # Decide entre AI e Compliance
│
└── analyzer/compliance/              # COMPLIANCE ENGINE
    └── [frameworks]                  # CIS, SOC2, PCI-DSS
```

### O Que Você Propõe (IdentityController)

```
┌─────────────────────────────────────────────────────────────────┐
│                    SSOT: Main Line of Trust                     │
├─────────────────────────────────────────────────────────────────┤
│  ALM → SDLC → DevOps → SRE → ADMIN                              │
│  │      │       │       │      │                                │
│  │      │       │       │      └─▶ Full Control + MFA           │
│  │      │       │       └────────▶ Observability + Break-glass  │
│  │      │       └────────────────▶ Pipelines + STS tokens       │
│  │      └────────────────────────▶ Sandbox + Tagged resources   │
│  └───────────────────────────────▶ Read-only dashboards         │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔗 Pontos de Convergência (Sinergia Perfeita)

| Sua Proposta | Componente Existente | Convergência |
|--------------|---------------------|--------------|
| **Main Line of Trust** | `ComplianceCalculator` | Regras determinísticas para cada perfil |
| **IBA Policy Generation** | `IdentityController` (novo) | Gera policies JSON por perfil |
| **Guardian Validation** | `ConflictArbiter` + `EpisodicMemory` | Valida ações contra histórico |
| **ABAC Tag Security** | `IAMRolesScanner.get_tags()` | Scanner já coleta tags para validação |
| **Células de Domínio** | `cells/iam_cell.py` | IdentityController VIVE aqui |
| **Memória Técnica** | `EpisodicMemory` | "SDLC roles nesta região costumam ter S3..." |

---

## 🎯 O Que Precisamos Construir

### Componente 1: IdentityController (Escriba Thoth)

**Localização**: `src/guardian_agent/ai_agent/cells/identity_controller.py`

Este componente é o **tradutor** entre a Main Line de Privilégios e políticas IAM reais:

```python
# Fluxo:
IBA Request → IdentityController.generate_policy(profile) → IAM Policy JSON
                    ↓
            ConflictArbiter.validate()
                    ↓
            EpisodicMemory.predict_side_effects()
                    ↓
            [APPLY ou BLOCK]
```

### Componente 2: ProfileRegistry (Tabela de Verdade)

**Localização**: `src/guardian_agent/ai_agent/cells/profile_registry.py`

Contém a definição SSOT dos 5 níveis de privilégio:

| Perfil | Trust Level | Allowed Actions | Denied Actions | Required Tags |
|--------|-------------|-----------------|----------------|---------------|
| ALM | 1 | `ce:Get*`, `cur:Get*` | `*:Write*`, `*:Delete*` | - |
| SDLC | 2 | `lambda:*`, `s3:*` | `iam:*`, `vpc:*` | `Environment: Sandbox` |
| DevOps | 3 | `sts:AssumeRole`, `codepipeline:*` | `iam:CreateUser` | `ManagedBy: IBA` |
| SRE | 4 | `autoscaling:*`, `cloudwatch:*` | `organizations:*` | `ForceSessionLog: true` |
| ADMIN | 5 | `*:*` | - | `MFAPresent: true` |

### Componente 3: TrustPathValidator (Guardrail)

**Localização**: `src/guardian_agent/ai_agent/cells/trust_path_validator.py`

Valida se uma ação solicitada está dentro do "Caminho de Confiança" do perfil:

```python
# Exemplo:
validator.is_allowed(
    profile="SDLC",
    action="iam:CreateRole",  # ← FORA do caminho!
    resource="*"
)
# Returns: False, "SDLC cannot perform IAM actions"
```

---

## 📐 Integração Proposta: O Fluxo Orgânico

```mermaid
sequenceDiagram
    participant IBA as IBA (Builder)
    participant IC as IdentityController
    participant PR as ProfileRegistry
    participant CA as ConflictArbiter
    participant EM as EpisodicMemory
    participant AWS as AWS IAM

    IBA->>IC: create_role(profile="SDLC", project="ProjectX")
    IC->>PR: get_profile_constraints("SDLC")
    PR-->>IC: {allowed: [...], denied: [...], tags: [...]}

    IC->>IC: generate_policy_json()
    IC->>CA: validate(policy, resource_type="iam_role")

    CA->>EM: predict_side_effects("iam_role", "create")
    EM-->>CA: ["lambda_dependency_risk"] (0.15 probability)

    alt Confidence > 0.9 && No High-Risk Side Effects
        CA-->>IC: APPROVED
        IC->>AWS: iam.create_role(policy)
        AWS-->>IC: RoleARN
        IC->>EM: record_episode(success=True)
    else Confidence < 0.9 || Side Effects Detected
        CA-->>IC: REQUIRES_HUMAN_REVIEW
        IC->>IBA: Escalate to Architect
    end
```

---

## 🏗️ Estrutura de Arquivos Proposta

```
src/guardian_agent/ai_agent/cells/
├── __init__.py
├── base_cell.py                    # ABC para todas as células
├── cell_controller.py              # Orquestrador de células
│
├── identity/                       # 🆕 MÓDULO DE IDENTIDADE
│   ├── __init__.py
│   ├── identity_controller.py      # Escriba Thoth - Gera policies
│   ├── profile_registry.py         # SSOT dos 5 níveis
│   ├── trust_path_validator.py     # Guardrail linear
│   ├── policy_templates.py         # Templates JSON por perfil
│   └── sts_token_manager.py        # DevOps: Tokens temporários
│
├── network_cell.py                 # Célula de rede
├── storage_cell.py                 # Célula de storage
└── compute_cell.py                 # Célula de compute
```

---

## ⚖️ O Que Muda na Arquitetura Matrix v2.1

### Antes (v2.1)
```
ConflictArbiter ← só valida AI vs Compliance genérico
```

### Depois (v2.2 com IdentityController)
```
ConflictArbiter
      ↓
IdentityController ← novo membro do ecossistema
      ↓
ProfileRegistry ← SSOT dos 5 níveis
      ↓
TrustPathValidator ← guardrail específico para IAM
```

---

## 📋 Plano de Implementação

### Fase 4.1a: DNA de Identidade (3-4 dias)

| Dia | Componente | Linhas Est. | Descrição |
|-----|-----------|-------------|-----------|
| 1 | `profile_registry.py` | ~120 | Definição dos 5 perfis com constraints |
| 1 | `policy_templates.py` | ~150 | Templates JSON para cada perfil |
| 2 | `identity_controller.py` | ~200 | Gerador de policies (core) |
| 2 | `trust_path_validator.py` | ~100 | Validador de caminho linear |
| 3 | `sts_token_manager.py` | ~80 | Gestão de tokens para DevOps |
| 3 | Integração com `ConflictArbiter` | ~50 | Conexão com arbitragem |
| 4 | Testes + Documentação | - | ATDD + Docs |

### Fase 4.1b: Integração IBA (2 dias)

| Dia | Ação | Descrição |
|-----|------|-----------|
| 5 | API Contract | Definir interface IBA ↔ IdentityController |
| 6 | Webhook/Event | IdentityController responde a eventos IBA |

---

## 🔒 Verificação de Segurança: Os 3 Guardrails

### G1: Deny-By-Default (Compliance)
```json
{
    "Sid": "DenyCriticalInfrastructure",
    "Effect": "Deny",
    "Action": ["iam:*", "organizations:*"],
    "Resource": "*"
}
```

### G2: ABAC Tag Enforcement (Guardian)
```python
# Guardian verifica tags antes de permitir ação
if "Environment" not in resource_tags or resource_tags["Environment"] != "Sandbox":
    raise PermissionDenied("SDLC resources must have Environment:Sandbox tag")
```

### G3: Memory Validation (AI)
```python
# Consulta memória antes de criar role
side_effects = episodic_memory.predict_side_effects("iam_role", "create")
if "lambda_broke" in side_effects and probability > 0.3:
    arbiter.escalate_to_human("Historical risk of Lambda dependency issues")
```

---

## 🎓 Resposta à Sua Pergunta

**"Deseja que eu estabeleça agora o protocolo de 'Tokens Temporários e AssumeRole' para o perfil DevOps?"**

### Minha Ponderação:

**Sim, mas com uma ordem estratégica:**

1. **Primeiro**: Implementar `ProfileRegistry` + `IdentityController` base (SDLC)
   - Isso estabelece o padrão que todos os outros perfis seguirão

2. **Segundo**: SDLC completo com validação
   - Testar o fluxo IBA → Guardian → AWS

3. **Terceiro**: DevOps com STS
   - O `STSTokenManager` é uma especialização do fluxo SDLC

### Por quê?

O perfil **SDLC é o mais crítico** porque:
- É o mais usado (desenvolvedores são maioria)
- É o mais propenso a erros (tentativas de escalação)
- Servira como template para os outros 4 perfis

Uma vez que SDLC funcione, DevOps é apenas:
```python
class DevOpsProfile(SDLCProfile):
    """Herda de SDLC, adiciona STS."""

    ADDITIONAL_ALLOWED = ["sts:AssumeRole", "codepipeline:*"]
    REQUIRED_AUTH = "TemporaryCredentials"
```

---

## 📊 Comparação: Código Proposto vs. Minha Análise

### Seu Código (Excelente Base):
```python
async def generate_sdlc_policy(self, developer_id: str, project_tag: str) -> Dict[str, Any]:
    return {
        "Statement": [
            {"Sid": "AllowScopedDevResources", ...},
            {"Sid": "DenyCriticalInfrastructure", ...}
        ]
    }
```

### Minha Sugestão de Evolução:
```python
async def generate_sdlc_policy(self, developer_id: str, project_tag: str) -> Dict[str, Any]:
    # 1. Consultar memória para riscos conhecidos
    risks = await self.memory.predict_side_effects("iam_policy", "create")

    # 2. Buscar profile constraints
    constraints = self.profile_registry.get("SDLC")

    # 3. Gerar policy com guardrails dinâmicos
    policy = self._build_policy(constraints, project_tag)

    # 4. Adicionar denies baseados em riscos históricos
    if "s3_public_bucket" in risks:
        policy["Statement"].append(self._deny_public_s3())

    return policy
```

**A diferença**: Seu código é **estático** (ótimo para v1). O meu adiciona **aprendizado dinâmico** baseado na `EpisodicMemory` que já implementamos.

---

## 🚀 Próximo Passo Recomendado

Implementar na seguinte ordem:

1. **`profile_registry.py`** - SSOT dos 5 perfis (15 min)
2. **`identity_controller.py`** - Core com SDLC (30 min)
3. **Integração com `ConflictArbiter`** - Validação antes de apply (15 min)
4. **Testes ATDD** - Specs para SDLC (15 min)

**Total estimado**: 1h15min para ter SDLC funcional.

Deseja que eu comece pela implementação do `ProfileRegistry` e `IdentityController`?

---

## References

- `05_MATRIX_ARCHITECTURE_PHASE4.md`
- `episodic_memory.py`
- `roles.py`
- `policies.py`

⭐⭐⭐⭐⭐
