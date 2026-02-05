---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_da2b56_01_REFERENCE_ARCHITECTURE"
original_path: "Project_Documentations/05_Design/01_REFERENCE_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# 01 Reference Architecture

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/01_REFERENCE_ARCHITECTURE.md`*

---

# 01. Reference Architecture & Design Patterns

## 🎯 Architectural Vision

Guardian Agent Enterprise is a sophisticated, AI-driven security and compliance automation platform. It moves beyond simple scripting to a modular, intelligent, and scalable architecture designed for enterprise environments. The core design philosophy is **"Intelligence through Composition"**—where specialized sub-scanners feed data into composable units that are analyzed by a central AI brain.

### High-Level Architecture Diagram

```mermaid
graph TD
    User[User / CLI / API] --> Gateway[API Gateway / Ingress]

    subgraph "Core Orchestration Layer"
        Gateway --> Orchestrator[Orchestrator Engine]
        Orchestrator --> StateMgr[State Manager (Redis/DB)]
        Orchestrator --> AICore[AI Analysis Core]
    end

    subgraph "Scanner Engine (Composite Pattern)"
        Orchestrator --> ScanMgr[Scanner Manager]

        ScanMgr --> CompScan1[Compute Composite]
        CompScan1 --> EC2[EC2 Sub-Scanner]
        CompScan1 --> EKS[EKS Sub-Scanner]
        CompScan1 --> Lambda[Lambda Sub-Scanner]

        ScanMgr --> CompScan2[Database Composite]
        CompScan2 --> RDS[RDS Sub-Scanner]
        CompScan2 --> Dynamo[DynamoDB Sub-Scanner]

        ScanMgr --> CompScan3[Security Composite]
        CompScan3 --> IAM[IAM Sub-Scanner]
        CompScan3 --> SecHub[SecurityHub Sub-Scanner]
    end

    subgraph "Intelligence Layer"
        AICore --> Anomaly[Anomaly Detector]
        AICore --> Compliance[Compliance Calculator]
        AICore --> Remediation[Remediation Planner]
    end

    subgraph "Data Persistence"
        Orchestrator --> DB[(PostgreSQL / TimeScaleDB)]
        AICore --> ModelStore[(Model Registry)]
    end
```

---

## 🏗️ Design Patterns

### 1. Composite Pattern (The Scanner Engine)
The most critical architectural pattern in this system is the **Composite Pattern**, used to organize the hundreds of cloud services we scan.

- **Why?** Cloud providers (AWS, Azure) are hierarchical. `Compute` is a category; `EC2` is a service; `Instances` and `Volumes` are components. treating them as a flat list is unmanageable.
- **Implementation**:
    - **`Component`** (Abstract Base): Defines the `scan()` interface.
    - **`Composite`** (Manager): Can hold children (other Composites or Leafs). Executes `scan()` by iterating through children and aggregating results.
    - **`Leaf`** (Sub-Scanner): Performs the actual API calls (e.g., `describe_instances`).

**Directory Structure Rule:**
```
src/guardian_agent/scanner/{category}/{service}/
├── main.py (The Composite)
├── base_sub_scanner.py (The shared Leaf implementation)
├── instances.py (Leaf)
├── volumes.py (Leaf)
└── ...
```

### 2. Strategy Pattern (Remediation)
Remediation actions are implemented as strategies. The AI Core selects a strategy based on the anomaly context, decoupled from the execution logic.

### 3. Observer Pattern (Event Driven)
Scans generate events. The **Event Bus** (internal or external via Kafka/SQS) distributes these events to:
- The Logging System
- The AI Anomaly Detector
- The Real-time Dashboard

---

## 🧠 Intelligence Layer Integration

Unlike traditional tools that just "list resources," Guardian Agent implements an active **Improvement Loop**:

1.  **Data Collection**: Scanners return raw JSON data + metadata.
2.  **Normalization**: Data is converted to a standard internal schema.
3.  **Analysis**:
    - **Static Rules**: Immediate compliance checks (e.g., "Port 22 open").
    - **Dynamic AI**: "Is this security group change anomalous for this time of day?"
4.  **Score Calculation**: A weighted 0-100 score is generated per component.
5.  **Feedback**: Low scores trigger remediation suggestions.

## 🔒 Security & Compliance Standards

- **Zero Trust**: All internal components authenticate via mutual TLS (mTLS) or strict IAM roles.
- **Least Privilege**: Scanners only request `Read` permissions by default. Remediation requires elevated, time-bound access.
- **Audit Trails**: Every decision made by the AI Core is logged with a "Reasoning Trace" to ensure explainability.
