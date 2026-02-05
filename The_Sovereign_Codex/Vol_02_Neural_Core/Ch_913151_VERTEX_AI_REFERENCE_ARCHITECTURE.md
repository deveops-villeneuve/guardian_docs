---
codex: Guardian Agent Enterprise
volume: "Vol_02_Neural_Core"
volume_title: "A Mente da Máquina"
chapter_id: "Ch_913151_VERTEX_AI_REFERENCE_ARCHITECTURE"
original_path: "Project_Documentations/07_Neural_Core/VERTEX_AI_REFERENCE_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Vertex Ai Reference Architecture

> *From 📗 A Mente da Máquina | Source: `Project_Documentations/07_Neural_Core/VERTEX_AI_REFERENCE_ARCHITECTURE.md`*

---

# 🧠 Vertex AI Integration - Reference Architecture

**Version:** 1.0.0  
**Date:** 2026-01-26  
**Author:** Villeneuve (Head of Platform)  
**Status:** Production Ready

---

## 1. Executive Overview

The **Vertex Oracle** is the cognitive layer of the Guardian Agent Enterprise, providing AI-powered security analysis using Google's Gemini 2.0 Flash model. It transforms the Guardian from a rule-based scanner into an intelligent defense system capable of understanding context, correlating multicloud events, and providing actionable insights.

### Key Capabilities

| Capability                 | Description                                                      |
| -------------------------- | ---------------------------------------------------------------- |
| **Finding Analysis**       | AI-powered analysis of security findings with confidence scoring |
| **Multicloud Correlation** | Cross-cloud event correlation (AWS/Azure/GCP)                    |
| **Drift Explanation**      | Infrastructure drift analysis with root cause                    |
| **Alert Aggregation**      | Reduction of alert fatigue (500 alerts → 15 insights)            |

---

## 2. Architecture Overview

### 2.1 High-Level Architecture

