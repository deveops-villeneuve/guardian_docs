---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_67cb31_SEQUENCE_DIAGRAMS"
original_path: "Project_Documentations/07_Components/ai_agent/SEQUENCE_DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Sequence Diagrams

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/ai_agent/SEQUENCE_DIAGRAMS.md`*

---

# 🤖 AI Agent - Sequence Diagrams

> Diagramas de sequência do agente de IA e Oracle

---

## 1. gRPC Oracle Cost Prediction

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Go CLI
    participant gRPC as gRPC Client
    participant Server as Matrix gRPC Server
    participant Predictor as Cost Predictor
    participant Engine as Pricing Engine
    participant Cache as Redis Cache

    CLI->>gRPC: simulate --resource arn:aws:ec2:...
    gRPC->>Server: PredictCost(CostRequest)

    Server->>Cache: GET cost_cache:{arn}

    alt Cache hit
        Cache-->>Server: cached_prediction
        Server-->>gRPC: CostPrediction
    else Cache miss
        Server->>Predictor: predict(resource, findings)
        Predictor->>Engine: get_pricing(service, region)
        Engine->>Engine: Load pricing model
        Engine-->>Predictor: unit_prices

        Predictor->>Predictor: Calculate remediation cost
        Predictor->>Predictor: Calculate risk cost (if unpatched)
        Predictor->>Predictor: Calculate savings

        Predictor-->>Server: CostPrediction
        Server->>Cache: SETEX cost_cache:{arn} TTL=3600
        Server-->>gRPC: CostPrediction
    end

    gRPC-->>CLI: {cost, savings, recommendation}
    CLI->>CLI: Render Vault-Tec UI
```

---

## 2. Anomaly Detection Flow

```mermaid
sequenceDiagram
    autonumber
    participant Scanner as Scanner Engine
    participant Detector as Anomaly Detector
    participant Baseline as Baseline Models
    participant History as MongoDB History
    participant Alert as Alert Service

    Scanner->>Detector: analyze_findings(findings[])

    loop For each finding
        Detector->>History: GET baseline:{resource_type}
        History-->>Detector: historical_metrics

        Detector->>Baseline: compare_to_baseline(finding, metrics)
        Baseline->>Baseline: Calculate z-score
        Baseline->>Baseline: Check thresholds

        alt Anomaly detected (z > 3)
            Baseline-->>Detector: {is_anomaly: true, confidence: 0.95}
            Detector->>Alert: trigger_alert(finding, anomaly_info)
            Alert->>Alert: Notify stakeholders
        else Normal
            Baseline-->>Detector: {is_anomaly: false}
        end
    end

    Detector->>Detector: Update baseline with new data
    Detector->>History: UPSERT baseline:{resource_type}
    Detector-->>Scanner: enriched_findings[]
```

---

## 3. Intelligent Correlator Flow

```mermaid
sequenceDiagram
    autonumber
    participant Scan as Scan Orchestrator
    participant Correlator as Intelligent Correlator
    participant Graph as Dependency Graph
    participant ML as ML Models
    participant DB as MongoDB

    Scan->>Correlator: correlate_findings(findings[])

    Correlator->>Graph: build_dependency_graph(findings)
    Graph->>Graph: Extract resource relationships
    Graph->>Graph: Build adjacency matrix
    Graph-->>Correlator: dependency_graph

    Correlator->>ML: predict_attack_paths(graph)
    ML->>ML: Run graph neural network
    ML->>ML: Identify critical paths
    ML-->>Correlator: attack_vectors[]

    loop For each finding
        Correlator->>Correlator: Find related findings (by resource)
        Correlator->>Correlator: Calculate combined_severity
        Correlator->>Correlator: Add intelligence metadata
    end

    Correlator->>DB: UPDATE findings with correlations
    Correlator-->>Scan: correlated_findings[]
```

---

## 4. Predictive Compliance Flow

```mermaid
sequenceDiagram
    autonumber
    participant API as API
    participant Compliance as Compliance Calculator
    participant Predictor as Predictive Model
    participant History as Compliance History
    participant Report as Report Generator

    API->>Compliance: calculate_compliance(account_id, framework)

    Compliance->>History: GET compliance_scores:{account}
    History-->>Compliance: historical_scores[]

    Compliance->>Compliance: Calculate current score
    Compliance->>Predictor: predict_trend(historical, current)

    Predictor->>Predictor: Time series analysis
    Predictor->>Predictor: Identify patterns
    Predictor->>Predictor: Project future score

    Predictor-->>Compliance: {
        Note right of Predictor: predicted_score,<br/>confidence_interval,<br/>risk_factors
    }

    Compliance->>History: INSERT compliance_snapshot
    Compliance->>Report: generate_report(data)
    Report-->>API: compliance_report
```

---

## 5. Matrix Demo Chaos Injection

```mermaid
sequenceDiagram
    autonumber
    participant Request as API Request
    participant Chaos as Chaos Monkey Middleware
    participant Config as Chaos Config
    participant Random as RNG
    participant Handler as Route Handler
    participant Healing as Auto-Healing

    Request->>Chaos: process_request()
    Chaos->>Config: get_chaos_config(tier)
    Config-->>Chaos: {probability: 0.2, enabled: true}

    alt Demo Tier
        Chaos->>Random: random() < probability?

        alt Inject chaos (20% chance)
            Random-->>Chaos: true
            Chaos->>Chaos: Select chaos type

            alt HTTP 500
                Chaos-->>Request: 500 Internal Server Error
            else Delay
                Chaos->>Chaos: sleep(2-5s)
                Chaos->>Handler: Forward (delayed)
            else Timeout
                Chaos-->>Request: 504 Gateway Timeout
            end

            Request->>Healing: trigger_recovery()
            Healing->>Healing: Log chaos event
            Healing->>Healing: Retry with backoff
        else No chaos
            Chaos->>Handler: Forward request
            Handler-->>Request: Normal response
        end
    else Pro/Enterprise
        Chaos->>Handler: No chaos (production)
        Handler-->>Request: Normal response
    end
```

---

## Estrutura de Arquivos

```
src/guardian_agent/ai_agent/
├── __init__.py
├── matrix_grpc_server.py        # Diagram 1
├── oracle/
│   ├── __init__.py
│   ├── cost_predictor.py        # Diagram 1
│   └── pricing_engine.py        # Diagram 1
├── proto/
│   ├── matrix.proto             # Service definition
│   ├── matrix_pb2.py            # Generated
│   └── matrix_pb2_grpc.py       # Generated
└── models/
    ├── __init__.py
    ├── anomaly_detector.py      # Diagram 2
    ├── baseline_models.py       # Diagram 2
    ├── intelligent_correlator.py # Diagram 3
    ├── predictive_compliance.py # Diagram 4
    └── ai_enhanced_compliance_calculator.py
```
