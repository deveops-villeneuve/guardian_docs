---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_a296ab_SOC_IMPLEMENTATION_PLAN"
original_path: "Project_Documentations/04_Architecture/SOC_IMPLEMENTATION_PLAN.md"
migration_date: "2026-01-31"
---

# Soc Implementation Plan

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/04_Architecture/SOC_IMPLEMENTATION_PLAN.md`*

---

# SOC Evolution Implementation Plan

## Overview

This document tracks the implementation of Guardian's evolution from CSPM to full SOC operations.

> **Architecture Document:** [SOC_EVOLUTION_ARCHITECTURE.md](./SOC_EVOLUTION_ARCHITECTURE.md)
> **Milestone:** [Sprint 38 - SOC Evolution](https://github.com/deveops-villeneuve/guardian_agent_enterprise/milestone/33)

---

## ✅ Sprint 45: SOC Foundation (Completed 2026-01-31)

**Goal:** Establish threat intel persistence and enhanced SOC reporting.

### Completed Tasks

- [x] **#388** - HORUS 80% Watermark in SOC Report PDF
- [x] **#389** - ISIS World Mirror Integration
  - [x] ISISSOCService for LocalStack simulation
  - [x] OSIRISSOCService for real AWS findings
  - [x] MockSOCService for development
  - [x] Source routing: `/soc_report [isis|osiris|mock] [pdf|md]`
- [x] **SOC Report v2.0 Template**
  - [x] Executive Summary with severity distribution
  - [x] ASCII severity bars visualization
  - [x] MITRE ATT&CK technique mapping
  - [x] Threat Intelligence sources table
  - [x] Account ID and source identification
- [x] **CISA KEV MongoDB Persistence**
  - [x] `KEVMongoStore` class with sync/query methods
  - [x] Collection: `threat_intel.cisa_kev`
  - [x] Initial sync: 1501 CVEs from cisa.gov
  - [x] CLI: `python -m guardian_agent.threat_intel.sync_kev`

### Files Created

| File | Description |
|------|-------------|
| `src/telegram_bot/isis_soc_service.py` | ISIS World Mirror SOC service |
| `src/telegram_bot/osiris_soc_service.py` | Real AWS findings service |
| `src/telegram_bot/mock_soc_service.py` | Mock data for development |
| `src/guardian_agent/threat_intel/kev_mongo_store.py` | CISA KEV MongoDB persistence |
| `src/guardian_agent/threat_intel/sync_kev.py` | Sync CLI script |

### MongoDB Collections

| Collection | Entries | Description |
|------------|---------|-------------|
| `threat_intel.cisa_kev` | 1501 | Known Exploited Vulnerabilities |
| `isis_world.soc_alerts` | Dynamic | Simulated SOC alerts |
| `isis_world.soc_cases` | Dynamic | Simulated SOC cases |

---

## Phase 0: Quick Wins (Sprint 39) - February 2026

**Goal:** Demonstrate SOC capabilities with minimal effort, validate approach.

### Task Checklist

- [ ] **#375** - GuardDuty Integration
  - [ ] Add GuardDuty findings fetch to scan orchestrator
  - [ ] Map GuardDuty severity to Guardian severity
  - [ ] Include GuardDuty findings in Sovereign Report
  - [ ] Test with LocalStack (simulated findings)

- [ ] **#376** - Telegram Containment Buttons
  - [ ] Add inline keyboard to Sentinel Alerts
  - [ ] Implement `/block <ip>` command
  - [ ] Implement `/isolate <instance>` command
  - [ ] Add confirmation dialog before action

- [ ] **#377** - Event Sampling in Matrix
  - [ ] Create `/v1/events/sample` endpoint
  - [ ] Add events panel to Panopticon Matrix
  - [ ] Show last 10 security events (mock data initially)
  - [ ] Add SSE subscription for live updates

- [ ] **#378** - Threat Score in Reports
  - [ ] Calculate composite threat score from findings
  - [ ] Add threat score visualization to PDF
  - [ ] Color-code based on score ranges

### Files to Create/Modify

| File | Action | Description |
|------|--------|-------------|
| `src/api/services/guardduty_client.py` | CREATE | GuardDuty findings fetcher |
| `src/telegram_bot/bot.py` | MODIFY | Add inline buttons and commands |
| `src/api/routers/events.py` | CREATE | Events sampling endpoint |
| `src/guardian-panopticon/src/components/EventsPanel.tsx` | CREATE | Live events panel |

---

## Phase 1: SIEM Core (Sprint 40) - February-March 2026

**Goal:** Establish real-time event ingestion and correlation foundation.

### Task Checklist

- [ ] **#379** - CloudTrail Log Ingester
  - [ ] Create CloudWatch Logs client
  - [ ] Implement polling mechanism (30s interval)
  - [ ] Parse CloudTrail event format
  - [ ] Store events in Redis Streams
  - [ ] Add Celery task for background processing

- [ ] **#380** - VPC Flow Logs Parser
  - [ ] Create VPC Flow Logs parser
  - [ ] Extract IP, port, protocol, action
  - [ ] Normalize to standard event format
  - [ ] Add to Redis Streams

- [ ] **#381** - Redis Streams Configuration
  - [ ] Configure security:events stream
  - [ ] Set retention policy (24 hours)
  - [ ] Create consumer groups
  - [ ] Add monitoring for stream health

- [ ] **#382** - Event Normalization Layer
  - [ ] Define standard event schema
  - [ ] Create normalizers for each source
  - [ ] Add source type identification
  - [ ] Implement event deduplication

- [ ] **#383** - Real-time SSE Endpoint
  - [ ] Create `/v1/events/stream` SSE endpoint
  - [ ] Subscribe to Redis Streams
  - [ ] Broadcast to connected clients
  - [ ] Add filtering by severity/type

### Files to Create/Modify

| File | Action | Description |
|------|--------|-------------|
| `src/api/services/event_ingester.py` | CREATE | Main ingester service |
| `src/api/services/event_parser.py` | CREATE | Multi-source parser |
| `src/api/services/event_normalizer.py` | CREATE | Normalization layer |
| `src/api/routers/events.py` | MODIFY | Add SSE endpoint |
| `src/api/tasks/events/` | CREATE | Celery tasks for ingestion |

---

## Phase 2: Threat Detection (Sprint 40-41) - March 2026

**Goal:** Build correlation engine and detection rules.

### Task Checklist

- [ ] **#384** - Correlation Engine Foundation
  - [ ] Define rule schema (YAML)
  - [ ] Create rule parser
  - [ ] Implement rule evaluation engine
  - [ ] Add time-window aggregation

- [ ] **#385** - Detection Rules Library
  - [ ] Brute force detection
  - [ ] Impossible travel detection
  - [ ] Unusual API activity
  - [ ] TOR/Proxy source detection

- [ ] **#386** - IOC Matching
  - [ ] Create IOC cache in Redis
  - [ ] Implement IP reputation lookup
  - [ ] Add domain blocklist check
  - [ ] Integrate with existing CISA KEV

- [ ] **#387** - Threat Scoring
  - [ ] Define scoring algorithm
  - [ ] Weight by severity and confidence
  - [ ] Calculate composite scores
  - [ ] Trigger alerts based on thresholds

### Files to Create/Modify

| File | Action | Description |
|------|--------|-------------|
| `src/api/services/correlation_engine.py` | CREATE | Rule evaluation engine |
| `src/api/services/detection_rules.py` | CREATE | Rule definitions |
| `src/api/services/ioc_matcher.py` | CREATE | IOC matching service |
| `src/api/services/threat_scorer.py` | CREATE | Scoring algorithm |
| `config/detection_rules.yaml` | CREATE | Detection rules config |

---

## Phase 3: Automated Response (Sprint 41) - March-April 2026

**Goal:** Implement playbook engine and containment actions.

### Task Checklist

- [ ] **#388** - Containment Actions
  - [ ] Block IP (NACL deny rule)
  - [ ] Isolate instance (quarantine SG)
  - [ ] Revoke IAM credentials
  - [ ] Create evidence snapshot
  - [ ] Add rollback capability

- [ ] **#389** - Playbook Engine
  - [ ] Define playbook schema (YAML)
  - [ ] Create playbook parser
  - [ ] Implement step executor
  - [ ] Add approval workflow integration

- [ ] **#390** - Case Management
  - [ ] Create case schema in MongoDB
  - [ ] Implement case lifecycle (Open → Closed)
  - [ ] Add analyst assignment
  - [ ] Track SLA compliance

- [ ] **#391** - Telegram Action Integration
  - [ ] Inline buttons trigger actions
  - [ ] Approval flow via Telegram
  - [ ] Status updates after action
  - [ ] Audit logging of all actions

### Files to Create/Modify

| File | Action | Description |
|------|--------|-------------|
| `src/api/services/containment.py` | CREATE | Containment actions |
| `src/api/services/playbook_engine.py` | CREATE | Playbook executor |
| `src/api/models/case.py` | CREATE | Case management model |
| `src/telegram_bot/handlers/actions.py` | CREATE | Action handlers |
| `config/playbooks/` | CREATE | Playbook definitions |

---

## Phase 4: Threat Intelligence (Sprint 42) - April 2026

**Goal:** Integrate external threat intelligence feeds.

### Task Checklist

- [ ] **#392** - IOC Feeds Integration
  - [ ] AbuseIPDB integration
  - [ ] AlienVault OTX integration
  - [ ] Configure feed refresh schedule
  - [ ] Store in Redis with TTL

- [ ] **#393** - Enrichment Layer
  - [ ] Enrich events with threat intel
  - [ ] Add campaign context
  - [ ] Calculate confidence scores
  - [ ] Update Oracle Insight with tactical data

### Files to Create/Modify

| File | Action | Description |
|------|--------|-------------|
| `src/api/services/threat_intel/abuseipdb.py` | CREATE | AbuseIPDB client |
| `src/api/services/threat_intel/otx.py` | CREATE | OTX client |
| `src/api/services/enrichment.py` | MODIFY | Add threat intel enrichment |

---

## Phase 5: Runtime Visibility (Sprint 43) - May-June 2026

**Goal:** Implement basic runtime visibility through SSM.

### Task Checklist

- [ ] **#394** - SSM Integration
  - [ ] Create SSM Run Command client
  - [ ] Define inspection commands
  - [ ] Schedule periodic checks
  - [ ] Parse command output

- [ ] **#395** - Runtime Detection Rules
  - [ ] Cryptominer detection
  - [ ] Suspicious process detection
  - [ ] Network anomaly detection
  - [ ] File integrity baseline

- [ ] **#396** - Runtime Dashboard
  - [ ] Process list visualization
  - [ ] Network connections view
  - [ ] Alert indicators
  - [ ] Drill-down to instance

### Files to Create/Modify

| File | Action | Description |
|------|--------|-------------|
| `src/api/services/ssm_client.py` | CREATE | SSM integration |
| `src/api/services/runtime_detector.py` | CREATE | Runtime analysis |
| `src/guardian-panopticon/src/components/RuntimeView.tsx` | CREATE | Runtime dashboard |

---

## Phase 6: SOC Dashboard (Sprint 44) - June 2026

**Goal:** Build comprehensive SOC metrics dashboard.

### Task Checklist

- [ ] **#397** - Metrics Collection
  - [ ] Implement MTTD calculation
  - [ ] Implement MTTR calculation
  - [ ] Track coverage metrics
  - [ ] Store in time-series format

- [ ] **#398** - SOC Dashboard UI
  - [ ] KPI widgets
  - [ ] Trend charts
  - [ ] SLA compliance gauge
  - [ ] Maturity level indicator

- [ ] **#399** - Alerting on KPIs
  - [ ] SLA breach alerts
  - [ ] Coverage degradation alerts
  - [ ] Performance trend alerts

- [ ] **#400** - Reporting
  - [ ] Weekly SOC report
  - [ ] Monthly executive summary
  - [ ] Trend analysis

### Files to Create/Modify

| File | Action | Description |
|------|--------|-------------|
| `src/api/services/metrics_collector.py` | CREATE | Metrics collection |
| `src/guardian-panopticon/src/pages/soc-dashboard.tsx` | CREATE | SOC dashboard |
| `src/api/services/soc_reporter.py` | CREATE | Report generation |

---

## Dependencies Graph

```mermaid
graph TD
    subgraph Phase0["Phase 0: Quick Wins"]
        QW1[GuardDuty Integration]
        QW2[Telegram Buttons]
        QW3[Event Sampling]
        QW4[Threat Score]
    end
    
    subgraph Phase1["Phase 1: SIEM"]
        S1[CloudTrail Ingester]
        S2[VPC Flow Parser]
        S3[Redis Streams]
        S4[Normalization]
        S5[SSE Endpoint]
    end
    
    subgraph Phase2["Phase 2: Detection"]
        D1[Correlation Engine]
        D2[Detection Rules]
        D3[IOC Matching]
        D4[Threat Scoring]
    end
    
    subgraph Phase3["Phase 3: Response"]
        R1[Containment Actions]
        R2[Playbook Engine]
        R3[Case Management]
        R4[Telegram Actions]
    end
    
    QW1 --> S1
    QW3 --> S5
    S1 --> S4
    S2 --> S4
    S3 --> S5
    S4 --> D1
    D1 --> D2
    D1 --> D3
    D3 --> D4
    D4 --> R1
    R1 --> R2
    R2 --> R3
    QW2 --> R4
    R2 --> R4
```

---

## Risk Register

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| CloudTrail not enabled | No events to ingest | Medium | Add check in Quick Wins phase |
| High event volume | Performance issues | Medium | Start with sampling, add scaling |
| False positives | Alert fatigue | High | Tune thresholds iteratively |
| AWS API rate limits | Missed events | Low | Implement backoff, batch requests |

---

## Definition of Done

Each phase is complete when:

1. ✅ All issues in milestone closed
2. ✅ Unit tests pass (>80% coverage for new code)
3. ✅ Integration tests pass
4. ✅ Documentation updated
5. ✅ Deployed to staging
6. ✅ Demo to stakeholders
7. ✅ Retrospective completed

---

*Document Version: 1.0 | Created: 2026-01-30 | Sprint 38 - SOC Evolution*
