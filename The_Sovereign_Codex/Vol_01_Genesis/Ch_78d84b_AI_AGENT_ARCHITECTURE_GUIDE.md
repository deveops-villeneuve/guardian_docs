---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_78d84b_AI_AGENT_ARCHITECTURE_GUIDE"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ai_agent/AI_AGENT_ARCHITECTURE_GUIDE.md"
migration_date: "2026-01-31"
---

# Ai Agent Architecture Guide

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ai_agent/AI_AGENT_ARCHITECTURE_GUIDE.md`*

---

# 🧠 Guardian Agent Enterprise - AI Agent Architecture Guide

**Versão:** 3.5.5
**Status:** AI Agent Fase 3 Completa - Advanced Intelligence
**Última Atualização:** Janeiro 2025

---

## 📋 Índice

1. [Visão Geral do AI Agent](#visão-geral-do-ai-agent)
2. [Arquitetura das 3 Fases](#arquitetura-das-3-fases)
3. [Fase 3 - Advanced Intelligence](#fase-3---advanced-intelligence)
4. [Componentes Técnicos](#componentes-técnicos)
5. [Integração com Sistema Existente](#integração-com-sistema-existente)
6. [Monitoramento e Métricas](#monitoramento-e-métricas)

---

## 🎯 Visão Geral do AI Agent

O AI Agent do Guardian Agent Enterprise é uma camada de inteligência artificial que evoluiu através de 3 fases distintas, culminando em capacidades avançadas de correlação, auto-remediação e integração conversacional.

### **Evolução das Fases**

```
Fase 1: Foundation (v3.5.4)
├── ML Infrastructure (MLflow, Feature Store)
├── Data Pipeline (ETL + Label Generation)
├── Baseline Models (Compliance Prediction)
└── Background Workers (MongoDB Integration)

Fase 2: Core Models (v3.5.4)
├── AnomalyDetector (IsolationForest + LSTM)
├── PredictiveCompliance (XGBoost)
├── IntelligentCorrelator (NetworkX)
└── AIEnhancedComplianceCalculator

Fase 3: Advanced Intelligence (v3.5.5)
├── AdvancedCorrelationEngine (GNN)
├── AutoRemediationSystem
└── LLM Integration Enhancement
```

---

## 🏗️ Arquitetura das 3 Fases

### **Fase 1: Foundation**
- **Objetivo**: Estabelecer infraestrutura ML production-ready
- **Componentes**: Pipeline de dados, baseline models, workers background
- **Status**: ✅ Completa

### **Fase 2: Core Models**
- **Objetivo**: Implementar modelos ML core para detecção e predição
- **Componentes**: AnomalyDetector, PredictiveCompliance, IntelligentCorrelator
- **Status**: ✅ Completa

### **Fase 3: Advanced Intelligence**
- **Objetivo**: Correlação avançada, auto-remediação e integração LLM
- **Componentes**: AdvancedCorrelationEngine, AutoRemediationSystem, LLM Integration
- **Status**: ✅ Completa

---

## 🚀 Fase 3 - Advanced Intelligence

### **1. Advanced Correlation Engine**

**Localização**: `src/guardian_agent/ai_agent/models/advanced_correlation.py`

#### **Componentes Principais**

```python
# AdvancedCorrelationEngine - Motor principal
class AdvancedCorrelationEngine:
    """Engine avançado de correlação usando Graph Neural Networks"""

    def __init__(self):
        self.gnn_model = AWSGNN(input_dim=64, hidden_dim=128, output_dim=5)
        self.graph_builder = AWSResourceGraphBuilder()
        self.pattern_detector = AttackPatternDetector()

    def detect_complex_attack_patterns(self, findings: List[Finding]) -> ComplexCorrelationResult:
        """Detecta padrões complexos de ataque usando GNN"""
```

#### **AWSGNN - Graph Neural Network**
```python
class AWSGNN(nn.Module):
    """Graph Neural Network para análise de recursos AWS"""

    def forward(self, x, edge_index=None, batch=None):
        """Forward pass do GNN com suporte a PyTorch Geometric"""
```

#### **AWSResourceGraphBuilder**
```python
class AWSResourceGraphBuilder:
    """Constrói grafos de recursos AWS a partir de findings"""

    def build_from_findings(self, findings: List[Finding]) -> Any:
        """Constrói grafo usando NetworkX ou fallback dict"""
