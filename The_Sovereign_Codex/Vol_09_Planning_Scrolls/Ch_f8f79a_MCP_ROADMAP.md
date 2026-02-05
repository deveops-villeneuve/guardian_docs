---
codex: Guardian Agent Enterprise
volume: "Vol_09_Planning_Scrolls"
volume_title: "Pergaminhos de Planejamento"
chapter_id: "Ch_f8f79a_MCP_ROADMAP"
original_path: "Project_Documentations/07_Components/MCP/MCP_ROADMAP.md"
migration_date: "2026-01-31"
---

# Mcp Roadmap

> *From 📜 Pergaminhos de Planejamento | Source: `Project_Documentations/07_Components/MCP/MCP_ROADMAP.md`*

---

# MCP Implementation Roadmap

> Roadmap para expansão do Guardian Agent MCP Server

## 📊 Status Atual

| Fase | Nome | Status | Tools |
|------|------|--------|-------|
| 1 | Core Tools | ✅ | scan, compliance, findings |
| 2 | Advanced Tools | ✅ | analyze, report, state |
| 3 | Optimizations | ✅ | context, batch, cache |
| 4 | Decree Intelligence | ✅ | search, get, stats, evaluate, apply |

---

## 🎯 Roadmap Fases 5-10

### Fase 5: ISIS Mirror World Integration

**Prioridade:** 🔴 Alta
**Estimativa:** 2-3 dias

| Tool | Descrição | Arquivo Base |
|------|-----------|--------------|
| `isis.scan` | Scan no ambiente demo | `isis_provider.py` |
| `isis.mock_resource` | Criar recurso mock | `seth_seeder.py` |
| `isis.reset_scenario` | Reset cenário demo | `seth_seeder.py` |
| `isis.compare_states` | Comparar antes/depois | Novo |

**Dependências:**

- `src/guardian_agent/isis/isis_provider.py`
- `src/guardian_agent/demo/seth_seeder.py`

---

### Fase 6: Threat Intelligence

**Prioridade:** 🔴 Alta
**Estimativa:** 3-4 dias

| Tool | Descrição | Arquivo Base |
|------|-----------|--------------|
| `threat.cve_lookup` | Buscar CVE por ID/keyword | `security_hub_client.py` |
| `threat.ioc_check` | Verificar IoC em recursos | Novo |
| `threat.attack_surface` | Mapear superfície de ataque | Novo |
| `threat.vulnerability_scan` | Scan vulnerabilidades | `security_hub_client.py` |
| `threat.risk_score` | Calcular score de risco | Novo |

**Dependências:**

- `src/guardian_agent/threat_intel/security_hub_client.py`
- NVD API, MITRE ATT&CK

---

### Fase 7: Attack Chain Analysis

**Prioridade:** 🟡 Média
**Estimativa:** 4-5 dias

| Tool | Descrição | Arquivo Base |
|------|-----------|--------------|
| `attack.simulate` | Simular cadeia de ataque | `attack_chain_analyzer.py` |
| `attack.path_finder` | Encontrar caminhos de ataque | Novo |
| `attack.blast_radius` | Calcular impacto | Novo |
| `attack.mitre_mapping` | Mapear para MITRE ATT&CK | Novo |
| `attack.remediation_priority` | Priorizar remediações | Novo |

**Dependências:**

- `src/guardian_agent/analyzer/attack_chain_analyzer.py`
- Topologia de rede
- Security Groups, IAM Policies

---

### Fase 8: Cost Optimization

**Prioridade:** 🟡 Média
**Estimativa:** 2-3 dias

| Tool | Descrição | Arquivo Base |
|------|-----------|--------------|
| `cost.analyzer` | Analisar custos AWS | Novo |
| `cost.recommendations` | Recomendações de economia | Novo |
| `cost.unused_resources` | Recursos não utilizados | Decreto existente |
| `cost.rightsizing` | Dimensionamento adequado | Novo |
| `cost.reserved_vs_ondemand` | Comparar modelos | Novo |

**Dependências:**

