---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_2d195c_ORCHESTRATION_LAYER"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ORCHESTRATION_LAYER.md"
migration_date: "2026-01-31"
---

# Orchestration Layer

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/ORCHESTRATION_LAYER.md`*

---

# 🎼 Orchestration Layer - Guia Completo

> **Camada de Orquestração de Tarefas Assíncronas**
> Celery, Flower, e Caminhos de Evolução

---

## 📋 Sumário

1. [Visão Geral](#visão-geral)
2. [Arquitetura Atual (Celery + Flower)](#arquitetura-atual)
3. [Filosofia e Propósito](#filosofia-e-propósito)
4. [Alternativas de Migração](#alternativas-de-migração)
5. [Análise de Impacto](#análise-de-impacto)
6. [Quando Migrar](#quando-migrar)
7. [Roadmap de Evolução](#roadmap-de-evolução)

---

## 🎯 Visão Geral

A **Orchestration Layer** é o sistema nervoso que gerencia **tarefas assíncronas** do Guardian Agent. Ela permite que operações demoradas (scans, análises, remediações) executem em background sem bloquear a API.

### Componentes Atuais

| Componente | Porta | Função |
|------------|-------|--------|
| **Celery Worker** | N/A | Executa tarefas em background |
| **Celery Beat** | N/A | Agendador de tarefas periódicas |
| **Flower** | 5555 | Dashboard de monitoramento |
| **Redis** | 6379 | Message broker (fila de tarefas) |

### Fluxo de Funcionamento

```
┌─────────────────────────────────────────────────────────────────┐
│                     ORCHESTRATION FLOW                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  User Request                                                   │
│       │                                                         │
│       ▼                                                         │
│  ┌─────────┐    ┌─────────┐    ┌─────────────┐                 │
│  │   API   │───▶│  Redis  │───▶│   Celery    │                 │
│  │ Gateway │    │ (Queue) │    │   Worker    │                 │
│  └────┬────┘    └─────────┘    └──────┬──────┘                 │
│       │                               │                         │
│       │ 202 Accepted                  │ Execute task            │
│       │ + job_id                      │                         │
│       ▼                               ▼                         │
│  ┌─────────┐                   ┌───────────┐                   │
│  │  User   │                   │  MongoDB  │                   │
│  │ Polling │                   │ (Results) │                   │
│  └─────────┘                   └───────────┘                   │
│                                                                 │
│  Flower Dashboard (:5555) monitora tudo em tempo real          │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🏗️ Arquitetura Atual

### Celery Worker

```python
# Exemplo de task Celery
@celery_app.task(bind=True, max_retries=3)
def scan_aws_resources(self, account_id: str, services: list):
    """Task assíncrona de scan."""
    try:
        orchestrator = ScanOrchestrator()
        result = orchestrator.run_scan(account_id, services)
        return {"status": "success", "findings": result.findings}
    except Exception as exc:
        self.retry(exc=exc, countdown=60)
```

### Configuração

| Parâmetro | Valor | Descrição |
|-----------|-------|-----------|
| `broker` | `redis://redis:6379/0` | Message broker |
| `result_backend` | `redis://redis:6379/1` | Armazena resultados |
| `concurrency` | 2 | Workers paralelos |
| `task_time_limit` | 3600 | Timeout (1 hora) |
| `max_retries` | 3 | Tentativas em falha |

### Vantagens Atuais

| ✅ Vantagem | Descrição |
|------------|-----------|
| Simplicidade | Setup rápido, bem documentado |
| Python Nativo | Integra naturalmente com FastAPI |
| Flower UI | Monitoramento visual out-of-the-box |
| Retry Logic | Retry automático com backoff |
| Maturidade | 10+ anos de desenvolvimento |

### Limitações Atuais

| ⚠️ Limitação | Impacto |
|-------------|---------|
| Single Point of Failure | Se Celery cair, tasks param |
| Escalabilidade Vertical | Precisa adicionar workers manualmente |
| Sem DAGs Complexos | Difícil orquestrar workflows multi-etapa |
| Monitoramento Básico | Flower é limitado para produção |
| Sem Persistência Nativa | Depende do Redis (volátil) |

---

## 🧭 Filosofia e Propósito

### Princípios do Guardian Agent