```

#### **AttackPatternDetector**
```python
class AttackPatternDetector:
    """Detector de padrões de ataque em sequências temporais"""

    def analyze_temporal_patterns(self, findings: List[Finding]) -> Dict[str, Any]:
        """Analisa padrões temporais nos findings"""
```

**Tipos de Ataque Detectados:**
- `PRIVILEGE_ESCALATION`: Escalação de privilégios
- `DATA_EXFILTRATION`: Exfiltração de dados
- `LATERAL_MOVEMENT`: Movimentação lateral na rede
- `PERSISTENCE`: Persistência de acesso
- `DEFENSE_EVASION`: Evasão de defesas

### **2. Auto-Remediation System**

**Localização**: `src/guardian_agent/ai_agent/auto_remediation/`

#### **Estrutura de Componentes**

```
auto_remediation/
├── auto_remediation_engine.py      # Motor principal
├── remediation_rules.py            # Engine de regras
├── action_executor.py              # Executor de ações
├── approval_workflow.py            # Sistema de aprovação
└── rollback_manager.py             # Gerenciador de rollback
```

#### **AutoRemediationEngine**
```python
class AutoRemediationEngine:
    """Engine principal de auto-remediação"""

    async def execute_remediation(self, finding: Finding, ai_analysis: AIInsights) -> RemediationResult:
        """Executa auto-remediação baseada em AI analysis"""
```

#### **Tipos de Ações Disponíveis**
```python
class ActionType(Enum):
    # Ações IAM
    REVOKE_PERMISSIONS = "revoke_permissions"
    DISABLE_USER = "disable_user"
    REMOVE_ROLE_ATTACHMENT = "remove_role_attachment"

    # Ações Security Groups
    REMOVE_INBOUND_RULE = "remove_inbound_rule"
    ADD_DENY_RULE = "add_deny_rule"

    # Ações S3
    REMOVE_PUBLIC_ACCESS = "remove_public_access"
    ENABLE_ENCRYPTION = "enable_encryption"

    # E mais...
```

#### **Níveis de Risco**
```python
class RiskLevel(Enum):
    LOW = "low"          # Auto-execução permitida
    MEDIUM = "medium"    # Auto-execução com log
    HIGH = "high"        # Requer aprovação
    CRITICAL = "critical" # Requer aprovação + notificação
```

### **3. LLM Integration Enhancement**

**Localização**: `src/guardian_agent/ai_agent/llm_integration.py`

#### **AIEnhancedMCPIntegration**
```python
class AIEnhancedMCPIntegration:
    """Integração aprimorada entre AI Agent e MCP Server"""

    async def enhanced_get_compliance_summary(self, account_id: str, context: str = None) -> EnhancedComplianceSummary:
        """Versão aprimorada com insights de AI e contexto"""
```

#### **ConversationalInsights**
```python
@dataclass
class ConversationalInsights:
    context_analysis: str
    recommended_actions: List[str]
    risk_prioritization: List[Dict[str, Any]]
    conversational_summary: str
    follow_up_questions: List[str]
```

---

## 🔧 Componentes Técnicos

### **Dependências ML**

```toml
# pyproject.toml - Dependências ML para AI Agent
[tool.poetry.dependencies]
scikit-learn = "^1.3.0"  # ML algorithms e baseline models
xgboost = "^1.7.0"       # Gradient boosting para predictive compliance
torch = "^2.0.0"         # PyTorch para LSTM e modelos deep learning
numpy = "^1.24.0"        # Numerical computing
mlflow = "^2.5.0"        # ML lifecycle management
networkx = "^3.0"        # Graph analysis (opcional)
```

### **Fallbacks Robustos**

Todos os componentes implementam fallbacks elegantes quando dependências ML não estão disponíveis:

```python
# Exemplo de fallback no AdvancedCorrelationEngine
if not TORCH_AVAILABLE:
    logger.warning("PyTorch não disponível, usando análise básica")
    return self._fallback_pattern_analysis(findings)
```

### **Configurações de Segurança**

```python
# Limites de segurança no AutoRemediationEngine
class AutoRemediationEngine:
    def __init__(self):
        self.max_auto_remediations_per_hour = 10
        self.remediation_count = 0
        self.last_reset = datetime.utcnow()
