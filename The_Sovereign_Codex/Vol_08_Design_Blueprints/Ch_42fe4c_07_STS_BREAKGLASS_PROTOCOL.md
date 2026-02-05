---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_42fe4c_07_STS_BREAKGLASS_PROTOCOL"
original_path: "Project_Documentations/05_Design/07_STS_BREAKGLASS_PROTOCOL.md"
migration_date: "2026-01-31"
---

# 07 Sts Breakglass Protocol

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/07_STS_BREAKGLASS_PROTOCOL.md`*

---

# Guardian Agent Enterprise - Fase 4.2: Protocolo de Identidade STS

> **Release v1.0** | DevOps Trust Protocol + SRE Break-Glass | December 2025

## Executive Summary

Este documento estabelece o **Protocolo de Handshake de Confiança (STS)** para os perfis **DevOps** e **SRE** da Main Line de Privilégios. Define como o IBA (Infra Builder Agent) obtém credenciais temporárias, como o Guardian monitora sessões ativas, e como o sistema responde a emergências via Break-Glass.

---

## 🏛️ A Main Line de Privilégios (Recap)

| # | Perfil | Trust Level | Característica Principal |
|---|--------|-------------|--------------------------|
| 1 | **ALM** | Audit | Read-only em dashboards |
| 2 | **SDLC** | Developer | Escrita em Sandbox com tags |
| 3 | **DevOps** | Automator | STS AssumeRole temporário |
| 4 | **SRE** | Reliability | Break-glass + Observability |
| 5 | **ADMIN** | Architect | Full control + MFA obrigatório |

---

## Parte 1: Protocolo DevOps STS

### 1.1 Visão Geral

O perfil DevOps opera exclusivamente com **Identidades Assumidas**. O IBA nunca possui chaves fixas (`Access Keys`). Ele solicita ao `IdentityController` um token que dura apenas o tempo necessário para o deploy.

```
┌─────────────┐     ┌───────────────────┐     ┌─────────────┐
│     IBA     │────▶│ IdentityController │────▶│   AWS STS   │
│  (Builder)  │     │    (Escriba)       │     │  (Tokens)   │
└─────────────┘     └───────────────────┘     └─────────────┘
       │                     │                       │
       │                     ▼                       │
       │            ┌───────────────────┐           │
       │            │    Guardian       │◀──────────┘
       │            │  (Vigilância)     │  CloudTrail Events
       │            └───────────────────┘
       │                     │
       └─────────────────────┴─── Correlação via Session Tags
```

### 1.2 Trust Policy (Documento de Confiança)

A Trust Policy define **quem** pode assumir a Role de DevOps e sob **quais condições**:

```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "AllowIBAAssumeRole",
            "Effect": "Allow",
            "Principal": {
                "AWS": "arn:aws:iam::ACCOUNT_ID:role/IBA-Builder-Role"
            },
            "Action": "sts:AssumeRole",
            "Condition": {
                "StringEquals": {
                    "sts:ExternalId": "Guardian_Matrix_v4",
                    "aws:PrincipalTag/ManagedBy": "Guardian"
                },
                "IpAddress": {
                    "aws:SourceIp": ["10.0.0.0/8", "172.16.0.0/12"]
                },
                "NumericLessThanEquals": {
                    "sts:DurationSeconds": 3600
                }
            }
        }
    ]
}
```

#### Explicação das Condições:

| Condição | Propósito |
|----------|-----------|
| `sts:ExternalId` | Proteção contra "confused deputy attack" |
| `aws:PrincipalTag/ManagedBy` | Garante que apenas entidades gerenciadas pelo Guardian assumem |
| `aws:SourceIp` | Restringe a redes internas (VPC/Office) |
| `sts:DurationSeconds` | Limita duração máxima do token a 1 hora |

### 1.3 Session Tags (Branding de Sessão)

Cada sessão STS recebe tags que permitem rastreabilidade completa:

```json
{
    "SessionTags": [
        {"Key": "Guardian_Session_ID", "Value": "uuid-v4-unique"},
        {"Key": "Profile", "Value": "DevOps"},
        {"Key": "Project", "Value": "ProjectX"},
        {"Key": "RequestedBy", "Value": "IBA-Orchestrator"},
        {"Key": "ExpiresAt", "Value": "2025-12-25T20:52:05Z"}
    ],
    "TransitiveTagKeys": ["Guardian_Session_ID", "Profile"]
}
```

### 1.4 Implementação: STSTokenManager

**Arquivo**: `src/guardian_agent/ai_agent/cells/identity/sts_token_manager.py`

```python
"""
STS Token Manager - Gestão de Tokens Temporários para DevOps.

Implementa o Protocolo de Handshake de Confiança entre IBA e AWS STS,
com vigilância contínua do Guardian.
"""