```text
┌─────────────────────────────────────────────────────────────────────────────┐
│                         GUARDIAN AGENT ENTERPRISE                           │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌──────────────────────────────────────────────────────────────────────┐  │
│  │                    MULTICLOUD SCANNERS (The Sentidos)                │  │
│  ├────────────────────┬─────────────────────┬───────────────────────────┤  │
│  │       ISIS         │        AMON        │         THOTH            │  │
│  │      (AWS)         │       (Azure)       │         (GCP)            │  │
│  │  ┌─────────────┐   │  ┌──────────────┐   │  ┌──────────────┐        │  │
│  │  │ Security Hub│   │  │ Defender     │   │  │ SCC          │        │  │
│  │  │ GuardDuty   │   │  │ Entra ID     │   │  │ IAM          │        │  │
│  │  │ Config      │   │  │ Network      │   │  │ GKE          │        │  │
│  │  │ Inspector   │   │  │ Key Vault    │   │  │ Cloud SQL    │        │  │
│  │  └──────┬──────┘   │  └──────┬───────┘   │  └──────┬───────┘        │  │
│  └─────────┼──────────┴─────────┼───────────┴─────────┼────────────────┘  │
│            │                    │                     │                    │
│            └────────────────────┼─────────────────────┘                    │
│                                 │                                          │
│                                 ▼                                          │
│  ┌──────────────────────────────────────────────────────────────────────┐  │
│  │                    HORUS PROTOCOL (The Memória)                      │  │
│  │  ┌───────────────┐  ┌────────────────┐  ┌─────────────────┐          │  │
│  │  │ JSON Schema   │  │ MongoDB        │  │ Event Bus       │          │  │
│  │  │ Normalization │  │ Persistence    │  │ (Redis)         │          │  │
│  │  └───────┬───────┘  └───────┬────────┘  └────────┬────────┘          │  │
│  └──────────┼──────────────────┼───────────────────┼────────────────────┘  │
│             │                  │                   │                       │
│             └──────────────────┼───────────────────┘                       │
│                                │                                           │
│                                ▼                                           │
│  ┌──────────────────────────────────────────────────────────────────────┐  │
│  │                    VERTEX ORACLE (The Córtex)                        │  │
│  │  ┌─────────────────────────────────────────────────────────────────┐ │  │
│  │  │                      GEMINI 2.0 FLASH                           │ │  │
│  │  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐              │ │  │
│  │  │  │ Finding     │  │ Multicloud  │  │ Drift       │              │ │  │
│  │  │  │ Analysis    │  │ Correlation │  │ Explanation │              │ │  │
│  │  │  └─────────────┘  └─────────────┘  └─────────────┘              │ │  │
│  │  │                                                                  │ │  │
│  │  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐              │ │  │
│  │  │  │ Alert       │  │ MITRE ATT&CK│  │ Remediation │              │ │  │
│  │  │  │ Aggregation │  │ Mapping     │  │ Suggestion  │              │ │  │
│  │  │  └─────────────┘  └─────────────┘  └─────────────┘              │ │  │
│  │  └─────────────────────────────────────────────────────────────────┘ │  │
│  └──────────────────────────────────────────────────────────────────────┘  │
│                                │                                           │
│                                ▼                                           │
│  ┌──────────────────────────────────────────────────────────────────────┐  │
│  │                    OUTPUT LAYER (The Sistema Imune)                  │  │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  │  │
│  │  │ Shadow      │  │ Telegram    │  │ Panopticon  │  │ MCP         │  │  │
│  │  │ Executor    │  │ Bot         │  │ Dashboard   │  │ Server      │  │  │
│  │  └─────────────┘  └─────────────┘  └─────────────┘  └─────────────┘  │  │
│  └──────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 2.2 Architecture Diagram (Mermaid)

```mermaid
%%{init: {'theme': 'dark', 'themeVariables': { 'primaryColor': '#1a1a2e', 'primaryTextColor': '#e94560', 'primaryBorderColor': '#0f3460', 'lineColor': '#e94560', 'secondaryColor': '#16213e', 'tertiaryColor': '#0f3460'}}}%%
flowchart TB
    subgraph CLOUD["☁️ MULTICLOUD SOURCES"]
        direction LR
        AWS["🟠 AWS<br/>Security Hub<br/>GuardDuty<br/>Config"]
        AZURE["🔵 Azure<br/>Defender<br/>Entra ID<br/>Key Vault"]
        GCP["🟢 GCP<br/>SCC<br/>IAM<br/>GKE"]
    end

    subgraph SCANNERS["👁️ SCANNERS - The Sentidos"]
        direction LR
        ISIS["ISIS<br/>(AWS Scanner)"]
        AMON["AMON<br/>(Azure Scanner)"]
        THOTH["THOTH<br/>(GCP Scanner)"]
    end

    subgraph HORUS["📜 HORUS PROTOCOL - The Memória"]
        direction LR
        SCHEMA["JSON Schema<br/>Normalization"]
        MONGO["MongoDB<br/>Persistence"]
        REDIS["Event Bus<br/>(Redis)"]
    end

    subgraph ORACLE["🧠 VERTEX ORACLE - The Córtex"]
        direction TB
        subgraph GEMINI["Gemini 2.0 Flash"]
            ANALYSIS["Finding<br/>Analysis"]
            CORRELATE["Multicloud<br/>Correlation"]
            DRIFT["Drift<br/>Explanation"]
            AGGREGATE["Alert<br/>Aggregation"]
        end
    end

    subgraph OUTPUT["🛡️ OUTPUT - Sistema Imune"]
        direction LR
        SHADOW["Shadow<br/>Executor"]
        TELEGRAM["Telegram<br/>Bot"]
        DASHBOARD["Panopticon<br/>Dashboard"]
        MCP["MCP<br/>Server"]
    end

    AWS --> ISIS
    AZURE --> AMON
    GCP --> THOTH

    ISIS --> SCHEMA
    AMON --> SCHEMA
    THOTH --> SCHEMA

    SCHEMA --> MONGO
    MONGO --> REDIS
    REDIS --> ANALYSIS

    ANALYSIS --> CORRELATE
    CORRELATE --> DRIFT
    DRIFT --> AGGREGATE

    AGGREGATE --> SHADOW
    AGGREGATE --> TELEGRAM
    AGGREGATE --> DASHBOARD
    AGGREGATE --> MCP