- AWS Cost Explorer API
- CloudWatch Metrics

---

### Fase 9: Remediation Engine

**Prioridade:** 🟡 Média
**Estimativa:** 3-4 dias

| Tool | Descrição | Arquivo Base |
|------|-----------|--------------|
| `remediate.plan` | Criar plano de remediação | `decree_manager.py` |
| `remediate.execute` | Executar remediação | `decree_manager.py` |
| `remediate.rollback` | Reverter mudanças | Novo |
| `remediate.schedule` | Agendar remediação | Novo |
| `remediate.approval_workflow` | Workflow de aprovação | Novo |

**Dependências:**

- AWS APIs (boto3)
- MongoDB (audit trail)
- Notification system

---

### Fase 10: Policy as Code

**Prioridade:** 🟢 Baixa
**Estimativa:** 4-5 dias

| Tool | Descrição | Arquivo Base |
|------|-----------|--------------|
| `policy.validate` | Validar políticas | Novo |
| `policy.enforce` | Enforcement de políticas | Existente (decrees) |
| `policy.drift_detect` | Detectar drift | Novo |
| `policy.compliance_check` | Verificar compliance | `compliance.py` |
| `policy.generate` | Gerar política IaC | Novo |

**Dependências:**

- OPA (Open Policy Agent)
- Terraform/CloudFormation parsers

---

## 📅 Timeline Sugerido

```mermaid
gantt
    title MCP Implementation Roadmap
    dateFormat  YYYY-MM-DD
    section Completed
    Fase 1-4 (Core + Decrees)   :done, f1, 2025-12-01, 2026-01-03
    section In Progress
    Fase 5 (ISIS)               :active, f5, 2026-01-04, 3d
    section Planned
    Fase 6 (Threat Intel)       :f6, after f5, 4d
    Fase 7 (Attack Chain)       :f7, after f6, 5d
    Fase 8 (Cost)               :f8, after f7, 3d
    Fase 9 (Remediation)        :f9, after f8, 4d
    Fase 10 (Policy as Code)    :f10, after f9, 5d
```

---

## 🔧 Arquitetura de Tools

```
src/mcp/tools/
├── __init__.py          # Registry de todas as tools
├── scanner.py           # ✅ Fase 1
├── compliance.py        # ✅ Fase 1
├── findings.py          # ✅ Fase 1
├── analyze_resource.py  # ✅ Fase 2
├── generate_report.py   # ✅ Fase 2
├── account_state.py     # ✅ Fase 2
├── decree.py            # ✅ Fase 4
├── isis.py              # 🔴 Fase 5 (TODO)
├── threat.py            # 🔴 Fase 6 (TODO)
├── attack.py            # 🟡 Fase 7 (TODO)
├── cost.py              # 🟡 Fase 8 (TODO)
├── remediate.py         # 🟡 Fase 9 (TODO)
└── policy.py            # 🟢 Fase 10 (TODO)
```

---

## 📈 Métricas de Sucesso

| Fase | Métrica | Target |
|------|---------|--------|
| 5 | Demo scenarios funcionais | 3+ |
| 6 | CVEs consultáveis | 100% NVD |
| 7 | Attack paths detectados | 5+ tipos |
| 8 | Economia identificada | $1k+/mês |
| 9 | Remediações automáticas | 10+ tipos |
| 10 | Policies validadas | 100% |

---

## 🚀 Quick Wins (Implementação Imediata)

1. **`isis.scan`** - Reutiliza IsisSession existente
2. **`threat.cve_lookup`** - REST call simples para NVD
3. **`cost.unused_resources`** - Join com decreto existente

---

## 💰 Ganhos Obtidos

### Por Fase

| Fase | Ganho Principal | Impacto |
|------|-----------------|---------|
| **5 - ISIS** | Demo sem risco AWS real | Treinamento + POCs seguros 🛡️ |
| **6 - Threat Intel** | Detectar CVEs/ameaças proativamente | Prevenção de breach 🔥 |
| **7 - Attack Chain** | Visualizar caminhos de ataque | Priorização inteligente 📊 |
| **8 - Cost** | Identificar desperdício | **Economia $1k-10k+/mês** 💵 |
| **9 - Remediation** | Correção automática | **Reduzir MTTR 90%** ⚡ |
| **10 - Policy** | Compliance contínuo | Evitar multas/auditorias 📋 |