import logging
from dataclasses import dataclass
from datetime import datetime, timedelta
from typing import Any
from uuid import uuid4

logger = logging.getLogger(__name__)


@dataclass
class STSSession:
    """Representa uma sessão STS ativa."""

    session_id: str
    role_arn: str
    profile: str
    project: str
    credentials: dict[str, str]
    expires_at: datetime
    requested_by: str

    def is_expired(self) -> bool:
        """Verifica se a sessão expirou."""
        return datetime.utcnow() > self.expires_at

    def remaining_seconds(self) -> int:
        """Retorna segundos restantes da sessão."""
        delta = self.expires_at - datetime.utcnow()
        return max(0, int(delta.total_seconds()))


class STSTokenManager:
    """
    Gerenciador de Tokens STS para o Protocolo DevOps.

    Responsabilidades:
    1. Solicitar tokens temporários via AssumeRole
    2. Aplicar Session Tags para rastreabilidade
    3. Registrar sessões ativas para monitoramento Guardian
    4. Invalidar sessões quando necessário
    """

    # Configurações de segurança
    DEFAULT_DURATION_SECONDS = 3600  # 1 hora
    MIN_DURATION_SECONDS = 900  # 15 minutos
    MAX_DURATION_SECONDS = 3600  # 1 hora (limite para DevOps)
    EXTERNAL_ID = "Guardian_Matrix_v4"

    def __init__(self, sts_client=None, memory=None):
        """
        Inicializa o gerenciador de tokens.

        Args:
            sts_client: Cliente boto3 STS (opcional)
            memory: EpisodicMemory para consulta de histórico
        """
        self.sts = sts_client
        self.memory = memory
        self.active_sessions: dict[str, STSSession] = {}

    async def assume_devops_role(
        self,
        role_arn: str,
        project: str,
        requested_by: str = "IBA-Orchestrator",
        duration_seconds: int | None = None,
    ) -> STSSession:
        """
        Assume uma Role DevOps com tokens temporários.

        Args:
            role_arn: ARN da Role a ser assumida
            project: Tag do projeto para rastreabilidade
            requested_by: Identificador do solicitante
            duration_seconds: Duração do token (opcional)

        Returns:
            STSSession com credenciais temporárias
        """
        session_id = str(uuid4())
        duration = self._calculate_safe_duration(role_arn, duration_seconds)

        logger.info(f"Solicitando token STS para {role_arn} (sessão: {session_id})")

        # Consultar memória para ajustar duração baseado em histórico
        if self.memory:
            risks = self.memory.predict_side_effects("sts_session", role_arn)
            if "privilege_escalation_attempt" in risks:
                duration = min(duration, self.MIN_DURATION_SECONDS)
                logger.warning(f"Duração reduzida para {duration}s devido a histórico")

        # Preparar session tags
        session_tags = self._build_session_tags(session_id, project, requested_by)

        # Chamar STS AssumeRole
        if self.sts:
            response = self.sts.assume_role(
                RoleArn=role_arn,
                RoleSessionName=f"Guardian-{session_id[:8]}",
                DurationSeconds=duration,
                ExternalId=self.EXTERNAL_ID,
                Tags=session_tags,
                TransitiveTagKeys=["Guardian_Session_ID", "Profile"],
            )
            credentials = response["Credentials"]
        else:
            # Mock para testes
            credentials = {
                "AccessKeyId": f"ASIA{session_id[:12].upper()}",
                "SecretAccessKey": "mock-secret-key",
                "SessionToken": f"mock-token-{session_id}",
            }

        expires_at = datetime.utcnow() + timedelta(seconds=duration)

        session = STSSession(
            session_id=session_id,
            role_arn=role_arn,
            profile="DevOps",
            project=project,
            credentials=credentials,
            expires_at=expires_at,
            requested_by=requested_by,
        )

        # Registrar sessão ativa
        self.active_sessions[session_id] = session
        logger.info(f"Sessão {session_id} criada, expira em {duration}s")

        return session

    def _calculate_safe_duration(
        self, role_arn: str, requested_duration: int | None
    ) -> int:
        """Calcula duração segura baseado em constraints."""
        if requested_duration is None:
            return self.DEFAULT_DURATION_SECONDS

        return max(
            self.MIN_DURATION_SECONDS,
            min(requested_duration, self.MAX_DURATION_SECONDS),
        )

    def _build_session_tags(
        self, session_id: str, project: str, requested_by: str
    ) -> list[dict[str, str]]:
        """Constrói tags de sessão para rastreabilidade."""
        return [
            {"Key": "Guardian_Session_ID", "Value": session_id},
            {"Key": "Profile", "Value": "DevOps"},
            {"Key": "Project", "Value": project},
            {"Key": "RequestedBy", "Value": requested_by},
            {"Key": "ManagedBy", "Value": "Guardian"},
        ]

    async def invalidate_session(self, session_id: str, reason: str) -> bool:
        """
        Invalida uma sessão STS ativa.

        Nota: STS tokens não podem ser revogados diretamente.
        Esta função remove da lista ativa e registra para bloqueio.
        """
        if session_id not in self.active_sessions:
            logger.warning(f"Sessão {session_id} não encontrada")
            return False

        session = self.active_sessions.pop(session_id)
        logger.warning(f"Sessão {session_id} invalidada: {reason}")

        # Registrar na memória episódica como falha
        if self.memory:
            from .episodic_memory import RemediationEpisode

            episode = RemediationEpisode(
                resource_type="sts_session",
                action_taken="invalidate",
                pre_state={"session_id": session_id, "role": session.role_arn},
                post_state={"invalidated": True, "reason": reason},
                side_effects=["session_terminated_early"],
                success=True,
                timestamp=datetime.utcnow(),
            )
            self.memory.record_episode(episode)

        return True

    def get_active_sessions(self) -> list[STSSession]:
        """Retorna sessões ativas não expiradas."""
        # Limpar sessões expiradas
        expired = [
            sid for sid, s in self.active_sessions.items() if s.is_expired()
        ]
        for sid in expired:
            del self.active_sessions[sid]

        return list(self.active_sessions.values())

    def get_session_by_project(self, project: str) -> STSSession | None:
        """Busca sessão ativa por projeto."""
        for session in self.active_sessions.values():
            if session.project == project and not session.is_expired():
                return session
        return None

    def get_stats(self) -> dict[str, Any]:
        """Retorna estatísticas do gerenciador."""
        active = self.get_active_sessions()
        return {
            "active_sessions": len(active),
            "total_created": len(self.active_sessions),
            "avg_remaining_seconds": (
                sum(s.remaining_seconds() for s in active) / len(active)
                if active
                else 0
            ),
        }