```

### 2.3 Data Flow Diagram (Mermaid)

```mermaid
flowchart LR
    subgraph INPUT["📥 INPUT"]
        RAW["Raw Finding<br/>(Cloud-specific)"]
    end

    subgraph NORMALIZE["🔄 NORMALIZATION"]
        HORUS["Horus Protocol<br/>(Unified Schema)"]
    end

    subgraph ANALYZE["🧠 AI ANALYSIS"]
        ORACLE["Vertex Oracle<br/>(Gemini 2.0)"]
    end

    subgraph ENRICH["✨ ENRICHMENT"]
        MITRE["MITRE ATT&CK"]
        CONFIDENCE["Confidence Score"]
        ACTION["Remediation"]
    end

    subgraph DELIVER["📤 OUTPUT"]
        API["REST API"]
        WS["WebSocket"]
        BOT["Telegram"]
    end

    RAW --> HORUS
    HORUS --> ORACLE
    ORACLE --> MITRE
    ORACLE --> CONFIDENCE
    ORACLE --> ACTION
    MITRE --> API
    CONFIDENCE --> WS
    ACTION --> BOT

    style ORACLE fill:#4285f4,stroke:#1a73e8,color:#fff
    style HORUS fill:#34a853,stroke:#137333,color:#fff
```

---

## 2A. Sequence Diagrams

### 2A.1 Finding Analysis Flow

```mermaid
sequenceDiagram
    autonumber
    participant Scanner as 🔍 Scanner
    participant Horus as 📜 Horus Protocol
    participant MongoDB as 🗃️ MongoDB
    participant API as 🌐 API Gateway
    participant Oracle as 🧠 Vertex Oracle
    participant Gemini as 💎 Gemini 2.0
    participant Client as 👤 Client

    Scanner->>Horus: Raw Finding (cloud-specific)
    activate Horus
    Horus->>Horus: Normalize to Horus Schema
    Horus->>MongoDB: Persist Finding
    Horus-->>Scanner: Finding ID
    deactivate Horus

    Client->>API: POST /oracle/analyze-finding
    activate API
    API->>MongoDB: Get Finding by ID
    MongoDB-->>API: Finding JSON

    alt Severity is CRITICAL or HIGH
        API->>Oracle: analyze_horus_finding(finding)
        activate Oracle
        Oracle->>Oracle: Build Prompt from Template
        Oracle->>Gemini: GenerateContent(prompt)
        activate Gemini
        Gemini-->>Oracle: JSON Response
        deactivate Gemini
        Oracle->>Oracle: Parse & Validate Response
        Oracle-->>API: AI Analysis Result
        deactivate Oracle
    else Severity is MEDIUM or LOW
        API->>API: Skip AI (cost optimization)
        API-->>API: Return basic analysis
    end

    API-->>Client: Analysis Response
    deactivate API
```

### 2A.2 Multicloud Correlation Flow

```mermaid
sequenceDiagram
    autonumber
    participant AWS as 🟠 AWS Events
    participant Azure as 🔵 Azure Events
    participant GCP as 🟢 GCP Events
    participant Bus as 📬 Event Bus
    participant Aggregator as 📊 Aggregator
    participant Oracle as 🧠 Vertex Oracle
    participant Gemini as 💎 Gemini
    participant Alert as 📱 Telegram

    par Parallel Event Collection
        AWS->>Bus: CloudTrail Event
        Azure->>Bus: Activity Log
        GCP->>Bus: Audit Log
    end

    Bus->>Aggregator: Batch Events (5 min window)
    activate Aggregator
    Aggregator->>Aggregator: Group by TimeWindow & Actor

    Aggregator->>Oracle: correlate_multicloud_events(events[])
    activate Oracle
    Oracle->>Gemini: Analyze cross-cloud patterns
    activate Gemini
    Note over Gemini: Detect lateral movement<br/>Identity compromise<br/>Data exfiltration
    Gemini-->>Oracle: Correlation Analysis
    deactivate Gemini
    Oracle-->>Aggregator: {correlation_found, narrative, IOCs}
    deactivate Oracle

    alt Correlation Found
        Aggregator->>Alert: Send aggregated alert
        Note over Alert: Single message vs<br/>100s of individual alerts
    else No Correlation
        Aggregator->>Aggregator: Log & discard
    end
    deactivate Aggregator