| Princípio | Implicação para Orchestration |
|-----------|-------------------------------|
| **Resiliência** | Tarefas devem sobreviver a falhas |
| **Escalabilidade** | Deve escalar com volume de scans |
| **Observabilidade** | Visibilidade completa do estado das tasks |
| **Multi-Cloud** | Agnóstico a provider (AWS, Azure, GCP) |
| **Enterprise-Ready** | SLAs, auditoria, compliance |

### Requisitos de Evolução

Para suportar clientes enterprise, a orquestração deve ter:

- ✅ **Durabilidade**: Tarefas não podem ser perdidas
- ✅ **Escalabilidade Horizontal**: Auto-scaling baseado em carga
- ✅ **Workflows Complexos**: DAGs, dependências, condicionais
- ✅ **Observabilidade**: Métricas, traces, logs centralizados
- ✅ **Multi-Tenancy**: Isolamento entre clientes

---

## 🚀 Alternativas de Migração

### 📜 Open Source & Licenciamento

| Solução | Licença | Open Source | GitHub | Stars |
|---------|---------|-------------|--------|-------|
| **Celery** | BSD-3 | ✅ 100% | [celery/celery](https://github.com/celery/celery) | 24K+ |
| **Dramatiq** | LGPL-3.0 | ✅ 100% | [Bogdanp/dramatiq](https://github.com/Bogdanp/dramatiq) | 4K+ |
| **Temporal** | MIT | ✅ 100% | [temporalio/temporal](https://github.com/temporalio/temporal) | 11K+ |
| **Apache Airflow** | Apache-2.0 | ✅ 100% | [apache/airflow](https://github.com/apache/airflow) | 36K+ |
| **Argo Workflows** | Apache-2.0 | ✅ 100% | [argoproj/argo-workflows](https://github.com/argoproj/argo-workflows) | 15K+ |
| **Prefect** | Apache-2.0 | ✅ Core OSS | [PrefectHQ/prefect](https://github.com/PrefectHQ/prefect) | 17K+ |
| **AWS Step Functions** | Proprietary | ❌ | N/A | N/A |

> **Nota**: Temporal e Airflow também oferecem versões **Cloud (managed)** pagas, mas o core é 100% open source.

---

### 🎯 Análise SWOT por Solução

#### 1. Celery (Atual)

| **S**trenghts (Forças) | **W**eaknesses (Fraquezas) |
|------------------------|---------------------------|
| ✅ Maturidade (10+ anos) | ❌ Single point of failure |
| ✅ Python nativo | ❌ Sem durabilidade |
| ✅ Flower UI incluído | ❌ Workflows simples apenas |
| ✅ Grande comunidade | ❌ Escalabilidade manual |

| **O**pportunities (Oportunidades) | **T**hreats (Ameaças) |
|-----------------------------------|----------------------|
| 🔵 Adicionar OpenTelemetry | 🔴 Perda de tasks em falhas |
| 🔵 Integrar com Prometheus | 🔴 Competidores mais modernos |
| 🔵 Celery 6.0 (melhorias) | 🔴 Não atende SLA 99.9% |

---

#### 2. Dramatiq

| **S**trenghts (Forças) | **W**eaknesses (Fraquezas) |
|------------------------|---------------------------|
| ✅ Performance 2x Celery | ❌ Comunidade menor |
| ✅ Thread-safe | ❌ Sem UI nativa (Flower) |
| ✅ API simples e moderna | ❌ Menos plugins |
| ✅ Migração fácil do Celery | ❌ Documentação básica |

| **O**pportunities (Oportunidades) | **T**hreats (Ameaças) |
|-----------------------------------|----------------------|
| 🔵 Drop-in replacement | 🔴 Manutenção por 1 pessoa |
| 🔵 Mesmo Redis que Celery | 🔴 Futuro incerto |
| 🔵 Menor footprint | 🔴 Sem enterprise features |

---

#### 3. Temporal ⭐ (Recomendado Enterprise)

| **S**trenghts (Forças) | **W**eaknesses (Fraquezas) |
|------------------------|---------------------------|
| ✅ Durabilidade garantida | ❌ Curva de aprendizado |
| ✅ Workflow versioning | ❌ Requer PostgreSQL |
| ✅ UI completa e moderna | ❌ Overhead de infra |
| ✅ Replay/Debug de workflows | ❌ Refatoração de código |
| ✅ Multi-language SDKs | |

| **O**pportunities (Oportunidades) | **T**hreats (Ameaças) |
|-----------------------------------|----------------------|
| 🔵 SLA 99.99% possível | 🔴 Complexidade operacional |
| 🔵 Temporal Cloud (managed) | 🔴 Custo Temporal Cloud |
| 🔵 Workflow as Code | 🔴 Vendor lock-in (paradigma) |
| 🔵 Saga patterns nativos | |

---

#### 4. Apache Airflow

| **S**trenghts (Forças) | **W**eaknesses (Fraquezas) |
|------------------------|---------------------------|
| ✅ UI mais sofisticada | ❌ Pesado (muitos componentes) |
| ✅ DAGs visuais | ❌ Latência alta (scheduling) |
| ✅ 2000+ integrações | ❌ Não ideal para real-time |
| ✅ Apache Foundation | ❌ Complexidade operacional |

| **O**pportunities (Oportunidades) | **T**hreats (Ameaças) |
|-----------------------------------|----------------------|
| 🔵 Melhor para ETL/Data | 🔴 Overhead para tasks simples |
| 🔵 Managed (MWAA, Composer) | 🔴 Custo managed alto |
| 🔵 Comunidade enorme | 🔴 Overkill para security scans |

---

#### 5. Argo Workflows

| **S**trenghts (Forças) | **W**eaknesses (Fraquezas) |
|------------------------|---------------------------|
| ✅ Kubernetes nativo | ❌ Requer K8s |
| ✅ Container-first | ❌ Cold start de pods |
| ✅ GitOps friendly | ❌ Curva de K8s |
| ✅ Escalabilidade infinita | ❌ YAML verboso |

| **O**pportunities (Oportunidades) | **T**hreats (Ameaças) |
|-----------------------------------|----------------------|
| 🔵 Natural se já usa K8s | 🔴 Overhead se não usa K8s |
| 🔵 Isolamento por container | 🔴 Complexidade debug |
| 🔵 Auto-scaling nativo | 🔴 Custo de pods |

---

#### 6. AWS Step Functions

| **S**trenghts (Forças) | **W**eaknesses (Fraquezas) |
|------------------------|---------------------------|
| ✅ Zero infraestrutura | ❌ **Vendor lock-in AWS** |
| ✅ Auto-scale infinito | ❌ Não é open source |
| ✅ Integração AWS nativa | ❌ Custo por execução |
| ✅ Visual workflow designer | ❌ Debugging limitado |

| **O**pportunities (Oportunidades) | **T**hreats (Ameaças) |
|-----------------------------------|----------------------|
| 🔵 Se já é AWS-first | 🔴 Impossível multi-cloud |
| 🔵 Express workflows baratos | 🔴 Custo escala com volume |
| 🔵 EventBridge integration | 🔴 Sem portabilidade |

---

### 📊 SWOT Comparativo Visual

```
                    OPEN SOURCE                    PROPRIETARY
                         │                              │
    ┌────────────────────┼──────────────────────────────┼─────┐
    │                    │                              │     │
    │   Temporal ⭐      │      Argo                    │ AWS │
    │   (Enterprise)     │    Workflows                 │ SF  │
    │                    │                              │     │
    │   • Durável        │   • K8s Native              │     │
  D │   • Multi-lang     │   • GitOps                  │     │
  U │   • Replay         │   • Containers              │     │
  R │                    │                              │     │
  A ├────────────────────┼──────────────────────────────┤     │
  B │                    │                              │     │
  I │   Airflow          │                              │     │
  L │   (Data Pipelines) │                              │     │
  I │                    │                              │     │
  D │   • DAGs visuais   │                              │     │
  A │   • 2000+ plugins  │                              │     │
  D │                    │                              │     │
  E ├────────────────────┼──────────────────────────────┤     │
    │                    │                              │     │
    │   Celery           │   Dramatiq                   │     │
    │   (Atual)          │   (Drop-in)                  │     │
    │                    │                              │     │
    │   • Simples        │   • Performático             │     │
    │   • Maduro         │   • Moderno                  │     │
    │                    │                              │     │
    └────────────────────┴──────────────────────────────┴─────┘
                    SIMPLES ──────────────────────▶ COMPLEXO
```

---

### Tabela Comparativa

| Solução | Tipo | Complexidade | Custo | Enterprise |
|---------|------|--------------|-------|------------|
| **Celery** (atual) | Task Queue | 🟢 Baixa | $ | ⚠️ Básico |
| **Dramatiq** | Task Queue | 🟢 Baixa | $ | ⚠️ Básico |
| **Temporal** | Workflow Engine | 🟡 Média | $$ | ✅ Completo |
| **Apache Airflow** | DAG Scheduler | 🟡 Média | $$ | ✅ Completo |
| **Prefect** | Modern Workflow | 🟡 Média | $$$ | ✅ Completo |
| **AWS Step Functions** | Managed Workflow | 🟢 Baixa | $$$ | ✅ Completo |
| **Kubernetes Jobs** | Container Native | 🔴 Alta | $$ | ✅ Completo |
| **Argo Workflows** | K8s Native | 🔴 Alta | $$ | ✅ Completo |

---

### 1. Dramatiq (Low-Effort Migration)

**O que é**: Drop-in replacement para Celery, mais moderno e thread-safe.

```python
# Migração mínima
import dramatiq
from dramatiq.brokers.redis import RedisBroker

broker = RedisBroker(url="redis://redis:6379")
dramatiq.set_broker(broker)

@dramatiq.actor(max_retries=3)
def scan_aws_resources(account_id: str, services: list):
    # Código quase idêntico ao Celery
    pass
```

| Aspecto | Impacto |
|---------|---------|
| **Esforço** | 1-2 dias |
| **Código** | Mudanças mínimas |
| **Infra** | Mesmo Redis |
| **Ganho** | Performance 2x, menos bugs |
| **Perdas** | Sem Flower (usar APM) |

---

### 2. Temporal (Recommended for Enterprise)

**O que é**: Workflow engine com durabilidade garantida. Workflows sobrevivem a falhas de infraestrutura.

```python
# Temporal Workflow
from temporalio import workflow, activity

@activity.defn
async def scan_service(service: str) -> dict:
    return await scanner.scan(service)

@workflow.defn
class ScanWorkflow:
    @workflow.run
    async def run(self, account_id: str, services: list) -> dict:
        results = []
        for service in services:
            # Cada activity é durável e retry automático
            result = await workflow.execute_activity(
                scan_service,
                service,
                start_to_close_timeout=timedelta(hours=1),
            )
            results.append(result)
        return {"findings": results}
```

| Aspecto | Impacto |
|---------|---------|
| **Esforço** | 2-4 semanas |
| **Código** | Refatoração significativa |
| **Infra** | +Temporal Server (PostgreSQL) |
| **Ganho** | Durabilidade, versioning, visibility |
| **Perdas** | Curva de aprendizado |

**Diagrama Temporal**:

```
┌─────────────────────────────────────────────────────────────┐
│                    TEMPORAL ARCHITECTURE                     │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌─────────┐    ┌──────────────┐    ┌─────────────────┐    │
│  │   API   │───▶│   Temporal   │───▶│    Temporal     │    │
│  │ Gateway │    │    Client    │    │     Server      │    │
│  └─────────┘    └──────────────┘    └────────┬────────┘    │
│                                              │              │
│                                              ▼              │
│                                     ┌──────────────┐       │
│  ┌─────────────────────────────────▶│  PostgreSQL  │       │
│  │                                  │ (Durable)    │       │
│  │                                  └──────────────┘       │
│  │                                                          │
│  │  ┌───────────────────────────────────────────────┐      │
│  │  │              TEMPORAL WORKERS                  │      │
│  │  │  ┌─────────┐ ┌─────────┐ ┌─────────┐         │      │
│  └──│──│ Worker1 │ │ Worker2 │ │ Worker3 │         │      │
│     │  └─────────┘ └─────────┘ └─────────┘         │      │
│     └───────────────────────────────────────────────┘      │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

### 3. Apache Airflow (Data Pipeline Focus)

**O que é**: Orquestrador de DAGs. Ideal para pipelines de dados complexos.

```python
# Airflow DAG
from airflow import DAG
from airflow.operators.python import PythonOperator

with DAG('guardian_scan', schedule_interval='@daily') as dag:

    scan_ec2 = PythonOperator(
        task_id='scan_ec2',
        python_callable=scan_ec2_resources,
    )

    scan_s3 = PythonOperator(
        task_id='scan_s3',
        python_callable=scan_s3_resources,
    )

    analyze = PythonOperator(
        task_id='analyze_compliance',
        python_callable=analyze_findings,
    )

    [scan_ec2, scan_s3] >> analyze  # Paralelo → Sequencial
```

| Aspecto | Impacto |
|---------|---------|
| **Esforço** | 3-4 semanas |
| **Código** | DAGs separados do código |
| **Infra** | +Airflow (pesado: PostgreSQL, Redis, Web) |
| **Ganho** | UI sofisticada, scheduling avançado |
| **Perdas** | Overhead significativo, latência |

---

### 4. AWS Step Functions (Managed)

**O que é**: Orquestrador serverless gerenciado pela AWS.

```json
{
  "StartAt": "ScanEC2",
  "States": {
    "ScanEC2": {
      "Type": "Task",
      "Resource": "arn:aws:lambda:...:scan-ec2",
      "Next": "ScanS3"
    },
    "ScanS3": {
      "Type": "Task",
      "Resource": "arn:aws:lambda:...:scan-s3",
      "Next": "Analyze"
    },
    "Analyze": {
      "Type": "Task",
      "Resource": "arn:aws:lambda:...:analyze",
      "End": true
    }
  }
}
```

| Aspecto | Impacto |
|---------|---------|
| **Esforço** | 2-3 semanas |
| **Código** | Refatorar para Lambda/ECS Tasks |
| **Infra** | Gerenciado pela AWS |
| **Ganho** | Zero infra, auto-scale, integração AWS |
| **Perdas** | Vendor lock-in, custo por execução |

---

### 5. Argo Workflows (Kubernetes Native)

**O que é**: Orquestrador nativo de Kubernetes para workflows containerizados.

```yaml
# Argo Workflow
apiVersion: argoproj.io/v1alpha1
kind: Workflow
metadata:
  name: guardian-scan
spec:
  entrypoint: scan-pipeline
  templates:
  - name: scan-pipeline
    dag:
      tasks:
      - name: scan-ec2
        template: scanner
        arguments:
          parameters: [{name: service, value: "ec2"}]
      - name: scan-s3
        template: scanner
        arguments:
          parameters: [{name: service, value: "s3"}]
      - name: analyze
        template: analyzer
        dependencies: [scan-ec2, scan-s3]

  - name: scanner
    container:
      image: guardian-scanner:latest
      command: [python, scan.py]
```

| Aspecto | Impacto |
|---------|---------|
| **Esforço** | 4-6 semanas |
| **Código** | Containerizar cada etapa |
| **Infra** | Kubernetes obrigatório |
| **Ganho** | Escalabilidade infinita, isolamento, GitOps |
| **Perdas** | Complexidade K8s, cold start |

---

## 📊 Análise de Impacto

### Matriz de Impacto por Solução

| Dimensão | Celery | Dramatiq | Temporal | Airflow | Step Functions | Argo |
|----------|--------|----------|----------|---------|----------------|------|
| **Código** | 0% | 10% | 40% | 50% | 60% | 70% |
| **Infra** | 0% | 0% | 30% | 40% | 10% | 50% |
| **Curva Aprendizado** | 0 | 1 dia | 2 sem | 2 sem | 1 sem | 3 sem |
| **Custo Operacional** | $ | $ | $$ | $$$ | $$$ | $$ |
| **Escalabilidade** | ⭐⭐ | ⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| **Observabilidade** | ⭐⭐ | ⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐ |

### Impactos por Área

#### 1. Impacto no Código

| Migração | Arquivos Afetados | Esforço |
|----------|-------------------|---------|
| → Dramatiq | 5-10 arquivos | 1-2 dias |
| → Temporal | 20-30 arquivos | 2-4 semanas |
| → Airflow | 30-40 arquivos | 3-4 semanas |
| → Step Functions | 40-50 arquivos | 3-4 semanas |
| → Argo | 50+ arquivos | 4-6 semanas |

#### 2. Impacto na Infraestrutura

| Migração | Componentes Adicionais |
|----------|------------------------|
| → Dramatiq | Nenhum |
| → Temporal | Temporal Server, PostgreSQL |
| → Airflow | Webserver, Scheduler, PostgreSQL, Redis |
| → Step Functions | IAM Roles, Lambda/ECS |
| → Argo | Argo Controller, MinIO (artifacts) |

#### 3. Impacto em Testes

| Migração | Testes a Refatorar |
|----------|-------------------|
| → Dramatiq | 20% (mocks diferentes) |
| → Temporal | 50% (workflow testing) |
| → Airflow | 60% (DAG testing) |
| → Step Functions | 70% (mocking AWS) |
| → Argo | 80% (K8s mocking) |

---

## ⏰ Quando Migrar

### Indicadores para Permanecer no Celery

| Indicador | Threshold |
|-----------|-----------|
| Tasks/dia | < 10,000 |
| Clientes | < 50 |
| SLA | Best-effort (99%) |
| Workflows | Simples (lineares) |
| Equipe DevOps | < 2 pessoas |

### Indicadores para Migrar

| Indicador | Threshold | Solução Recomendada |
|-----------|-----------|---------------------|
| Tasks/dia > 10,000 | Alta carga | Temporal ou Argo |
| Clientes > 50 | Multi-tenancy | Temporal |
| SLA 99.9%+ | Enterprise | Temporal ou Step Functions |
| Workflows complexos | DAGs, condicionais | Temporal ou Airflow |
| Perda de tasks | Durabilidade crítica | Temporal |
| Vendor lock-in OK | AWS-first | Step Functions |
| K8s já existe | Container-native | Argo Workflows |

### Decision Tree

```
                    ┌─────────────────────┐
                    │ Tasks perdidas são  │
                    │   aceitáveis?       │
                    └──────────┬──────────┘
                               │
              ┌────────────────┴────────────────┐
              │ SIM                             │ NÃO
              ▼                                 ▼
    ┌─────────────────┐              ┌─────────────────┐
    │ Performance é   │              │ Já usa K8s em   │
    │ problema?       │              │ produção?       │
    └────────┬────────┘              └────────┬────────┘
             │                                │
    ┌────────┴────────┐              ┌────────┴────────┐
    │ SIM        NÃO  │              │ SIM        NÃO  │
    ▼            ▼    │              ▼            ▼
 Dramatiq    Celery   │          Argo         Temporal
                      │          Workflows
                      ▼
              ┌─────────────────┐
              │ Workflows são   │
              │ complexos (DAG)?│
              └────────┬────────┘
                       │
              ┌────────┴────────┐
              │ SIM        NÃO  │
              ▼            ▼
          Airflow      Celery
```

---

## 🗺️ Roadmap de Evolução

### Fase Atual: Celery + Flower

**Status**: ✅ Produção
**Adequado até**: 10K tasks/dia, 50 clientes

### Fase 1: Observabilidade (Q1 2026)

- Adicionar OpenTelemetry ao Celery
- Integrar com Grafana/Prometheus
- Alertas de falha de task

### Fase 2: Dramatiq Migration (Se necessário) (Q2 2026)

- Migrar de Celery para Dramatiq
- Melhor performance, menos bugs
- Manter Redis como broker

### Fase 3: Temporal (Quando Enterprise) (Q3-Q4 2026)

**Trigger**: Primeiro cliente enterprise com SLA 99.9%

- Deploy Temporal Server (self-hosted ou Cloud)
- Migrar workflows críticos primeiro
- Manter Celery para tasks simples

### Fase 4: Argo Workflows (Quando K8s Production) (2027+)

**Trigger**: Migração completa para Kubernetes

- Container-native workflows
- GitOps para definição de workflows
- Auto-scaling baseado em carga

---

## 📚 Referências

| Recurso | Link |
|---------|------|
| Celery Docs | <https://docs.celeryq.dev/> |
| Dramatiq Docs | <https://dramatiq.io/> |
| Temporal Docs | <https://docs.temporal.io/> |
| Airflow Docs | <https://airflow.apache.org/> |
| Step Functions | <https://aws.amazon.com/step-functions/> |
| Argo Workflows | <https://argoproj.github.io/workflows/> |

---

*Atualizado: 2026-01-02 | Release 06*
