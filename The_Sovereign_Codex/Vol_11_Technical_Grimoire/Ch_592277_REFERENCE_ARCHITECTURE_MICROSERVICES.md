---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_592277_REFERENCE_ARCHITECTURE_MICROSERVICES"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/05_external/REFERENCE_ARCHITECTURE_MICROSERVICES.md"
migration_date: "2026-01-31"
---

# Reference Architecture Microservices

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/05_external/REFERENCE_ARCHITECTURE_MICROSERVICES.md`*

---

# Guardian Agent Enterprise - Reference Architecture

**Version**: 4.0.0
**Date**: 2025-12-30
**Status**: Implementation Ready

---

## 🏗️ 1. High-Level Architecture Overview

The **Guardian Agent Enterprise** is optimized around a balanced microservices architecture, consolidating 41 potential containers into **15 highly cohesive services**. This design balances granular scaling with operational simplicity.

### Core Principles

1. **Domain Isolation**: Services are grouped by business domain (Core, AI, Scanners, Workers) to prevent cascading failures.
2. **State Separation**: Stateless compute (containers) is strictly separated from stateful persistence (Redis/MongoDB).
3. **Resource Affinity**: Workloads with similar resource profiles are grouped (e.g., Heavy I/O scanners vs. Compute-intensive AI).
4. **Network Segregation**: Private pod-to-pod communication via DNS; no public access except via ALB/Gateway.

---

## 📊 2. Microservices Breakdown (15 Containers)

### 🎯 Group A: Core Services (Stateless Logic)

| # | Container | Módulo Source | Responsabilidade | Tamanho Est. |
|---|-----------|---------------|------------------|--------------|
| 1 | **guardian-api** | `src/api/` | API Gateway (FastAPI) - Entry point | ~400 MB |
| 2 | **guardian-bot** | `src/bot/` | Bot Automation & Interactions | ~350 MB |
| 3 | **guardian-finance** | `src/finance/` | FinOps Analytics Engine | ~450 MB |
| 4 | **guardian-mcp** | `src/mcp/` | Model Context Protocol Server | ~350 MB |
| 5 | **guardian-remediation** | `src/remediation/` | Auto-Remediation Execution | ~500 MB |
| 6 | **guardian-core** | `src/guardian_agent/` | Orchestrator, Shared Util, DB Mgr | ~400 MB |

* **Scaling Strategy**: CPU-bound. Scale based on Request Count / CPU > 60%.

### 🤖 Group B: AI/ML Services (Compute Intensive)

| # | Container | Módulo Source | Responsabilidade | Tamanho Est. |
|---|-----------|---------------|------------------|--------------|
| 7 | **guardian-ai-anomaly** | `ai_agent/models/anomaly_detector.py` | Detecta anomalias em tempo real | ~600 MB |
| 8 | **guardian-ai-compliance** | `ai_agent/models/compliance_calc.py` | Cálculo de compliance score | ~700 MB |
| 9 | **guardian-ai-cost** | `ai_agent/models/cost_predictor.py` | ML para previsão de custos | ~550 MB |
| 10 | **guardian-ai-orchestrator** | `ai_agent/orchestrator.py` | Workflow AI e decisões complexas | ~300 MB |

* **Scaling Strategy**: Memory-bound. Scale based on Memory usage or Queue depth.

### 🔍 Group C: Consolidated Scanners (Heavy I/O)

Instead of 32 individual containers, scanners are consolidated by resource profile:

#### Container 11: **guardian-scanner-infrastructure** (~1.2 GB)

* **Domínio**: Infraestrutura Core AWS.
* **Serviços**: EC2, Lambda, RDS, DynamoDB, VPC, S3, EBS.
* **Perfil**: Alto volume de API calls, scan frequente (15 min).

#### Container 12: **guardian-scanner-security** (~1.0 GB)

* **Domínio**: Segurança & Governança.
* **Serviços**: GuardDuty, IAM, KMS, WAF, CloudTrail, Config.
* **Perfil**: Alta complexidade lógica, scan horário (1h).

#### Container 13: **guardian-scanner-specialized** (~900 MB)

* **Domínio**: Serviços Especializados & Long Tail.
* **Serviços**: IoT, Media, ML, Analytics, DevTools (20+ serviços).
* **Perfil**: Scan esporádico (diário), baixo consumo em repouso.

### ⚙️ Group D: Orchestration (Async Workers)

| # | Container | Responsabilidade | Tamanho Est. |
|---|-----------|------------------|--------------|
| 14 | **guardian-celery** | Celery Workers + Beat (Tarefa Assíncrona) | ~250 MB |
| 15 | **guardian-flower** | Monitoring UI for Celery | ~200 MB |

---

## 🛠️ 3. Deployment Topologies

### 3.1 Local Development (Podman Minimal)

* **Profile**: `minimal`
* **Components**: API, Core, MCP, Redis, MongoDB.
* **Resources**: Reduced limits (~1.5GB RAM).
* **Use Case**: Desenvolvimento rápido de lógica de negócio.

### 3.2 Full Local Simulation (Podman Full)

* **Profile**: `full`
* **Components**: All 15 containers + Observability (Prometheus/Grafana).
* **Network**: `guardian-net` (DNS Service Discovery).
* **Resources**: ~10GB RAM required.
* **Use Case**: Teste de integração total pré-deploy.

### 3.3 Production (AWS ECS Fargate)

* **Platform**: Serverless AWS Fargate.
* **Architecture**: Multi-AZ (us-east-1a, us-east-1b).
* **State**: RDS (DocumentDB) + ElastiCache.
* **Security**: IAM Roles for Task Execution.

---

## ⚡ 4. Vantagens Competitivas

1. **63% Redução de Overhead**:
    * De 41 para 15 containers. Menos builds, menos patching, menos alertas.
2. **Isolamento de Falhas**:
    * Um crash no scanner de IoT não derruba o scanner de EC2 (Core).
3. **Observabilidade Unificada**:
    * Grafana dashboard monitora os 4 grupos principais independentemente.
4. **Custo Eficiente**:
    * Scanners consolidados permitem melhor "bin packing" em tasks Fargate, reduzindo desperdício de CPU ociosa.

---

## 📂 5. Project Directory Structure Map

```