```

### 2A.3 Authentication & Authorization Flow

```mermaid
sequenceDiagram
    autonumber
    participant App as 🖥️ Guardian Agent
    participant Env as 🔐 Environment
    participant ADC as 📜 ADC
    participant GCP as ☁️ GCP IAM
    participant Vertex as 🧠 Vertex AI

    App->>Env: Read GOOGLE_APPLICATION_CREDENTIALS
    Env-->>App: secrets/vertex-express-key.json

    App->>ADC: Load Service Account Key
    activate ADC
    ADC->>ADC: Parse JSON Key File
    ADC->>GCP: Exchange for Access Token
    activate GCP
    GCP->>GCP: Validate SA permissions
    GCP-->>ADC: OAuth2 Access Token (1hr)
    deactivate GCP
    ADC-->>App: Authenticated Credentials
    deactivate ADC

    App->>Vertex: GenerateContent(prompt)
    activate Vertex
    Note over Vertex: Header: Authorization: Bearer {token}
    Vertex->>Vertex: Validate token & project
    Vertex->>Vertex: Process with Gemini
    Vertex-->>App: JSON Response
    deactivate Vertex
```

### 2A.4 Fallback & Resilience Flow

```mermaid
sequenceDiagram
    autonumber
    participant Client as 👤 Client
    participant API as 🌐 API
    participant Oracle as 🧠 Oracle
    participant Vertex as ☁️ Vertex AI
    participant Mock as 🎭 Mock
    participant Rules as 📏 Rule Engine

    Client->>API: POST /oracle/analyze-finding
    API->>Oracle: analyze_horus_finding()
    activate Oracle

    alt Vertex Available
        Oracle->>Vertex: GenerateContent()
        activate Vertex
        Vertex-->>Oracle: AI Response
        deactivate Vertex
        Oracle-->>API: {confidence: 0.95, ...}
    else Vertex Unavailable (Network/Quota)
        Oracle->>Vertex: GenerateContent()
        Vertex--xOracle: Error/Timeout
        Oracle->>Mock: _mock_analysis()
        Mock-->>Oracle: {confidence: 0.5, _mock: true}
        Oracle-->>API: Mock Response
    else VERTEX_ENABLED=false
        Oracle->>Rules: Rule-based analysis
        Rules-->>Oracle: Deterministic result
        Oracle-->>API: {confidence: 1.0, source: "rules"}
    end

    deactivate Oracle
    API-->>Client: Analysis Response
```

---

## 2B. Class & Component Diagrams

### 2B.1 Class Diagram

```mermaid
classDiagram
    class VertexOracle {
        -project_id: str
        -location: str
        -model: GenerativeModel
        -_initialized: bool
        +__init__(project_id, location)
        +is_available: bool
        +analyze_horus_finding(finding, context) dict
        +correlate_multicloud_events(events) dict
        +explain_drift(terraform, live) dict
        -_mock_analysis(finding) dict
    }

    class PromptTemplates {
        <<static>>
        +finding_analysis(finding, context) str
        +multicloud_correlation(events) str
        +drift_explanation(terraform, live) str
        +alert_aggregation(findings) str
    }

    class OracleRouter {
        -oracle: VertexOracle
        +get_insights(limit) list
        +query_oracle(request) OracleQueryResponse
        +analyze_finding(request) FindingAnalysisResponse
        +oracle_status() dict
    }

    class FindingsService {
        -settings: APISettings
        -db_manager: OptimizedDBManager
        +get_findings(filters, limit, offset) dict
        +get_finding_by_id(id) dict
        +augment_finding_with_ai(finding, context) dict
    }

    class APISettings {
        +GCP_PROJECT_ID: str
        +GCP_LOCATION: str
        +VERTEX_ENABLED: bool
        +VERTEX_MODEL_ID: str
    }

    VertexOracle --> PromptTemplates: uses
    OracleRouter --> VertexOracle: delegates to
    FindingsService --> VertexOracle: imports
    VertexOracle --> APISettings: reads config
    OracleRouter --> APISettings: reads config
```

### 2B.2 Component Diagram

```mermaid
flowchart TB
    subgraph API_LAYER["🌐 API Layer"]
        ROUTES["FastAPI Routes<br/>/oracle/*"]
        MIDDLEWARE["Auth Middleware"]
    end

    subgraph SERVICE_LAYER["⚙️ Service Layer"]
        FINDINGS_SVC["FindingsService"]
        ORACLE_SVC["OracleService"]
    end

    subgraph AI_LAYER["🧠 AI Layer"]
        VERTEX_ORACLE["VertexOracle"]
        PROMPTS["PromptTemplates"]
    end

    subgraph EXTERNAL["☁️ External"]
        GCP["Google Cloud<br/>Vertex AI"]
        MONGO["MongoDB"]
        REDIS["Redis"]
    end

    ROUTES --> MIDDLEWARE
    MIDDLEWARE --> FINDINGS_SVC
    MIDDLEWARE --> ORACLE_SVC
    ORACLE_SVC --> VERTEX_ORACLE
    FINDINGS_SVC --> VERTEX_ORACLE
    VERTEX_ORACLE --> PROMPTS
    VERTEX_ORACLE --> GCP
    FINDINGS_SVC --> MONGO
    ORACLE_SVC --> REDIS
