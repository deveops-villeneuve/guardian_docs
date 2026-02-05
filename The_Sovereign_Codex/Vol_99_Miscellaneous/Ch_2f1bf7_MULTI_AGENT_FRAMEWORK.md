---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_2f1bf7_MULTI_AGENT_FRAMEWORK"
original_path: "docs/MULTI_AGENT_FRAMEWORK.md"
migration_date: "2026-01-31"
---

# Multi Agent Framework

> *From 📁 Miscellaneous | Source: `docs/MULTI_AGENT_FRAMEWORK.md`*

---

# Multi-Agent Framework

> Guardian Agent Enterprise - Arquitetura Multi-Agente  
> **Versão**: 1.0.0 | **Data**: 2026-01-19

---

## Visão Geral

O sistema Multi-Agent do Guardian Agent fornece uma arquitetura de agentes especializados para operações coordenadas de segurança, compliance e remediação em ambientes AWS.

```mermaid
graph TB
    U[User Request] --> MA[MasterAgent]
    
    MA --> SA[SecurityAgent]
    MA --> CA[ComplianceAgent]
    MA --> RA[RemediationAgent]
    MA --> TA[ThreatIntelAgent]
    MA --> PA[PredictiveAgent]
    
    SA <--> MB[AgentMessageBus]
    CA <--> MB
    RA <--> MB
    TA <--> MB
    PA <--> MB
    
    MB <--> SM[SharedAgentMemory]
```

---

## Agentes

### MasterAgent (Orquestrador)

Coordena e delega tarefas para agentes especializados.

```python
from guardian_agent.ai_agent.agents import MasterAgent, SecurityAgent, ComplianceAgent

master = MasterAgent()
master.register_agent(SecurityAgent())
master.register_agent(ComplianceAgent())

result = await master.process_request("Check security and compliance")
```

### Agentes Especializados

| Agente | Responsabilidade | MCP Tools |
|--------|------------------|-----------|
| **SecurityAgent** | Scans e vulnerabilidades | scan_aws_resources, get_findings |
| **ComplianceAgent** | CIS, OWASP, frameworks | get_cis_controls, get_owasp_categories |
| **RemediationAgent** | Auto-fix, rollback | execute_remediation, approve_remediation |
| **ThreatIntelAgent** | CVE, KEV, ataques | get_cve_details, correlate_findings |
| **PredictiveAgent** | ML predictions | predict_compliance_risk, detect_anomalies |

---

## Infraestrutura

### AgentMessageBus

Sistema pub/sub para comunicação entre agentes.

```python
from guardian_agent.ai_agent.agents import AgentMessageBus, Topics

bus = AgentMessageBus()
bus.subscribe(Topics.SECURITY_FINDING_NEW, handler)
await bus.publish(Topics.SECURITY_FINDING_NEW, message)
```

**Topics disponíveis:**

- `security.*` - Scans, findings
- `compliance.*` - Scores, violations
- `threat.*` - CVE, KEV, ataques
- `remediation.*` - Actions, rollbacks
- `prediction.*` - Risk, anomalies

### SharedAgentMemory

Memória compartilhada entre agentes.

```python
from guardian_agent.ai_agent.agents import SharedAgentMemory

memory = SharedAgentMemory()
memory.remember("last_scan", results, "SecurityAgent")
memory.learn("attack_pattern", pattern, "ThreatIntelAgent")
context_id = memory.create_context("task-1", "MasterAgent")
```

**Tipos de memória:**

- **Short-term**: Contexto temporário (TTL)
- **Semantic**: Conceitos aprendidos
- **Episodic**: Histórico de tarefas
- **Contexts**: Coordenação multi-agente

---

## Ciclo de Vida

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> PLANNING: run(task)
    PLANNING --> EXECUTING: plan criado
    EXECUTING --> IDLE: completo
    EXECUTING --> ERROR: falha
    ERROR --> IDLE: reset
```

### Fases de Execução

1. **Planning**: Agente analisa task e cria plano de execução
2. **Executing**: Executa steps do plano usando MCP tools
3. **Reflecting**: Analisa resultado para aprendizado

---

## Estrutura de Arquivos

```
src/guardian_agent/ai_agent/agents/
├── __init__.py            # Exports
├── protocols.py           # Types (AgentTask, AgentPlan, etc.)
├── agent_config.py        # Configs predefinidas
├── base_agent.py          # BaseAgent, AgentMemory
├── master_agent.py        # Orquestrador
├── security_agent.py      # Scan, findings
├── compliance_agent.py    # CIS, OWASP
├── remediation_agent.py   # Auto-fix
├── threat_intel_agent.py  # CVE, KEV
├── predictive_agent.py    # ML predictions
├── message_bus.py         # Pub/sub
└── shared_memory.py       # Memória compartilhada
```

---

## Testes

```bash
# Executar testes de agentes
poetry run pytest tests/unit/src/guardian_agent/ai_agent/agents -v

# Total de testes
poetry run pytest tests/unit -v  # 2406 tests
```

| Suite de Testes | Testes |
|-----------------|--------|
| test_base_agent.py | 7 |
| test_specialist_agents.py | 13 |
| test_master_agent.py | 9 |
| test_message_bus.py | 6 |
| test_shared_memory.py | 12 |
| **Total** | **47** |

---

## Configurações

Agentes podem ser customizados via `AgentConfig`:

```python
from guardian_agent.ai_agent.agents import AgentConfig, BaseAgent

config = AgentConfig(
    name="CustomAgent",
    description="My custom agent",
    capabilities=["custom_action"],
    mcp_tools=["my_tool"],
    temperature=0.5,
    max_iterations=10,
)
```

**Configurações predefinidas:**

- `SECURITY_AGENT_CONFIG`
- `COMPLIANCE_AGENT_CONFIG`
- `REMEDIATION_AGENT_CONFIG`
- `THREAT_INTEL_AGENT_CONFIG`
- `PREDICTIVE_AGENT_CONFIG`
- `MASTER_AGENT_CONFIG`