---

## 💼 6. Modelo de Negócios & Tiering (SaaS-Ready)

O **Guardian Agent Enterprise** utiliza uma estratégia de licenciamento baseada em tiers, onde cada nível de assinatura desbloqueia capacidades específicas através do sistema de **Feature Flags**. O provisionamento da infraestrutura é realizado diretamente no ambiente do cliente através do **guardian-cli** (Golang).

### 📊 Estrutura de Tiers e Licenciamento

| Tier | Perfil de Uso | Limite de Licenças | Escopo de Execução |
| --- | --- | --- | --- |
| **Demo Tier** | Avaliação e Aprendizado | 1 (Individual) | Apenas **MockSandbox** (Sem chamadas reais AWS) |
| **Pro Tier** | Desenvolvedores/SRE Solo | 2 Licenças | Acesso Real Cloud + Scanners Core |
| **Premium Tier** | Times de Segurança Pequenos | 3 Licenças | Full Scanners + FinOps Básico |
| **Ultra Tier** | Equipes de DevOps/SRE | Até 5 Licenças | Automação Completa + **ShadowExecutor** Avançado |
| **Enterprise Tier** | Grandes Corporações | Ilimitado* | Full Access + mTLS + Cost Oracle + Suporte Dedicado |

---

## 🚩 7. Cenários de Feature Flags & Autoscaling

O controle de funcionalidades é gerenciado centralizadamente e persistido em **Redis** (`guardian:feature:FLAGS`), permitindo ativação/desativação em tempo real via **Telegram Bot** ou **CLI** sem necessidade de novo deploy.

### Matriz de Funcionalidades por Tier

* **Sandbox Enforcement (`ENABLE_SANDBOX`)**: Ativado obrigatoriamente para o **Demo Tier**, desviando chamadas de API para o `MockEngine`.
* **ShadowExecutor Simulation (`SHADOW_MODE`)**: Disponível a partir do **Pro Tier**, permitindo simular correções antes da aplicação real.
* **FinOps Active Control (`BURN_RATE_ALARM`)**: Habilitado para **Premium** e superiores, integrando alarmes de CloudWatch com gatilhos de interrupção.
* **Autoscaling License Manager**: O **guardian-cli** monitora o número de identidades ativas no hardware local; em tiers superiores, o CLI permite o escalonamento dinâmico de instâncias de scanners no **ECS Fargate** do cliente conforme a volumetria de recursos detectada.

### Fluxo de Provisionamento Soberano

1. **Auth**: O usuário autentica-se via `guardian-cli auth login`.
2. **Entitlements**: O backend retorna as permissões vinculadas ao tier e o número de licenças permitidas.
3. **Deploy**: O CLI provisiona os containers necessários no **K3s** ou **ECS Fargate** do cliente, respeitando os limites da licença.