```

---

## 2C. State Diagrams

### 2C.1 Oracle State Machine

```mermaid
stateDiagram-v2
    [*] --> Initializing: App Start

    Initializing --> Available: Vertex SDK loaded<br/>& credentials valid
    Initializing --> MockMode: SDK missing or<br/>credentials invalid

    Available --> Processing: Request received
    Processing --> Available: Success
    Processing --> ErrorState: API Error

    ErrorState --> Available: Retry success
    ErrorState --> MockMode: 3 consecutive failures

    MockMode --> Initializing: Config reload

    Available --> [*]: App Shutdown
    MockMode --> [*]: App Shutdown

    note right of Available: is_available = True
    note right of MockMode: is_available = False<br/>_mock = True
```

### 2C.2 Finding Analysis State

```mermaid
stateDiagram-v2
    [*] --> Received: New Finding

    Received --> Filtering: Check Severity

    Filtering --> Skipped: LOW/MEDIUM
    Filtering --> Queued: CRITICAL/HIGH

    Queued --> Analyzing: Oracle available
    Queued --> MockAnalysis: Oracle unavailable

    Analyzing --> Enriched: AI Success
    Analyzing --> MockAnalysis: AI Error

    MockAnalysis --> Enriched: Fallback applied

    Enriched --> Persisted: Save to MongoDB
    Skipped --> Persisted: Basic save

    Persisted --> Notified: Alert conditions met
    Persisted --> Archived: No alert needed

    Notified --> [*]
    Archived --> [*]
```

---

## 2D. Deployment Architecture

### 2D.1 Infrastructure Diagram

```mermaid
flowchart TB
    subgraph INTERNET["🌍 Internet"]
        USER["👤 User/Client"]
    end

    subgraph K8S["☸️ Kubernetes Cluster"]
        subgraph INGRESS["Ingress"]
            NGINX["NGINX<br/>Ingress Controller"]
        end

        subgraph PODS["Application Pods"]
            API_POD["API Gateway<br/>FastAPI<br/>:8000"]
            WORKER_POD["Celery Worker<br/>Background Jobs"]
            SCANNER_POD["Scanner Pod<br/>ISIS/AMON/THOTH"]
        end

        subgraph DATA["Data Layer"]
            MONGO_SVC["MongoDB<br/>Service"]
            REDIS_SVC["Redis<br/>Service"]
        end
    end

    subgraph GCP["☁️ Google Cloud"]
        VERTEX["Vertex AI<br/>Gemini 2.0 Flash"]
        IAM["Cloud IAM"]
    end

    subgraph SECRETS["🔐 Secrets"]
        VAULT["Kubernetes<br/>Secrets"]
    end

    USER --> NGINX
    NGINX --> API_POD
    API_POD --> WORKER_POD
    API_POD --> SCANNER_POD
    API_POD --> MONGO_SVC
    API_POD --> REDIS_SVC
    WORKER_POD --> MONGO_SVC
    WORKER_POD --> REDIS_SVC

    API_POD --> VERTEX
    WORKER_POD --> VERTEX
    VAULT --> API_POD
    IAM --> VERTEX
```

---

## 3. Component Details

### 3.1 Vertex Oracle Module

**Location:** `src/guardian_agent/ai_agent/models/vertex_oracle.py`

```python
class VertexOracle:
    """
    Core Vertex AI integration.

    Responsibilities:
    - Initialize Gemini model connection
    - Process findings through AI
    - Return structured analysis
    """

    def __init__(self, project_id: str, location: str = "us-central1"):
        """Initialize with GCP project and location."""

    def analyze_horus_finding(self, finding: dict, context_logs: str = "") -> dict:
        """Analyze a security finding using Gemini."""

    def correlate_multicloud_events(self, events: list[dict]) -> dict:
        """Correlate events across AWS, Azure, and GCP."""

    def explain_drift(self, terraform_state: str, live_state: dict) -> dict:
        """Explain infrastructure drift."""
