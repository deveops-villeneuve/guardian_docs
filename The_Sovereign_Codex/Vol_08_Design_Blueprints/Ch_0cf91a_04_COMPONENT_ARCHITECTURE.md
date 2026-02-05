---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_0cf91a_04_COMPONENT_ARCHITECTURE"
original_path: "Project_Documentations/05_Design/04_COMPONENT_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# 04 Component Architecture

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/04_COMPONENT_ARCHITECTURE.md`*

---

# 04. Component Architecture (Descending)

This document provides a detailed, top-down breakdown of the Guardian Agent Enterprise system architecture.

---

## 🏗️ Level 1: Core Orchestration

The entry point and central nervous system of the application.

### `src/guardian_agent/`
| Component | Type | Responsibility |
|:---|:---|:---|
| `main.py` | Entry Point | Initializing the system, handling CLI args, and launching the Orchestrator. |
| `orchestrator.py` | Controller | Manages the lifecycle of a scan execution. Coordinates between the Scanner Engine, AI Core, and DB Manager. |
| `config.py` | Configuration | Loads environment variables (AWS credentials, DB URLs) and system constants. |
| `retry_handler.py` | Utility | Provides `@aws_retry` decorators to handle transient AWS API failures globally. |

---

## 🧠 Level 2: Intelligence Layer (AI Agent)

The decision-making brain that analyzes data provided by the scanners.

### `src/guardian_agent/ai_agent/`
| Component | Type | Responsibility |
|:---|:---|:---|
| `llm_integration.py` | Interface | Manages communication with LLM providers (Bedrock, OpenAI). Handles prompt templates and context construction. |
| `models/` | Logic | Domain-specific AI models. |
| ├── `anomaly_detector.py` | Model | Uses statistical methods (Z-Score, Isolation Forest) to find outliers in resource configuration. |
| ├── `compliance_calculator.py`| Model | checks resources against static frameworks (CIS, NIST, PCI-DSS). |
| `auto_remediation/` | Action | Executes fixes for identified issues. |
| ├── `engine.py` | Executor | The "Safety Valve" that applies changes (e.g., closing SG ports) after approval. |

---

## 🕵️ Level 3: Scanner Engine

The data collection layer. Implements the **Composite Pattern** to handle massive scale.

### `src/guardian_agent/scanner/`
This directory is organized by **AWS Service Categories**.

#### **Core Structure**
Each scanner follows this strict interface:
- **Abstract Base**: `AbstractAWSServiceScanner` (Defines `scan(regions)`).
- **Composite**: Aggregates multiple sub-scanners.
- **Leaf**: Performs the actual Boto3 calls.

#### **Scanner Categories** (As of Phase 2)

| Category | Path | Key Services |
|:---|:---|:---|
| **Compute** | `scanner/compute/` | `ec2`, `eks`, `lambda`, `autoscaling` |
| **Storage** | `scanner/storage/` | `s3`, `efs`, `fsx`, `glacier` |
| **Database** | `scanner/database/` | `rds`, `dynamodb`, `redshift`, `elasticache` |
| **Network** | `scanner/network/` | `vpc`, `route53`, `cloudfront`, `elb` |
| **Security** | `scanner/security/` | `iam`, `kms`, `inspector`, `waf`, `shield` |
| **Dev Tools** | `scanner/developer_tools/`| `codebuild`, `codepipeline`, `codecommit` |
| **Machine Learning**| `scanner/machine_learning/` | `sagemaker`, `bedrock`, `comprehend` |
| **Media** | `scanner/media/` | `mediaconvert`, `ivs` |
| **Management** | `scanner/management/` | `cloudwatch`, `config`, `organizations`, `billing` |

---

## 💾 Level 4: Data Layer

Access and persistence logic.

### `src/guardian_agent/`
| Component | Type | Responsibility |
|:---|:---|:---|
| `db_manager.py` | DAO | Abstraction layer for PostgreSQL/TimescaleDB. Handles connection pooling and query execution. |
| `schema_generator.py` | Schema | Dynamically generates proprietary schema definitions for every AWS resource to ensure consistent normalization. |
| `schema_cache.py` | Optimization | Caches generated schemas to Redis to reduce start-up time. |

---

## 🔌 Level 5: Application Integration

Connectors to external event systems.

### `src/guardian_agent/scanner/app_integration/`
| Component | Type | Responsibility |
|:---|:---|:---|
| `sns/` | Connector | Ingests/Publishes to SNS Topics. |
| `sqs/` | Connector | Polls SQS Queues for event-driven scanning triggers. |
| `eventbridge/` | Connector | Hooks into EventBridge for real-time AWS CloudTrail reactions. |