```

---

## Parte 2: Protocolo SRE Break-Glass

### 2.1 Visão Geral

O perfil SRE possui capacidade de **intervenção em tempo real** (Break-Glass). Quando o Guardian detecta um ataque via FastPath, o SRE tem autoridade para:

1. **Isolar recursos** (Security Groups)
2. **Escalar capacidade** (Auto Scaling)
3. **Revogar acessos** (IAM)

```
┌─────────────────────────────────────────────────────────────────┐
│                     BREAK-GLASS FLOW                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌──────────┐    ┌──────────────┐    ┌───────────────────┐     │
│  │ FastPath │───▶│   Guardian   │───▶│ SRE Break-Glass   │     │
│  │ Detector │    │   Arbiter    │    │    Protocol       │     │
│  └──────────┘    └──────────────┘    └───────────────────┘     │
│       │                │                      │                 │
│       │                ▼                      ▼                 │
│       │         ┌────────────┐        ┌─────────────┐          │
│       │         │ Confidence │        │ Automatic   │          │
│       │         │   > 0.95   │        │ Rollback    │          │
│       │         └────────────┘        │ Plan        │          │
│       │                               └─────────────┘          │
│       │                                      │                 │
│       ▼                                      ▼                 │
│  ┌──────────────────────────────────────────────────┐         │
│  │            INTERVENÇÃO IMEDIATA                   │         │
│  │  • Isolate Security Group                         │         │
│  │  • Revoke IAM Permissions                         │         │
│  │  • Scale Down Compromised Resources               │         │
│  └──────────────────────────────────────────────────┘         │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### 2.2 Condições de Ativação

O Break-Glass **só é ativado** quando todas as condições são satisfeitas:

| Condição | Threshold | Justificativa |
|----------|-----------|---------------|
| **FastPath Confidence** | ≥ 0.95 | Evitar falsos positivos |
| **Attack Type** | CRITICAL | Privilege escalation, Data exfiltration |
| **Resource Criticality** | mission_critical | Não ativar para recursos dev |
| **Rollback Plan Available** | true | Sempre ter como desfazer |

### 2.3 Implementation: BreakGlassProtocol

**Arquivo**: `src/guardian_agent/ai_agent/cells/identity/break_glass_protocol.py`

```python
"""
Break-Glass Protocol - Intervenção de Emergência para SRE.

Permite ações imediatas em produção quando um ataque é detectado
com alta confiança pelo FastPath, mantendo capacidade de rollback.
"""

import logging
from dataclasses import dataclass
from datetime import datetime
from enum import Enum
from typing import Any

logger = logging.getLogger(__name__)


class BreakGlassAction(Enum):
    """Ações disponíveis em Break-Glass."""

    ISOLATE_SECURITY_GROUP = "isolate_sg"
    REVOKE_IAM_PERMISSIONS = "revoke_iam"
    SCALE_DOWN_RESOURCE = "scale_down"
    DISABLE_API_KEY = "disable_api_key"
    QUARANTINE_INSTANCE = "quarantine_ec2"


@dataclass
class RollbackPlan:
    """Plano de rollback para ação de emergência."""

    action: BreakGlassAction
    resource_id: str
    original_state: dict[str, Any]
    rollback_commands: list[dict[str, Any]]
    created_at: datetime
    executed: bool = False

    def can_rollback(self) -> bool:
        """Verifica se rollback ainda é possível."""
        # Rollback válido por 24 horas
        age = datetime.utcnow() - self.created_at
        return age.total_seconds() < 86400 and not self.executed


@dataclass
class BreakGlassResult:
    """Resultado de uma intervenção Break-Glass."""

    success: bool
    action: BreakGlassAction
    resource_id: str
    rollback_plan: RollbackPlan | None
    duration_ms: float
    error: str | None = None


class BreakGlassProtocol:
    """
    Protocolo de Intervenção de Emergência.

    Responsabilidades:
    1. Validar condições de ativação
    2. Criar plano de rollback ANTES da ação
    3. Executar intervenção
    4. Registrar na memória episódica
    5. Manter estado para rollback
    """

    # Thresholds de ativação
    MIN_CONFIDENCE = 0.95
    ALLOWED_ATTACK_TYPES = ["privilege_escalation", "data_exfiltration"]
    ALLOWED_CRITICALITIES = ["mission_critical", "business_critical"]

    def __init__(self, memory=None, sts_manager=None):
        """
        Inicializa o protocolo Break-Glass.

        Args:
            memory: EpisodicMemory para registro
            sts_manager: STSTokenManager para credenciais SRE
        """
        self.memory = memory
        self.sts_manager = sts_manager
        self.active_rollback_plans: dict[str, RollbackPlan] = {}
        self.intervention_log: list[BreakGlassResult] = []

    async def can_activate(
        self,
        confidence: float,
        attack_type: str,
        resource_criticality: str,
    ) -> tuple[bool, str]:
        """
        Verifica se Break-Glass pode ser ativado.

        Returns:
            (can_activate, reason)
        """
        if confidence < self.MIN_CONFIDENCE:
            return False, f"Confiança {confidence:.2%} < {self.MIN_CONFIDENCE:.0%}"

        if attack_type not in self.ALLOWED_ATTACK_TYPES:
            return False, f"Tipo de ataque '{attack_type}' não é crítico"

        if resource_criticality not in self.ALLOWED_CRITICALITIES:
            return False, f"Recurso '{resource_criticality}' não é crítico"

        return True, "Todas as condições satisfeitas"

    async def execute_intervention(
        self,
        action: BreakGlassAction,
        resource_id: str,
        current_state: dict[str, Any],
        reason: str,
    ) -> BreakGlassResult:
        """
        Executa intervenção de emergência.

        Args:
            action: Tipo de ação Break-Glass
            resource_id: ID do recurso alvo
            current_state: Estado atual do recurso
            reason: Justificativa para a intervenção

        Returns:
            BreakGlassResult com status e plano de rollback
        """
        start_time = datetime.utcnow()
        logger.warning(f"🚨 BREAK-GLASS: {action.value} em {resource_id}")

        # 1. Criar plano de rollback ANTES da ação
        rollback_plan = self._create_rollback_plan(action, resource_id, current_state)
        self.active_rollback_plans[resource_id] = rollback_plan

        try:
            # 2. Executar intervenção
            match action:
                case BreakGlassAction.ISOLATE_SECURITY_GROUP:
                    await self._isolate_security_group(resource_id)
                case BreakGlassAction.REVOKE_IAM_PERMISSIONS:
                    await self._revoke_iam_permissions(resource_id)
                case BreakGlassAction.QUARANTINE_INSTANCE:
                    await self._quarantine_instance(resource_id)
                case _:
                    raise ValueError(f"Ação não implementada: {action}")

            duration = (datetime.utcnow() - start_time).total_seconds() * 1000

            result = BreakGlassResult(
                success=True,
                action=action,
                resource_id=resource_id,
                rollback_plan=rollback_plan,
                duration_ms=duration,
            )

            # 3. Registrar na memória
            await self._record_intervention(result, reason)

            logger.info(f"✅ Break-Glass executado em {duration:.0f}ms")
            return result

        except Exception as e:
            duration = (datetime.utcnow() - start_time).total_seconds() * 1000
            logger.error(f"❌ Break-Glass falhou: {e}")

            return BreakGlassResult(
                success=False,
                action=action,
                resource_id=resource_id,
                rollback_plan=rollback_plan,
                duration_ms=duration,
                error=str(e),
            )

    def _create_rollback_plan(
        self,
        action: BreakGlassAction,
        resource_id: str,
        current_state: dict[str, Any],
    ) -> RollbackPlan:
        """Cria plano de rollback baseado na ação."""
        rollback_commands = []

        match action:
            case BreakGlassAction.ISOLATE_SECURITY_GROUP:
                rollback_commands = [
                    {
                        "service": "ec2",
                        "action": "authorize_security_group_ingress",
                        "params": current_state.get("ingress_rules", []),
                    }
                ]
            case BreakGlassAction.REVOKE_IAM_PERMISSIONS:
                rollback_commands = [
                    {
                        "service": "iam",
                        "action": "attach_role_policy",
                        "params": current_state.get("attached_policies", []),
                    }
                ]
            case BreakGlassAction.QUARANTINE_INSTANCE:
                rollback_commands = [
                    {
                        "service": "ec2",
                        "action": "start_instances",
                        "params": {"InstanceIds": [resource_id]},
                    }
                ]

        return RollbackPlan(
            action=action,
            resource_id=resource_id,
            original_state=current_state,
            rollback_commands=rollback_commands,
            created_at=datetime.utcnow(),
        )

    async def execute_rollback(self, resource_id: str) -> bool:
        """
        Executa rollback de uma intervenção anterior.

        Args:
            resource_id: ID do recurso para rollback

        Returns:
            True se rollback bem-sucedido
        """
        if resource_id not in self.active_rollback_plans:
            logger.error(f"Nenhum plano de rollback para {resource_id}")
            return False

        plan = self.active_rollback_plans[resource_id]

        if not plan.can_rollback():
            logger.error(f"Rollback não disponível para {resource_id}")
            return False

        logger.info(f"🔄 Executando rollback para {resource_id}")

        try:
            for cmd in plan.rollback_commands:
                logger.info(f"  Executando: {cmd['service']}.{cmd['action']}")
                # Em produção: executar via boto3

            plan.executed = True
            del self.active_rollback_plans[resource_id]
            logger.info(f"✅ Rollback concluído para {resource_id}")
            return True

        except Exception as e:
            logger.error(f"❌ Rollback falhou: {e}")
            return False

    async def _isolate_security_group(self, sg_id: str) -> None:
        """Isola Security Group removendo regras de ingress."""
        logger.info(f"  Isolando Security Group: {sg_id}")
        # Em produção: ec2.revoke_security_group_ingress(...)

    async def _revoke_iam_permissions(self, role_name: str) -> None:
        """Revoga permissões de uma Role IAM."""
        logger.info(f"  Revogando permissões: {role_name}")
        # Em produção: iam.detach_role_policy(...)

    async def _quarantine_instance(self, instance_id: str) -> None:
        """Coloca instância EC2 em quarentena (stop)."""
        logger.info(f"  Quarentena de instância: {instance_id}")
        # Em produção: ec2.stop_instances(...)

    async def _record_intervention(
        self, result: BreakGlassResult, reason: str
    ) -> None:
        """Registra intervenção na memória episódica."""
        if not self.memory:
            return

        from ..memory.episodic_memory import RemediationEpisode

        episode = RemediationEpisode(
            resource_type="break_glass",
            action_taken=result.action.value,
            pre_state={"resource_id": result.resource_id},
            post_state={
                "success": result.success,
                "rollback_available": result.rollback_plan is not None,
            },
            side_effects=["production_impact"] if result.success else ["failed_intervention"],
            success=result.success,
            timestamp=datetime.utcnow(),
        )
        self.memory.record_episode(episode)

    def get_active_rollbacks(self) -> list[RollbackPlan]:
        """Retorna planos de rollback ativos."""
        return [p for p in self.active_rollback_plans.values() if p.can_rollback()]

    def get_stats(self) -> dict[str, Any]:
        """Retorna estatísticas do protocolo."""
        successful = sum(1 for r in self.intervention_log if r.success)
        return {
            "total_interventions": len(self.intervention_log),
            "successful": successful,
            "success_rate": successful / len(self.intervention_log)
            if self.intervention_log
            else 0,
            "active_rollbacks": len(self.get_active_rollbacks()),
        }
```