```

### 3.2 Prompt Templates

**Location:** `src/guardian_agent/ai_agent/models/oracle_prompts.py`

| Template                 | Purpose                      | Input                  | Output                         |
| ------------------------ | ---------------------------- | ---------------------- | ------------------------------ |
| `finding_analysis`       | Analyze security finding     | Horus JSON             | Confidence, Root Cause, Action |
| `multicloud_correlation` | Correlate cross-cloud events | Event list             | Attack narrative, IOCs         |
| `drift_explanation`      | Explain IaC drift            | Terraform + Live state | Explanation, Remediation       |
| `alert_aggregation`      | Reduce alert fatigue         | Finding list           | Aggregated insights            |

### 3.3 API Routes

**Location:** `src/api/routes/oracle.py`

| Endpoint                  | Method | Purpose                   |
| ------------------------- | ------ | ------------------------- |
| `/oracle/insights`        | GET    | Get AI-generated insights |
| `/oracle/query`           | POST   | Ask Oracle a question     |
| `/oracle/analyze-finding` | POST   | Analyze specific finding  |
| `/oracle/status`          | GET    | Check Oracle availability |

---

## 4. GCP Infrastructure

### 4.1 Project Configuration

| Resource       | Value                |
| -------------- | -------------------- |
| **Project ID** | `thoth-mirror-world` |
| **Location**   | `us-central1`        |
| **Billing**    | Enabled              |

### 4.2 Service Accounts

| Account                                                             | Role                                        | Purpose           |
| ------------------------------------------------------------------- | ------------------------------------------- | ----------------- |
| `vertex-express@thoth-mirror-world.iam.gserviceaccount.com`         | `aiplatform.user`, `aiplatform.expressUser` | Primary Oracle SA |
| `guardian-vertex-oracle@thoth-mirror-world.iam.gserviceaccount.com` | `aiplatform.user`                           | Backup SA         |

### 4.3 APIs Enabled

| API                                 | Purpose    |
| ----------------------------------- | ---------- |
| `aiplatform.googleapis.com`         | Vertex AI  |
| `generativelanguage.googleapis.com` | Gemini API |
| `cloudapis.googleapis.com`          | Core APIs  |

### 4.4 Authentication Flow

```text
┌──────────────┐     ┌─────────────────┐     ┌──────────────┐
│   Guardian   │     │  GCP ADC/SA     │     │  Vertex AI   │
│   Agent      │────▶│  Credentials    │────▶│  Endpoint    │
│              │     │  (JSON Key)     │     │              │
└──────────────┘     └─────────────────┘     └──────────────┘
       │                     │                      │
       │   GOOGLE_APPLICATION_CREDENTIALS          │
       │   = secrets/vertex-express-key.json       │
       └───────────────────────────────────────────┘
```

---

## 5. Model Configuration

### 5.1 Gemini Model Selection

| Model                  | Use Case                 | Context Window | Speed     |
| ---------------------- | ------------------------ | -------------- | --------- |
| `gemini-2.0-flash-001` | **Production** (current) | 1M tokens      | Fast      |
| `gemini-1.5-pro`       | Complex analysis         | 2M tokens      | Medium    |
| `gemini-1.5-flash`     | Fallback                 | 1M tokens      | Very Fast |

### 5.2 Generation Config

```python
generation_config = {
    "response_mime_type": "application/json",  # Force JSON output
    "temperature": 0.1,                         # Low for consistency
    "max_output_tokens": 2048                   # Limit response size
}

safety_settings = {
    HarmCategory.HARM_CATEGORY_DANGEROUS_CONTENT: HarmBlockThreshold.BLOCK_MEDIUM_AND_ABOVE
}
```

---

## 6. Integration Points

### 6.1 Findings Service Integration

**Location:** `src/api/services/findings_service.py`

```python
async def augment_finding_with_ai(self, finding: dict, context_logs: str = "") -> dict:
    """
    Augment CRITICAL/HIGH findings with AI analysis.

    Flow:
    1. Check severity (only CRITICAL/HIGH processed)
    2. Check VERTEX_ENABLED flag
    3. Call VertexOracle.analyze_horus_finding()
    4. Attach ai_augmentation field to finding
    """