```

---

## 🔗 Integração com Sistema Existente

### **Zero Coupling Design**

O AI Agent foi projetado para integração perfeita sem modificações no sistema existente:

```
┌─────────────────────────────────────────────────────────────┐
│              Guardian Agent Enterprise (Existing)           │
├─────────────────────────────────────────────────────────────┤
│  API Gateway  │  MCP Server  │  Compliance Calculator      │
│  MongoDB      │  Redis       │  Background Workers          │
├─────────────────────────────────────────────────────────────┤
│                    AI Agent Layer (NEW)                     │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────┐ │
│  │ Advanced        │  │ Auto-Remediation│  │ LLM         │ │
│  │ Correlation     │  │ System          │  │ Integration │ │
│  │ Engine          │  │                 │  │             │ │
│  │                 │  │                 │  │             │ │
│  │ - GNN Analysis  │  │ - 12 Actions    │  │ - Context   │ │
│  │ - Attack Types  │  │ - 4 Risk Levels │  │ - Insights  │ │
│  │ - Temporal      │  │ - Approval Flow │  │ - Memory    │ │
│  │   Patterns      │  │ - Rollback      │  │             │ │
│  └─────────────────┘  └─────────────────┘  └─────────────┘ │
├─────────────────────────────────────────────────────────────┤
│              Shared: MongoDB + Redis + Workers              │
└─────────────────────────────────────────────────────────────┘
```

### **Integração MongoDB**

```python
# Insights AI são salvos como novos atributos nos documentos existentes
await self._update_resource_with_ai_insights(resource_id, ai_insights)

# Exemplo de documento MongoDB enriquecido:
{
    "resource_id": "sg-12345678",
    "service": "ec2",
    "findings": [...],
    "ai_insights": {
        "anomaly_score": 0.85,
        "attack_probability": 0.72,
        "predicted_compliance_score": 0.65,
        "phase": "3",
        "ml_version": "3.0.0"
    }
}
```

---

## 📊 Monitoramento e Métricas

### **Health Checks**

```python
# Exemplo de health check do AI Agent
def get_ai_agent_status() -> Dict[str, Any]:
    return {
        "advanced_correlation": {
            "status": "operational",
            "gnn_available": TORCH_AVAILABLE,
            "networkx_available": NETWORKX_AVAILABLE
        },
        "auto_remediation": {
            "status": "operational",
            "total_remediations": engine.remediation_count,
            "pending_approvals": len(workflow.pending_approvals)
        },
        "llm_integration": {
            "status": "operational",
            "mcp_available": MCP_AVAILABLE
        }
    }
```

### **Estatísticas Detalhadas**

```python
# Auto-Remediation Stats
{
    "total_remediations": 15,
    "successful": 12,
    "failed": 2,
    "requires_approval": 1,
    "success_rate": 80.0
}

# Advanced Correlation Stats
{
    "total_analyses": 150,
    "attack_patterns_detected": 8,
    "average_confidence": 0.76,
    "gnn_inference_time": 2.3
}
```

---

## 🚀 Uso e Exemplos

### **Advanced Correlation**

```python
from guardian_agent.ai_agent.models.advanced_correlation import AdvancedCorrelationEngine

engine = AdvancedCorrelationEngine()
result = engine.detect_complex_attack_patterns(findings)

print(f"Attack Type: {result.attack_type}")
print(f"Confidence: {result.confidence}")
print(f"Affected Resources: {result.affected_resources}")
```

### **Auto-Remediation**

```python
from guardian_agent.ai_agent.auto_remediation import AutoRemediationEngine

engine = AutoRemediationEngine()
result = await engine.execute_remediation(finding, ai_analysis)

if result.status == RemediationStatus.SUCCESS:
    print("Remediation executed successfully!")
```

### **LLM Integration**

```python
from guardian_agent.ai_agent.llm_integration import AIEnhancedMCPIntegration

integration = AIEnhancedMCPIntegration()
summary = await integration.enhanced_get_compliance_summary(
    account_id="123456789012",
    context="What are the main security risks in our AWS infrastructure?"
)

print(summary.conversational_insights.context_analysis)
```

---

## ✅ Status e Conclusão

**AI Agent Fase 3 - Advanced Intelligence** está completamente implementado e integrado ao Guardian Agent Enterprise, fornecendo:

- 🧠 **Correlação Avançada** com Graph Neural Networks
- 🤖 **Auto-Remediação Inteligente** com aprovação e rollback
- 💬 **Integração Conversacional** contextualizada com LLMs
- 🏗️ **Arquitetura Zero Coupling** para integração perfeita
- 📊 **Monitoramento Completo** e métricas detalhadas

O sistema está **production-ready** e representa o estado da arte em inteligência artificial aplicada à segurança e compliance AWS.