### Retorno Financeiro Estimado (ROI)

| Categoria | Valor/Mês | Valor/Ano |
|-----------|-----------|-----------|
| Economia de recursos não utilizados | $2k-5k | $24k-60k |
| Redução de incidentes de segurança | $5k-15k | $60k-180k |
| Automação de compliance (horas economizadas) | $3k-8k | $36k-96k |
| Menos horas manuais de operação | $4k-10k | $48k-120k |
| **Total Estimado** | **$14k-38k** | **$168k-456k** |

### Melhorias Operacionais

| Métrica | Antes | Depois | Melhoria |
|---------|-------|--------|----------|
| MTTR (Mean Time To Remediate) | 4-24h | 15min | **95% ↓** |
| Cobertura de serviços AWS | ~50 | 382+ | **7x ↑** |
| Findings por scan | Manual | Automático | **100% ↑** |
| Decretos aplicáveis | 0 | 8,926 | **∞** |
| Tempo de onboarding demo | 2-4h | 5min (ISIS) | **95% ↓** |
| Detecção de vulnerabilidades | Reativa | Proativa | **Mudança de paradigma** |

### Diferencial Competitivo

| Recurso | Concorrência | Guardian + MCP |
|---------|--------------|----------------|
| Decretos AWS automatizados | ❌ | ✅ 8,926 |
| Mirror World para demos | ❌ | ✅ ISIS |
| Attack Chain com AI | Parcial | ✅ Completo |
| LLM Integration nativa | ❌ | ✅ MCP Protocol |
| Policy as Code integrado | Parcial | ✅ Full stack |
| Cost + Security unidos | ❌ | ✅ Unified view |

### Benefícios Intangíveis

- 🛡️ **Postura de segurança proativa** vs reativa
- 📈 **Visibilidade completa** da infraestrutura AWS
- 🤖 **AI-first** - integração nativa com LLMs
- 🔄 **Automação end-to-end** - do scan à remediação
- 📊 **Dados para decisões** - métricas reais de risco
- 🏆 **Diferenciação de mercado** - features únicas

---

## 💡 Sugestões de Expansão Futura

### Fase 11+: Horizontes de Inovação

| Área | Descrição | Potencial |
|------|-----------|-----------|
| **Multi-Cloud** | Azure, GCP, OCI support | 3x mercado |
| **SIEM Integration** | Splunk, Elastic, Datadog | Enterprise ready |
| **SOAR Playbooks** | Automação de resposta | SOC completo |
| **Kubernetes Security** | EKS, GKE, AKS | Cloud native |
| **AI Red Team** | Simulação de adversários | Unique selling point |
| **Compliance Certifications** | SOC2, ISO27001 automation | Premium tier |

### Integrações de Alto Valor

```
┌─────────────────────────────────────────────────────────────┐
│                    GUARDIAN ECOSYSTEM                        │
├─────────────────────────────────────────────────────────────┤
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐       │
│  │ MCP     │  │ Slack   │  │ Jira    │  │ PagerDuty│      │
│  │ Server  │──│ Bot     │──│ Tickets │──│ Alerts   │      │
│  └────┬────┘  └─────────┘  └─────────┘  └──────────┘      │
│       │                                                     │
│  ┌────▼────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐       │
│  │ LLM     │  │ Splunk  │  │ Terraform│ │ GitHub  │       │
│  │ Claude  │  │ SIEM    │  │ IaC     │  │ Actions │       │
│  └─────────┘  └─────────┘  └─────────┘  └─────────┘       │
└─────────────────────────────────────────────────────────────┘
```

---

*Documento: MCP Implementation Roadmap v1.1*
*Atualizado: 2026-01-03*
