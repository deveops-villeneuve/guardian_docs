---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_97c278_SEQUENCE_DIAGRAMS"
original_path: "Project_Documentations/07_Components/scanner/SEQUENCE_DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Sequence Diagrams

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/scanner/SEQUENCE_DIAGRAMS.md`*

---

# 🔍 Scanner Engine - Sequence Diagrams

> Diagramas de sequência do motor de varredura AWS

---

## 1. Full Discovery Scan Flow

```mermaid
sequenceDiagram
    autonumber
    participant API as API Gateway
    participant Orch as Scan Orchestrator
    participant Queue as Celery Queue
    participant Worker as Celery Worker
    participant Scanner as Composite Scanner
    participant AWS as AWS API
    participant DB as MongoDB

    Note over API,DB: Phase 1: Scan Initiation
    API->>Orch: start_scan(account_id, services, regions)
    Orch->>Orch: Generate job_id (UUID)
    Orch->>DB: INSERT scan {status: PENDING}
    Orch->>Queue: enqueue_task(scan_job)
    Orch-->>API: {job_id, status: PENDING}

    Note over API,DB: Phase 2: Background Execution
    Queue->>Worker: Dequeue task
    Worker->>DB: UPDATE scan {status: RUNNING}

    loop For each service
        Worker->>Scanner: scan_service(config)
        Scanner->>Scanner: Load category scanners

        loop For each region
            Scanner->>AWS: Describe resources
            AWS-->>Scanner: Resources list
            Scanner->>Scanner: Analyze findings
            Scanner->>DB: INSERT findings[]
        end

        Scanner-->>Worker: service_findings
        Worker->>DB: UPDATE scan.progress
    end

    Note over API,DB: Phase 3: Completion
    Worker->>Worker: Calculate summary
    Worker->>DB: UPDATE scan {status: COMPLETED, summary}
    Worker->>Queue: Publish completion event
```

---

## 2. Composite Scanner Pattern

```mermaid
sequenceDiagram
    autonumber
    participant Worker as Worker
    participant Composite as Composite Scanner
    participant Registry as Scanner Registry
    participant S1 as EC2 Scanner
    participant S2 as Lambda Scanner
    participant S3 as ECS Scanner
    participant AWS as AWS SDK

    Worker->>Composite: scan(category="compute")
    Composite->>Registry: get_scanners("compute")
    Registry-->>Composite: [EC2Scanner, LambdaScanner, ECSScanner]

    par Parallel Execution
        Composite->>S1: scan(config)
        S1->>AWS: describe_instances()
        AWS-->>S1: instances[]
        S1->>S1: analyze_security()
        S1-->>Composite: ec2_findings[]
    and
        Composite->>S2: scan(config)
        S2->>AWS: list_functions()
        AWS-->>S2: functions[]
        S2->>S2: check_permissions()
        S2-->>Composite: lambda_findings[]
    and
        Composite->>S3: scan(config)
        S3->>AWS: describe_clusters()
        AWS-->>S3: clusters[]
        S3->>S3: evaluate_config()
        S3-->>Composite: ecs_findings[]
    end

    Composite->>Composite: merge_findings()
    Composite-->>Worker: all_findings[]
```

---

## 3. Demo Tier LocalStack Flow

```mermaid
sequenceDiagram
    autonumber
    participant CLI as CLI
    participant Session as Session Manager
    participant Config as AWS Config
    participant LocalStack as LocalStack
    participant Scanner as Scanner

    CLI->>Session: GetSovereignConfig(tier="demo")
    Session->>Session: Check tier

    alt Demo Tier
        Session->>Config: Create custom endpoint resolver
        Config->>Config: Set endpoint = localhost:4566
        Session-->>CLI: aws.Config{endpoint: LocalStack}
    else Pro/Enterprise
        Session->>Config: Use default AWS endpoints
        Session-->>CLI: aws.Config{endpoint: AWS}
    end

    CLI->>Scanner: Execute(config)
    Scanner->>LocalStack: describe_instances()

    Note over LocalStack: Simulated response
    LocalStack-->>Scanner: mock_instances[]

    Scanner->>Scanner: Generate findings
    Scanner-->>CLI: findings[]
```

---

## 4. Concurrent Multi-Region Scan

```mermaid
sequenceDiagram
    autonumber
    participant Orch as Orchestrator
    participant Pool as Worker Pool
    participant R1 as us-east-1 Worker
    participant R2 as eu-west-1 Worker
    participant R3 as ap-southeast-1 Worker
    participant AWS as AWS API
    participant Agg as Aggregator

    Orch->>Pool: scan_all_regions(service, regions)
    Pool->>Pool: Create goroutines/threads

    par Region Workers
        Pool->>R1: scan(us-east-1)
        R1->>AWS: us-east-1 API
        AWS-->>R1: resources
        R1-->>Agg: findings_1
    and
        Pool->>R2: scan(eu-west-1)
        R2->>AWS: eu-west-1 API
        AWS-->>R2: resources
        R2-->>Agg: findings_2
    and
        Pool->>R3: scan(ap-southeast-1)
        R3->>AWS: ap-southeast-1 API
        AWS-->>R3: resources
        R3-->>Agg: findings_3
    end

    Agg->>Agg: Merge all findings
    Agg->>Agg: Deduplicate
    Agg->>Agg: Sort by severity
    Agg-->>Orch: consolidated_findings[]
```

---

## 5. Finding Persistence Flow

```mermaid
sequenceDiagram
    autonumber
    participant Scanner as Scanner
    participant Analyzer as Finding Analyzer
    participant Enricher as Finding Enricher
    participant DB as MongoDB
    participant Cache as Redis

    Scanner->>Analyzer: process_finding(raw_finding)
    Analyzer->>Analyzer: Calculate severity_score
    Analyzer->>Analyzer: Map compliance frameworks
    Analyzer->>Enricher: enrich(finding)

    Enricher->>Cache: GET resource_context:{arn}

    alt Cache hit
        Cache-->>Enricher: context
    else Cache miss
        Enricher->>DB: Query resource history
        DB-->>Enricher: history
        Enricher->>Cache: SET resource_context:{arn}
    end

    Enricher->>Enricher: Add recommendations
    Enricher-->>Analyzer: enriched_finding

    Analyzer->>DB: INSERT finding (upsert)
    Analyzer->>Cache: PUBLISH finding:new
    Analyzer-->>Scanner: finding_id
```

---

## Estrutura de Arquivos

```
src/guardian_agent/scanner/
├── __init__.py
├── base_scanner.py              # Abstract base
├── composite_scanner.py         # Diagram 2
├── registry.py                  # Scanner registry
├── compute/
│   ├── __init__.py
│   ├── ec2_scanner.py
│   ├── lambda_scanner.py
│   └── containers/              # 6 scanners
├── storage/
│   ├── s3_scanner.py
│   ├── ebs_scanner.py
│   └── efs_scanner.py
├── security/
│   ├── iam_scanner.py
│   ├── kms_scanner.py
│   └── guardduty_scanner.py
└── [15+ more categories]
```