```

### 6.2 Telegram Integration (Future)

```text
┌─────────────┐     ┌──────────────┐     ┌─────────────┐
│   Finding   │────▶│   Oracle     │────▶│  Telegram   │
│   (Many)    │     │  Aggregation │     │   (Single   │
│             │     │              │     │    Insight) │
└─────────────┘     └──────────────┘     └─────────────┘
```

### 6.3 MCP Server Integration

The Oracle is exposed via MCP (Model Context Protocol) for external LLMs:

```python
# MCP Tool Definition
{
    "name": "analyze_security_finding",
    "description": "Analyze a security finding using Guardian AI",
    "parameters": {
        "finding": "dict - Horus Protocol finding",
        "context": "str - Additional context logs"
    }
}
```

---

## 7. Response Schema

### 7.1 Finding Analysis Response

```json
{
  "is_false_positive": false,
  "confidence_score": 0.95,
  "root_cause_analysis": "The S3 bucket 'my-public-bucket' has public access enabled...",
  "recommended_action": "1. Disable public access. 2. Enable encryption.",
  "shadow_executor_payload": {
    "action": "CLOSE_PORT",
    "parameters": {
      "resource_id": "sg-123456",
      "port": 22
    }
  },
  "related_mitre_techniques": ["T1530", "T1190"]
}
```

### 7.2 Multicloud Correlation Response

```json
{
  "correlation_found": true,
  "correlation_type": "LATERAL_MOVEMENT",
  "confidence_score": 0.92,
  "attack_narrative": "Attacker compromised AWS IAM key, then attempted Azure login...",
  "affected_resources": ["arn:aws:iam::...", "azure://subscription/..."],
  "recommended_response": "Revoke all credentials for user@example.com",
  "threat_actor_indicators": {
    "ips": ["1.2.3.4", "5.6.7.8"],
    "user_agents": ["python-requests/2.28.0"],
    "patterns": ["off-hours activity", "rapid API calls"]
  }
}
```

### 7.3 Drift Explanation Response

```json
{
  "drift_detected": true,
  "drift_type": "SECURITY",
  "severity": "HIGH",
  "explanation": "Security group was modified to allow 0.0.0.0/0 on port 22",
  "probable_cause": "manual change",
  "remediation": {
    "strategy": "SYNC_TO_CODE",
    "terraform_command": "terraform apply -target=aws_security_group.main"
  }
}
```

---

## 8. Cost Management

### 8.1 Token Estimation

| Scenario               | Input Tokens | Output Tokens | Cost/Request |
| ---------------------- | ------------ | ------------- | ------------ |
| Finding Analysis       | ~500         | ~200          | ~$0.001      |
| Multicloud Correlation | ~2000        | ~500          | ~$0.005      |
| Drift Explanation      | ~1000        | ~300          | ~$0.002      |

### 8.2 Monthly Cost Projection

| Usage Level | Requests/Day | Monthly Cost |
| ----------- | ------------ | ------------ |
| Low         | 50           | ~$5          |
| Medium      | 500          | ~$50         |
| High        | 5000         | ~$500        |

### 8.3 Cost Optimization Strategies

1. **Severity Filter**: Only process CRITICAL/HIGH findings
2. **Caching**: Cache identical findings for 1 hour
3. **Batching**: Aggregate similar findings before AI call
4. **Model Selection**: Use Flash for simple, Pro for complex

---

## 9. Resilience & Fallback

### 9.1 Fallback Strategy

```text
┌─────────────┐     ┌──────────────┐     ┌─────────────┐
│   Finding   │────▶│   Oracle     │────▶│ AI Analysis │
│             │     │  (Primary)   │     │             │
└─────────────┘     └──────┬───────┘     └─────────────┘
                           │
                    ┌──────▼───────┐
                    │   Fallback   │
                    │   (Mock)     │
                    └──────────────┘
                           │
                    ┌──────▼───────┐
                    │ Rule-Based   │
                    │ Analysis     │
                    └──────────────┘
```

### 9.2 Mock Response

When Vertex is unavailable:

```python
{
    "is_false_positive": False,
    "confidence_score": 0.5,
    "root_cause_analysis": "Vertex AI unavailable - using rule-based fallback",
    "recommended_action": "Manual review required",
    "shadow_executor_payload": {"action": "NONE", "parameters": {}},
    "_mock": True
}
```

### 9.3 Health Check

```bash
# Check Oracle status
curl http://localhost:8000/oracle/status