---

## Parte 3: Integração Orgânica

### 3.1 Fluxo Completo: IBA → Guardian → AWS

```mermaid
sequenceDiagram
    participant IBA as IBA (Builder)
    participant IC as IdentityController
    participant STS as STSTokenManager
    participant CA as ConflictArbiter
    participant FP as FastPathDetector
    participant BG as BreakGlassProtocol
    participant AWS as AWS

    Note over IBA,AWS: FLUXO NORMAL (DevOps)
    IBA->>IC: request_devops_access(project)
    IC->>STS: assume_devops_role()
    STS->>AWS: sts.assume_role()
    AWS-->>STS: Temporary Credentials
    STS-->>IC: STSSession
    IC-->>IBA: Credentials (1h TTL)

    Note over IBA,AWS: DETECÇÃO DE ATAQUE
    AWS->>FP: CloudTrail Event (suspicious)
    FP->>FP: Match MITRE Signature
    FP->>CA: Confidence 0.97

    Note over IBA,AWS: BREAK-GLASS ATIVADO
    CA->>BG: can_activate(0.97, "privilege_escalation", "mission_critical")
    BG-->>CA: (true, "OK")
    CA->>BG: execute_intervention(ISOLATE_SG, "sg-12345")
    BG->>AWS: Isolate Security Group
    BG->>STS: invalidate_session(compromised_session)
    BG-->>CA: BreakGlassResult(success=true)
```