# Response
{
    "vertex_enabled": true,
    "vertex_available": true,
    "gcp_project": "thoth-mirror-world",
    "model": "gemini-2.0-flash-001",
    "fallback_mode": false
}
```

---

## 10. Security Considerations

### 10.1 Data Privacy

| Data Type    | Handling                         |
| ------------ | -------------------------------- |
| Finding JSON | Sent to Vertex AI (Google Cloud) |
| Context Logs | Truncated to 2000 chars          |
| Credentials  | Never sent to AI                 |
| PII          | Redacted before processing       |

### 10.2 Credential Management

```text
secrets/
├── vertex-express-key.json     # Primary SA key (gitignored)
├── vertex-oracle-key.json      # Backup SA key (gitignored)
└── .gitkeep
```

### 10.3 Network Security

| Component       | Access                     |
| --------------- | -------------------------- |
| Guardian Agent  | Outbound to Vertex AI only |
| Vertex AI API   | HTTPS (TLS 1.3)            |
| Service Account | Minimal IAM roles          |

---

## 11. Environment Variables

```bash
# GCP Configuration
GCP_PROJECT_ID=thoth-mirror-world
GCP_LOCATION=us-central1
GOOGLE_APPLICATION_CREDENTIALS=secrets/vertex-express-key.json

# Vertex Oracle
VERTEX_ENABLED=true
VERTEX_MODEL_ID=gemini-2.0-flash-001

# Optional
VERTEX_MAX_TOKENS=2048
VERTEX_TEMPERATURE=0.1
VERTEX_CACHE_TTL=3600
```

---

## 12. Monitoring & Observability

### 12.1 Metrics

| Metric                   | Description              | Alert Threshold |
| ------------------------ | ------------------------ | --------------- |
| `oracle.requests.total`  | Total AI requests        | N/A             |
| `oracle.requests.errors` | Failed requests          | > 10/min        |
| `oracle.latency.p99`     | 99th percentile latency  | > 5s            |
| `oracle.confidence.avg`  | Average confidence score | < 0.5           |

### 12.2 Logging

```python
logger.info(f"VertexOracle online. Project: {project_id}")
logger.error(f"Vertex inference error: {e}")
logger.warning(f"AI augmentation failed: {e}")
```

---

## 13. Future Roadmap

### Phase 3: Telegram Integration (Q1 2026)

- [ ] Alert aggregation before sending
- [ ] AI-generated summaries in messages
- [ ] Confidence threshold filtering

### Phase 4: Multicloud Correlation (Q2 2026)

- [ ] Real-time event stream processing
- [ ] Cross-cloud attack detection
- [ ] Automated threat hunting

### Phase 5: RAG Integration (Q3 2026)

- [ ] Vector search on documentation
- [ ] Policy-aware responses
- [ ] Custom knowledge base

### Phase 6: Agent Orchestration (Q4 2026)

- [ ] Multi-agent coordination
- [ ] Autonomous remediation
- [ ] Self-improving prompts

---

## 14. Quick Reference

### Setup Commands

```bash
# Enable Vertex AI
gcloud services enable aiplatform.googleapis.com --project=thoth-mirror-world

# Create service account
gcloud iam service-accounts create vertex-express --project=thoth-mirror-world

# Grant permissions
gcloud projects add-iam-policy-binding thoth-mirror-world \
    --member="serviceAccount:vertex-express@thoth-mirror-world.iam.gserviceaccount.com" \
    --role="roles/aiplatform.user"

# Create key
gcloud iam service-accounts keys create secrets/vertex-express-key.json \
    --iam-account=vertex-express@thoth-mirror-world.iam.gserviceaccount.com
```

### Test Commands

```bash
# Test Oracle
export GOOGLE_APPLICATION_CREDENTIALS=secrets/vertex-express-key.json
poetry run python -c "
from src.guardian_agent.ai_agent.models.vertex_oracle import VertexOracle
oracle = VertexOracle(project_id='thoth-mirror-world')
print(f'Available: {oracle.is_available}')
"
```

---

_Document generated: 2026-01-26 02:33 BRT_  
_Last updated by: Antigravity AI_