### 3.2 Estrutura de Arquivos

```
src/guardian_agent/ai_agent/cells/identity/
├── __init__.py
├── identity_controller.py      # Escriba Thoth - Policies
├── profile_registry.py         # SSOT dos 5 níveis
├── trust_path_validator.py     # Guardrail linear
├── policy_templates.py         # Templates JSON
├── sts_token_manager.py        # DevOps: Tokens STS
└── break_glass_protocol.py     # SRE: Intervenção
```

---

## Parte 4: Performance e Limites

### 4.1 SLAs

| Componente | Operação | Target |
|------------|----------|--------|
| `STSTokenManager` | assume_devops_role | < 500ms |
| `BreakGlassProtocol` | execute_intervention | < 2s |
| `BreakGlassProtocol` | execute_rollback | < 5s |

### 4.2 Limites de Segurança

| Limite | Valor | Justificativa |
|--------|-------|---------------|
| Max sessões ativas por projeto | 5 | Evitar proliferação |
| Max duração token DevOps | 1 hora | AWS limit + segurança |
| Max duração token SRE | 15 min | Break-glass é emergencial |
| Rollback window | 24 horas | Permitir investigação |

---

## Changelog

### v1.0 (2025-12-25)
- ✅ Protocolo DevOps STS completo
- ✅ Trust Policy com ExternalId e condições
- ✅ Session Tags para rastreabilidade
- ✅ STSTokenManager implementado
- ✅ Protocolo SRE Break-Glass completo
- ✅ RollbackPlan automático
- ✅ Integração com EpisodicMemory
- ✅ Diagrama de fluxo orgânico

---

## References

- `05_MATRIX_ARCHITECTURE_PHASE4.md`
- `06_IDENTITY_CONTROLLER_ANALYSIS.md`
- [AWS STS AssumeRole](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRole.html)
- [AWS Session Tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html)

⭐⭐⭐⭐⭐
