---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_1508f5_SOC_EVOLUTION_ARCHITECTURE"
original_path: "Project_Documentations/04_Architecture/SOC_EVOLUTION_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Soc Evolution Architecture

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/04_Architecture/SOC_EVOLUTION_ARCHITECTURE.md`*

---

# SOC Evolution Architecture

## From CSPM Audit to Full SOC Operations

> **Sprint 38 Milestone:** [#33](https://github.com/deveops-villeneuve/guardian_agent_enterprise/milestone/33)
> **Sprint 39 Milestone:** Quick Wins Implementation - **COMPLETE** ✅
> **Sprint 40 Milestone:** [#35](https://github.com/deveops-villeneuve/guardian_agent_enterprise/milestone/35) - SIEM Core - **COMPLETE** ✅
> **Sprint 41 Milestone:** [#36](https://github.com/deveops-villeneuve/guardian_agent_enterprise/milestone/36) - Response Engine - **COMPLETE** ✅
> **Sprint 45 Milestone:** SOC Foundation - **COMPLETE** ✅ (2026-01-31)
> **Status:** Sprint 45 Complete | CISA KEV: 1501 CVEs | SOC Report v2.0 Template

This document outlines the architectural evolution of Guardian Agent Enterprise from a **Cloud Security Posture Management (CSPM)** tool to a complete **Security Operations Center (SOC)** platform.

---

## Executive Summary

| Aspect | Current (CSPM) | Target (SOC) |
|--------|----------------|--------------|
| **Focus** | Prevention / Configuration | Detection / Response |
| **Time** | Snapshot (Static Photo) | Streaming (Real-time Video) |
| **Action** | "Fix Configuration" | "Contain Threat / Isolate Host" |
| **Data** | Cloud Metadata (AWS API) | Logs, Network Traffic, Processes |

---

## Current State: CSPM (Audit/Prevention)

```mermaid
graph LR
    subgraph Current["Current: CSPM"]
        AWS[AWS APIs] --> Scanner[Guardian Scanner]
        Scanner --> Findings[Static Findings]
        Findings --> Report[Sovereign Audit Artifact]
    end
    
    Report --> Human[Human Review]
    Human --> Manual[Manual Remediation]
```

### ✅ Current Capabilities

- Configuration assessment (Security Groups, IAM, Encryption)
- Compliance checking (CIS Benchmarks)
- Static risk scoring
- Remediation recommendations

### ❌ Current Limitations

| Limitation | Impact | Solution |
|------------|--------|----------|
| No real-time event visibility | Cannot see attacks in progress | [SIEM Integration](#pillar-1-siem) |
| No active threat detection | Miss ongoing attacks | [Correlation Engine](#pillar-2-threat-detection) |
| No automated response | Slow reaction time | [Playbook Engine](#pillar-3-automated-response) |
| No runtime visibility | Blind to in-host malware | [EDR Integration](#pillar-4-runtime-visibility) |

---

## Target State: SOC Operations Architecture

```text
┌──────────────────────────────────────────────────────────────────────┐
│                     GUARDIAN SOC ARCHITECTURE                        │
├──────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  ┌─────────────┐   ┌─────────────┐   ┌─────────────┐   ┌──────────┐ │
│  │   CSPM      │   │   SIEM      │   │   Threat    │   │   EDR    │ │
│  │   Scanner   │   │   Ingester  │   │   Intel     │   │   Agent  │ │
│  └──────┬──────┘   └──────┬──────┘   └──────┬──────┘   └────┬─────┘ │
│         │                 │                 │                │      │
│         └────────────┬────┴────────────────┬┘                │      │
│                      ▼                     ▼                 │      │
│              ┌─────────────────────────────────────┐         │      │
│              │         Redis Event Bus             │◀────────┘      │
│              │    (Streams + Pub/Sub + Cache)      │                │
│              └──────────────────┬──────────────────┘                │
│                                 │                                    │
│         ┌───────────────────────┼───────────────────────┐           │
│         ▼                       ▼                       ▼           │
│  ┌─────────────┐   ┌─────────────────────┐   ┌─────────────────┐   │
│  │ Correlation │   │   Playbook Engine   │   │   Metrics/KPI   │   │
│  │   Engine    │──▶│   (Auto-Response)   │   │   Collector     │   │
│  └──────┬──────┘   └─────────┬───────────┘   └────────┬────────┘   │
│         │                    │                        │             │
│         └────────────────────┴────────────────────────┘             │
│                              │                                       │
│         ┌────────────────────┼────────────────────┐                 │
│         ▼                    ▼                    ▼                 │
│  ┌─────────────┐   ┌─────────────────┐   ┌─────────────────┐       │
│  │  Panopticon │   │   Telegram Bot  │   │    MongoDB      │       │
│  │  (Matrix)   │   │  (Alerts/Cmds)  │   │  (Cases/Logs)   │       │
│  └─────────────┘   └─────────────────┘   └─────────────────┘       │
│                                                                      │
└──────────────────────────────────────────────────────────────────────┘
```

│         └────────────┬────┴────────────────┬┘                │      │
│                      ▼                     ▼                 │      │
│              ┌─────────────────────────────────────┐         │      │
│              │         Redis Event Bus             │◀────────┘      │
│              │    (Streams + Pub/Sub + Cache)      │                │
│              └──────────────────┬──────────────────┘                │
│                                 │                                    │
│         ┌───────────────────────┼───────────────────────┐           │
│         ▼                       ▼                       ▼           │
│  ┌─────────────┐   ┌─────────────────────┐   ┌─────────────────┐   │
│  │ Correlation │   │   Playbook Engine   │   │   Metrics/KPI   │   │
│  │   Engine    │──▶│   (Auto-Response)   │   │   Collector     │   │
│  └──────┬──────┘   └─────────┬───────────┘   └────────┬────────┘   │
│         │                    │                        │             │
│         └────────────────────┴────────────────────────┘             │
│                              │                                       │
│         ┌────────────────────┼────────────────────┐                 │
│         ▼                    ▼                    ▼                 │
│  ┌─────────────┐   ┌─────────────────┐   ┌─────────────────┐       │
│  │  Panopticon │   │   Telegram Bot  │   │    MongoDB      │       │
│  │  (Matrix)   │   │  (Alerts/Cmds)  │   │  (Cases/Logs)   │       │
│  └─────────────┘   └─────────────────┘   └─────────────────┘       │
│                                                                      │
└──────────────────────────────────────────────────────────────────────┘

```

---

## Five Pillars of SOC Evolution

### Pillar 1: SIEM - Real-time Event Monitoring {#pillar-1-siem}

> **Issue:** [#370](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/370)
> **Priority:** HIGH | **Complexity:** EPIC

**Problem:** Today we do "scan" (static photo), we need "stream" (continuous video).

```

┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   AWS Sources   │     │   Event Bus     │     │   Consumers     │
├─────────────────┤     ├─────────────────┤     ├─────────────────┤
│ CloudTrail      │────▶│ Redis Streams   │────▶│ Matrix SSE      │
│ VPC Flow Logs   │     │ (pub/sub)       │     │ Telegram Bot    │
│ GuardDuty       │────▶│                 │────▶│ Correlation     │
│ CloudWatch      │     │                 │     │ Engine          │
└─────────────────┘     └─────────────────┘     └─────────────────┘

```

**Components to Build:**

| Component | Technology | File | Issue |
|-----------|------------|------|-------|
| Event Ingester | Python/Celery | `src/api/services/event_ingester.py` | #375 |
| Event Parser | Python | `src/api/services/event_parser.py` | #376 |
| Redis Streams | Redis | Config update | #377 |
| Matrix Live Events | React/SSE | `src/guardian-panopticon/` | #378 |

**Implementation:**

```python
# src/api/services/event_ingester.py
class CloudTrailIngester:
    async def stream_events(self):
        """Pull CloudTrail events every 30 seconds."""
        logs_client = boto3.client('logs')
        while True:
            events = await self.fetch_recent_events()
            for event in events:
                await redis.xadd('security:events', event)
            await asyncio.sleep(30)
```

---

### Pillar 2: Active Threat Detection {#pillar-2-threat-detection}

> **Issue:** [#371](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/371)
> **Priority:** HIGH | **Complexity:** EPIC

**Problem:** We detect misconfigurations, not active attacks.

```
┌─────────────────────────────────────────────────────────┐
│                  Correlation Engine                      │
├─────────────────────────────────────────────────────────┤
│  Rule: IF login_failures > 10 in 5min THEN brute_force  │
│  Rule: IF source_ip IN tor_exits THEN suspicious        │
│  Rule: IF api_calls > 1000/min THEN rate_abuse          │
│  Rule: IF login_time = 3am AND location ≠ usual THEN    │
│        suspicious_access                                 │
└─────────────────────────────────────────────────────────┘
         │
         ▼
┌─────────────────┐     ┌─────────────────┐
│ IOC Enrichment  │────▶│ Threat Score    │
│ - IP Reputation │     │ 0-100           │
│ - Domain Intel  │     │ > 70 = ALERT    │
│ - Hash Lookup   │     │ > 90 = AUTO-ACT │
└─────────────────┘     └─────────────────┘
```

**Detection Rules:**

| Rule | Condition | Severity | Action |
|------|-----------|----------|--------|
| Brute Force | >10 failed logins in 5min | HIGH | Alert + Suggest Block |
| Impossible Travel | Login from US, then Russia in 10min | CRITICAL | Alert + Revoke Session |
| Credential Stuffing | Multiple users failed from same IP | HIGH | Alert + Captcha |
| TOR Access | Source IP is TOR exit node | MEDIUM | Alert + Monitor |

**Implementation:**

```python
# src/api/services/correlation_engine.py
DETECTION_RULES = {
    "brute_force": {
        "condition": "login_failures > 10 in 5min from same IP",
        "severity": "HIGH",
        "action": "alert + suggest_block"
    },
    "impossible_travel": {
        "condition": "login from location A, then B, distance > 500km in < 1hour",
        "severity": "CRITICAL", 
        "action": "alert + revoke_session + require_mfa"
    }
}
```

---

### Pillar 3: Automated Response {#pillar-3-automated-response}

> **Issue:** [#371](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/371)
> **Priority:** HIGH | **Complexity:** EPIC

**Problem:** Today we say "you should fix", we need "we fixed automatically".

```
┌─────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   Alert     │────▶│   Playbook      │────▶│   AWS Action    │
│   Engine    │     │   Executor      │     │   Layer         │
└─────────────┘     └─────────────────┘     └─────────────────┘
                            │
                    ┌───────┴───────┐
                    │  Approval?    │
                    └───────┬───────┘
                       YES  │  NO (auto)
                            ▼
                    ┌─────────────────┐
                    │ Telegram Inline │
                    │ [✅ Approve]    │
                    │ [❌ Deny]       │
                    └─────────────────┘
```

**Automation Levels:**

| Level | Description | Example |
|-------|-------------|---------|
| **Manual** | Alert only | "Open SSH detected" |
| **Suggested** | Action button | [🛡️ Close Port] |
| **Semi-auto** | Approval required | "Block IP? [Yes] [No]" |
| **Full-auto** | Executes alone | Blocks brute force IP |

**Containment Actions:**

| Action | AWS API | Reversible | Approval |
|--------|---------|------------|----------|
| Block IP | `ec2.create_network_acl_entry` | ✅ | Auto if score > 90 |
| Isolate Instance | `ec2.modify_instance_attribute` | ✅ | Required |
| Revoke Credentials | `iam.update_access_key` | ✅ | Required |
| Snapshot Evidence | `ec2.create_snapshot` | ❌ | Auto |

**Telegram Integration:**

```markdown
🚨 THREAT DETECTED: Brute Force Attack

Source: 185.220.101.42 (TOR Exit Node)
Target: i-0abc123 (prod-web-01)
Attempts: 847 failed SSH logins

Threat Score: 94/100 🔴

👇 ACTIONS:
[🛡️ Block IP] [🔒 Isolate] [📸 Snapshot] [⏸️ Ignore 1h]

⚡ AUTO-ACTION in 60s: Block IP
   (Click Ignore to cancel)
```

---

### Pillar 4: Runtime Visibility (EDR) {#pillar-4-runtime-visibility}

> **Issue:** [#373](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/373)
> **Priority:** MEDIUM | **Complexity:** EPIC

**Problem:** We see the "shell" (AWS), not the "content" (processes inside EC2).

**Three Implementation Options:**

```
┌─────────────────────────────────────────────────────────────┐
│           OPTION 1: Agentless (AWS SSM) - RECOMMENDED       │
├─────────────────────────────────────────────────────────────┤
│  Guardian ──▶ AWS SSM Run Command ──▶ EC2 Instance          │
│                                                              │
│  Commands: ps aux, netstat, lsof, find /etc -mtime -1       │
│  ✅ Pros: No agent to deploy, uses existing AWS infra       │
│  ❌ Cons: Not real-time, polling only                       │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│           OPTION 2: Lightweight Agent (Future)              │
├─────────────────────────────────────────────────────────────┤
│  guardian-sentinel (Go binary, 5MB)                         │
│  - Process monitoring (eBPF)                                │
│  - Network connections                                       │
│  - File integrity (inotify)                                  │
│  ✅ Pros: Real-time, deep visibility                        │
│  ❌ Cons: Requires deployment                               │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│           OPTION 3: EDR Integration (Enterprise)            │
├─────────────────────────────────────────────────────────────┤
│  Guardian ◀──▶ CrowdStrike Falcon API                       │
│  Guardian ◀──▶ Carbon Black API                             │
│  Guardian ◀──▶ Wazuh API (Open Source)                      │
│  ✅ Pros: Enterprise-grade, proven                          │
│  ❌ Cons: Additional cost, dependency                       │
└─────────────────────────────────────────────────────────────┘
```

**Runtime Detections:**

| Detection | Indicators | Severity |
|-----------|------------|----------|
| Cryptominer | xmrig process, CPU > 90%, mining pool connection | CRITICAL |
| Reverse Shell | bash spawned by web process, outbound nc | CRITICAL |
| Data Exfiltration | >1GB outbound in 10min, pastebin connection | HIGH |
| Privilege Escalation | sudo from unusual process | HIGH |

---

### Pillar 5: SOC KPIs & Metrics {#pillar-5-kpis}

> **Issue:** [#374](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/374)
> **Priority:** MEDIUM | **Complexity:** MEDIUM

```
┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│    MTTD     │  │    MTTR     │  │  Coverage   │  │    SLA      │
│   5 min     │  │   15 min    │  │    78%      │  │    95%      │
└─────────────┘  └─────────────┘  └─────────────┘  └─────────────┘
```

**SOC Maturity Levels:**

| Level | Name | Characteristics | Target Date |
|-------|------|-----------------|-------------|
| 1 | Initial | Manual, reactive, no metrics | Current |
| 2 | Managed | Basic monitoring, some automation | Feb 2026 |
| 3 | Defined | Playbooks, consistent processes | Apr 2026 |
| 4 | Quantified | Metrics-driven, SLAs enforced | Jun 2026 |
| 5 | Optimizing | Predictive, fully automated | 2027 |

---

## Implementation Roadmap

```mermaid
gantt
    title SOC Evolution Timeline
    dateFormat  YYYY-MM
    
    section Quick Wins
    GuardDuty Integration       :qw1, 2026-02, 1w
    Telegram Action Buttons     :qw2, 2026-02, 1w
    Event Sampling in Matrix    :qw3, after qw2, 2w
    
    section Phase 1 - SIEM
    CloudTrail Ingestion        :p1a, 2026-02, 3w
    Event Parser                :p1b, after p1a, 2w
    Correlation Engine v1       :p1c, after p1b, 3w
    
    section Phase 2 - Response
    Containment Actions         :p2a, 2026-03, 2w
    Playbook Engine             :p2b, after p2a, 4w
    Case Management             :p2c, after p2b, 3w
    
    section Phase 3 - Intel
    IOC Feeds Integration       :p3a, 2026-04, 2w
    Enrichment Layer            :p3b, after p3a, 2w
    
    section Phase 4 - EDR
    SSM Integration             :p4a, 2026-05, 3w
    Runtime Detection Rules     :p4b, after p4a, 3w
    
    section Phase 5 - KPIs
    Metrics Collection          :p5a, 2026-05, 2w
    SOC Dashboard               :p5b, after p5a, 3w
```

---

## GitHub Project Correlation

### Milestones

| Milestone | Phase | Target | Issues | Status |
|-----------|-------|--------|--------|--------|
| [Sprint 38 - SOC Evolution](https://github.com/deveops-villeneuve/guardian_agent_enterprise/milestone/33) | Planning | Jan 2026 | #370-#374 | ✅ COMPLETE |
| Sprint 39 - Quick Wins | Implementation | Feb 2026 | #375-#378 | ✅ COMPLETE |
| Sprint 40 - SIEM Core | Implementation | Feb-Mar 2026 | #379-#383 | ✅ COMPLETE |
| Sprint 41 - Response Engine | Implementation | Mar-Apr 2026 | #384-#388 | ✅ COMPLETE |
| Sprint 45 - SOC Foundation | Implementation | Jan 2026 | #388-#389 | ✅ COMPLETE |
| Sprint 42 - Threat Intel | Implementation | Apr 2026 | #390-#392 | Planned |
| Sprint 43 - EDR/Runtime | Implementation | May-Jun 2026 | #393-#396 | Planned |
| Sprint 44 - SOC Dashboard | Implementation | Jun 2026 | #397-#400 | Planned |

### Issue Breakdown

#### Quick Wins (Sprint 39) - ✅ COMPLETE

| # | Title | Status | Coverage |
|---|-------|--------|----------|
| #375 | Integrate GuardDuty findings into scan results | ✅ Complete | 85.83% |
| #376 | Add Telegram inline buttons for containment | ✅ Complete | 99.03% |
| #377 | Event sampling display in Matrix panel | ✅ Complete (E2E) | - |
| #378 | Threat score visualization in reports | ✅ Complete | 100% |

**Implementation Details:**

| Module | File | Tests | Coverage |
|--------|------|-------|----------|
| GuardDuty Client | `src/api/services/guardduty_client.py` | 35 | 85.83% |
| Containment Actions | `src/telegram_bot/containment_actions.py` | 29 | 99.03% |
| Containment Router | `src/telegram_bot/containment_router.py` | 14 | - |
| Threat Score | `src/api/services/threat_score.py` | 43 | 100% |
| E2E Tests | `tests/e2e/test_soc_quick_wins.py` | 16 | - |
| **Total** | | **137** | **94.26%** |

#### SIEM Core (Sprint 40) - ✅ COMPLETE

> **Completed:** 2026-01-30 | **Commit:** `e147a86e0`
> **Tests:** 128 passed (Unit: 111, Integration: 9, E2E: 8) | **Coverage:** 100%

##### Architecture Overview

```text
┌─────────────────────────────────────────────────────────────────────────────┐
│                        SIEM CORE ARCHITECTURE                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                          DATA SOURCES                                  │  │
│  ├───────────────────────────────────────────────────────────────────────┤  │
│  │  CloudTrail     │  VPC Flow Logs  │  GuardDuty    │  CloudWatch Logs  │  │
│  │  (Management)   │  (Network)      │  (Threats)    │  (Application)    │  │
│  └────────┬───────────────┬──────────────┬──────────────────┬────────────┘  │
│           │               │              │                  │               │
│           ▼               ▼              ▼                  ▼               │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                     EVENT INGESTER LAYER                               │  │
│  ├───────────────────────────────────────────────────────────────────────┤  │
│  │  CloudTrailIngester │ FlowLogParser │ GuardDutySync │ LogWatchPoller  │  │
│  │       (#379)        │    (#380)     │   (existing)  │    (future)     │  │
│  └────────┬───────────────────┬──────────────────────────────────────────┘  │
│           │                   │                                              │
│           ▼                   ▼                                              │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                    NORMALIZATION LAYER (#382)                          │  │
│  ├───────────────────────────────────────────────────────────────────────┤  │
│  │  Raw Event ──► Parser ──► Normalizer ──► Enricher ──► Guardian Event  │  │
│  │                                                                        │  │
│  │  Common Schema: {                                                      │  │
│  │    "event_id", "timestamp", "source", "actor", "action",              │  │
│  │    "target", "outcome", "severity", "metadata", "raw"                 │  │
│  │  }                                                                     │  │
│  └────────────────────────────────────┬──────────────────────────────────┘  │
│                                       │                                      │
│                                       ▼                                      │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                     REDIS STREAMS (#381)                               │  │
│  ├───────────────────────────────────────────────────────────────────────┤  │
│  │  Stream: security:events:cloudtrail                                   │  │
│  │  Stream: security:events:flowlogs                                     │  │
│  │  Stream: security:events:guardduty                                    │  │
│  │  Stream: security:events:normalized                                   │  │
│  │                                                                        │  │
│  │  Consumer Groups: correlation-engine, matrix-sse, telegram-alerter   │  │
│  └────────────────────────────────────┬──────────────────────────────────┘  │
│                                       │                                      │
│           ┌───────────────────────────┼───────────────────────────┐         │
│           ▼                           ▼                           ▼         │
│  ┌─────────────────┐   ┌─────────────────────────┐   ┌─────────────────┐   │
│  │ Correlation     │   │    Matrix SSE (#383)    │   │   Telegram      │   │
│  │ Engine (Sprint  │   │  GET /v1/events/stream  │   │   Alerter       │   │
│  │ 41)             │   │  Content-Type: text/    │   │   (existing)    │   │
│  │                 │   │  event-stream           │   │                 │   │
│  └─────────────────┘   └─────────────────────────┘   └─────────────────┘   │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

##### Issue Details

| # | Title | Complexity | Priority | Depends On |
|---|-------|------------|----------|------------|
| #379 | CloudTrail log ingester service | Large | P0 | - |
| #380 | VPC Flow Logs parser | Medium | P1 | #379 |
| #381 | Redis Streams configuration | Small | P0 | - |
| #382 | Event normalization layer | Medium | P1 | #379, #380 |
| #383 | Real-time event SSE endpoint | Medium | P2 | #381 |

##### Implementation Results (2026-01-30)

| Component | File | Tests | Status |
|-----------|------|-------|--------|
| CloudTrail Ingester | `src/api/services/cloudtrail_ingester.py` | 27 | ✅ |
| VPC FlowLog Parser | `src/api/services/flowlog_parser.py` | 33 | ✅ |
| Event Normalizer | `src/api/services/event_normalizer.py` | 31 | ✅ |
| Event SSE Route | `src/api/routes/events.py` | 20 | ✅ |
| Event Schemas | `src/api/schemas/events.py` | - | ✅ |
| Redis Config | `infrastructure/redis/guardian-streams.yaml` | - | ✅ |
| EventTimeline | `src/guardian-panopticon/src/components/EventTimeline.tsx` | - | ✅ |
| useEventStream | `src/guardian-panopticon/src/hooks/useEventStream.ts` | - | ✅ |
| Redis Integration | `tests/integration/test_cloudtrail_redis.py` | 9 | ✅ |
| E2E Pipeline | `tests/e2e/test_event_streaming.py` | 8 | ✅ |
| **TOTAL** | **50 files** | **128 tests** | ✅ **100%** |

---

##### #379 - CloudTrail Log Ingester

**File:** `src/api/services/cloudtrail_ingester.py`

**Description:** Pull CloudTrail events from CloudWatch Logs and push to Redis Streams.

**Implementation:**

```python
# src/api/services/cloudtrail_ingester.py
class CloudTrailIngester:
    """Ingest CloudTrail events from CloudWatch Logs."""
    
    POLL_INTERVAL = 30  # seconds
    LOG_GROUP = "/aws/cloudtrail"
    
    def __init__(self, redis_client, region: str = "us-east-1"):
        self.redis = redis_client
        self.logs = boto3.client("logs", region_name=region)
        self._running = False
    
    async def start(self):
        """Start continuous event polling."""
        self._running = True
        while self._running:
            events = await self.fetch_recent_events()
            for event in events:
                await self.redis.xadd(
                    "security:events:cloudtrail",
                    {"data": json.dumps(event)}
                )
            await asyncio.sleep(self.POLL_INTERVAL)
    
    async def fetch_recent_events(self, minutes: int = 5) -> list[dict]:
        """Fetch events from last N minutes."""
        end_time = int(time.time() * 1000)
        start_time = end_time - (minutes * 60 * 1000)
        
        response = self.logs.filter_log_events(
            logGroupName=self.LOG_GROUP,
            startTime=start_time,
            endTime=end_time,
            filterPattern='{ $.eventType = * }'
        )
        
        return [
            self._parse_event(event)
            for event in response.get("events", [])
        ]
    
    def _parse_event(self, log_event: dict) -> dict:
        """Parse CloudWatch log event to CloudTrail format."""
        message = json.loads(log_event["message"])
        return {
            "event_id": message.get("eventID"),
            "timestamp": message.get("eventTime"),
            "source": "cloudtrail",
            "actor": message.get("userIdentity", {}).get("arn"),
            "action": message.get("eventName"),
            "target": message.get("resources", [{}])[0].get("ARN"),
            "outcome": "success" if not message.get("errorCode") else "failure",
            "region": message.get("awsRegion"),
            "raw": message,
        }
```

**Tests Required:**

- Unit: Event parsing, error handling, pagination
- Integration: CloudWatch Logs mock, Redis mock
- E2E: Full ingestion pipeline

**Files:**

| Type | Path |
|------|------|
| Service | `src/api/services/cloudtrail_ingester.py` |
| Tests | `tests/unit/test_cloudtrail_ingester.py` |
| Integration | `tests/integration/test_cloudtrail_redis.py` |

---

##### #380 - VPC Flow Logs Parser

**File:** `src/api/services/flowlog_parser.py`

**Description:** Parse VPC Flow Logs and detect network anomalies.

**Flow Log Format:**

```
version account-id interface-id srcaddr dstaddr srcport dstport protocol packets bytes start end action log-status
```

**Implementation:**

```python
# src/api/services/flowlog_parser.py
@dataclass
class FlowLogEntry:
    """Parsed VPC Flow Log entry."""
    version: int
    account_id: str
    interface_id: str
    src_addr: str
    dst_addr: str
    src_port: int
    dst_port: int
    protocol: int
    packets: int
    bytes: int
    start_time: datetime
    end_time: datetime
    action: str  # ACCEPT or REJECT
    log_status: str

class FlowLogParser:
    """Parse and analyze VPC Flow Logs."""
    
    SUSPICIOUS_PORTS = {22, 23, 3389, 445, 1433, 3306, 5432}
    
    def parse_line(self, line: str) -> FlowLogEntry:
        """Parse a single flow log line."""
        parts = line.split()
        return FlowLogEntry(
            version=int(parts[0]),
            account_id=parts[1],
            interface_id=parts[2],
            src_addr=parts[3],
            dst_addr=parts[4],
            src_port=int(parts[5]) if parts[5] != "-" else 0,
            dst_port=int(parts[6]) if parts[6] != "-" else 0,
            protocol=int(parts[7]),
            packets=int(parts[8]),
            bytes=int(parts[9]),
            start_time=datetime.fromtimestamp(int(parts[10])),
            end_time=datetime.fromtimestamp(int(parts[11])),
            action=parts[12],
            log_status=parts[13],
        )
    
    def detect_anomalies(self, entries: list[FlowLogEntry]) -> list[dict]:
        """Detect suspicious patterns in flow logs."""
        anomalies = []
        
        # Port scanning detection
        src_port_count = Counter(e.src_addr for e in entries if e.action == "REJECT")
        for ip, count in src_port_count.items():
            if count > 100:  # High reject rate
                anomalies.append({
                    "type": "port_scan",
                    "source_ip": ip,
                    "reject_count": count,
                    "severity": "HIGH",
                })
        
        # Suspicious port access
        for entry in entries:
            if entry.dst_port in self.SUSPICIOUS_PORTS and entry.action == "ACCEPT":
                anomalies.append({
                    "type": "suspicious_port_access",
                    "source_ip": entry.src_addr,
                    "target_port": entry.dst_port,
                    "severity": "MEDIUM",
                })
        
        return anomalies
```

**Files:**

| Type | Path |
|------|------|
| Service | `src/api/services/flowlog_parser.py` |
| Tests | `tests/unit/test_flowlog_parser.py` |

---

##### #381 - Redis Streams Configuration

**File:** `infrastructure/redis/streams.conf`

**Description:** Configure Redis Streams for event processing.

**Streams:**

| Stream | Purpose | Retention |
|--------|---------|-----------|
| `security:events:cloudtrail` | CloudTrail raw events | 24h |
| `security:events:flowlogs` | VPC Flow Logs | 12h |
| `security:events:guardduty` | GuardDuty findings | 48h |
| `security:events:normalized` | Normalized events | 72h |
| `security:alerts` | Generated alerts | 7d |

**Consumer Groups:**

| Group | Consumers | Purpose |
|-------|-----------|---------|
| `correlation-engine` | 2 | Pattern detection |
| `matrix-sse` | 4 | Real-time UI |
| `telegram-alerter` | 1 | Alert delivery |
| `mongodb-persister` | 2 | Historical storage |

**Configuration:**

```yaml
# infrastructure/redis/guardian-streams.yaml
streams:
  security:events:cloudtrail:
    maxlen: "~100000"
    consumer_groups:
      - name: correlation-engine
        consumers: 2
      - name: matrix-sse
        consumers: 4
        
  security:events:normalized:
    maxlen: "~500000"
    consumer_groups:
      - name: mongodb-persister
        consumers: 2
      - name: telegram-alerter
        consumers: 1
```

**Files:**

| Type | Path |
|------|------|
| Config | `infrastructure/redis/guardian-streams.yaml` |
| Init Script | `scripts/init_redis_streams.py` |

---

##### #382 - Event Normalization Layer

**File:** `src/api/services/event_normalizer.py`

**Description:** Normalize events from all sources to common Guardian schema.

**Common Event Schema:**

```python
@dataclass
class GuardianEvent:
    """Normalized security event."""
    event_id: str                    # Unique identifier
    timestamp: datetime              # Event time (UTC)
    source: str                      # cloudtrail|flowlogs|guardduty|cloudwatch
    category: str                    # auth|network|data|config|threat
    actor: Optional[str]             # Who performed action (ARN, IP, user)
    action: str                      # What was done
    target: Optional[str]            # What was affected (resource ARN)
    outcome: str                     # success|failure|unknown
    severity: str                    # CRITICAL|HIGH|MEDIUM|LOW|INFO
    metadata: dict                   # Source-specific details
    enrichments: dict                # IP geo, threat intel, etc.
    raw: dict                        # Original event
```

**Implementation:**

```python
# src/api/services/event_normalizer.py
class EventNormalizer:
    """Normalize events from multiple sources."""
    
    CATEGORY_MAPPING = {
        "ConsoleLogin": "auth",
        "CreateUser": "auth",
        "AssumeRole": "auth",
        "AuthorizeSecurityGroupIngress": "network",
        "CreateSecurityGroup": "network",
        "PutObject": "data",
        "GetObject": "data",
        "CreateBucket": "config",
        "DeleteBucket": "config",
    }
    
    def normalize(self, event: dict, source: str) -> GuardianEvent:
        """Normalize event based on source."""
        normalizers = {
            "cloudtrail": self._normalize_cloudtrail,
            "flowlogs": self._normalize_flowlog,
            "guardduty": self._normalize_guardduty,
        }
        
        normalizer = normalizers.get(source)
        if not normalizer:
            raise ValueError(f"Unknown source: {source}")
        
        return normalizer(event)
    
    def _normalize_cloudtrail(self, event: dict) -> GuardianEvent:
        """Normalize CloudTrail event."""
        action = event.get("eventName", "Unknown")
        return GuardianEvent(
            event_id=event.get("eventID"),
            timestamp=datetime.fromisoformat(event["eventTime"].replace("Z", "+00:00")),
            source="cloudtrail",
            category=self.CATEGORY_MAPPING.get(action, "other"),
            actor=event.get("userIdentity", {}).get("arn"),
            action=action,
            target=self._extract_target(event),
            outcome="success" if not event.get("errorCode") else "failure",
            severity=self._calculate_severity(event),
            metadata={
                "region": event.get("awsRegion"),
                "source_ip": event.get("sourceIPAddress"),
                "user_agent": event.get("userAgent"),
            },
            enrichments={},
            raw=event,
        )
```

**Files:**

| Type | Path |
|------|------|
| Service | `src/api/services/event_normalizer.py` |
| Schema | `src/api/schemas/events.py` |
| Tests | `tests/unit/test_event_normalizer.py` |

---

##### #383 - Real-time Event SSE Endpoint

**File:** `src/api/routes/events.py`

**Description:** Server-Sent Events endpoint for real-time event streaming.

**Endpoint:** `GET /v1/events/stream`

**Query Parameters:**

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `sources` | string | all | Comma-separated: cloudtrail,flowlogs,guardduty |
| `severity_min` | string | INFO | Minimum severity to stream |
| `since` | int | 0 | Stream events after this timestamp |

**Implementation:**

```python
# src/api/routes/events.py
from fastapi import APIRouter
from fastapi.responses import StreamingResponse
import redis.asyncio as redis

router = APIRouter()

@router.get("/stream")
async def stream_events(
    sources: str = "all",
    severity_min: str = "INFO",
    since: int = 0,
    current_user: dict = Depends(verify_token),
):
    """
    Stream security events via Server-Sent Events.
    
    Consumes from Redis Streams and pushes to client.
    """
    async def event_generator():
        redis_client = redis.from_url(settings.REDIS_URL)
        stream = "security:events:normalized"
        last_id = str(since) if since else "$"
        
        while True:
            events = await redis_client.xread(
                {stream: last_id},
                count=10,
                block=5000  # 5 second timeout
            )
            
            for stream_name, messages in events:
                for message_id, data in messages:
                    event = json.loads(data[b"data"])
                    
                    # Filter by severity
                    if not _matches_severity(event, severity_min):
                        continue
                    
                    # Filter by source
                    if sources != "all" and event["source"] not in sources.split(","):
                        continue
                    
                    yield f"data: {json.dumps(event)}\n\n"
                    last_id = message_id
    
    return StreamingResponse(
        event_generator(),
        media_type="text/event-stream",
        headers={
            "Cache-Control": "no-cache",
            "Connection": "keep-alive",
            "X-Accel-Buffering": "no",
        }
    )
```

**Panopticon Integration:**

```typescript
// src/guardian-panopticon/src/hooks/useEventStream.ts
export function useEventStream(options: EventStreamOptions = {}) {
  const [events, setEvents] = useState<SecurityEvent[]>([]);
  
  useEffect(() => {
    const eventSource = new EventSource(
      `/api/v1/events/stream?severity_min=${options.severityMin || 'INFO'}`
    );
    
    eventSource.onmessage = (event) => {
      const newEvent = JSON.parse(event.data);
      setEvents(prev => [newEvent, ...prev].slice(0, 100));
    };
    
    return () => eventSource.close();
  }, [options.severityMin]);
  
  return events;
}
```

**Files:**

| Type | Path |
|------|------|
| Route | `src/api/routes/events.py` |
| Schema | `src/api/schemas/events.py` |
| Hook | `src/guardian-panopticon/src/hooks/useEventStream.ts` |
| Tests | `tests/unit/test_event_stream.py` |
| E2E | `tests/e2e/test_event_streaming.py` |

---

##### Sprint 40 Test Pyramid

| Layer | Tests | Coverage Target |
|-------|-------|-----------------|
| Unit | 80+ | 90% |
| Integration | 20+ | 85% |
| E2E | 10+ | - |
| **Total** | **110+** | **88%** |

##### Files to Create

```text
src/api/
├── routes/
│   └── events.py                    # SSE endpoint
├── services/
│   ├── cloudtrail_ingester.py      # CloudTrail polling
│   ├── flowlog_parser.py           # VPC Flow Log parsing
│   └── event_normalizer.py         # Event normalization
└── schemas/
    └── events.py                    # Event dataclasses

infrastructure/redis/
├── guardian-streams.yaml            # Stream configuration
└── init_streams.py                  # Initialization script

src/guardian-panopticon/src/
├── hooks/
│   └── useEventStream.ts           # SSE React hook
└── components/
    └── EventTimeline.tsx           # Real-time event display

tests/
├── unit/
│   ├── test_cloudtrail_ingester.py
│   ├── test_flowlog_parser.py
│   ├── test_event_normalizer.py
│   └── test_event_stream.py
├── integration/
│   ├── test_cloudtrail_redis.py
│   └── test_event_pipeline.py
└── e2e/
    └── test_event_streaming.py
```

---

## Architecture Decision Records

### ADR-001: Event Streaming Technology

- **Status:** Accepted
- **Decision:** Redis Streams over Kafka
- **Rationale:** Already using Redis, lower complexity, sufficient for current scale (< 10k events/min)
- **Consequences:** May need migration to Kafka at scale

### ADR-002: Agent Strategy  

- **Status:** Accepted
- **Decision:** Agentless first (SSM), optional lightweight agent later
- **Rationale:** Reduce deployment friction, leverage existing AWS tooling
- **Consequences:** Delayed real-time visibility for runtime events

### ADR-003: Playbook Format

- **Status:** Accepted
- **Decision:** YAML-based playbooks stored in Git
- **Rationale:** Version control, review workflow, GitOps compatible
- **Consequences:** Need custom parser, less flexible than code

### ADR-004: Threat Intelligence Sources

- **Status:** Proposed
- **Decision:** Start with free sources (CISA KEV, AbuseIPDB), add commercial later
- **Rationale:** Validate value before investment
- **Consequences:** Limited coverage initially

---

## Success Metrics

| Metric | Current | 3 Months | 6 Months | 12 Months |
|--------|---------|----------|----------|-----------|
| Detection Coverage | 40% (CSPM) | 60% | 80% | 95% |
| MTTD | N/A (manual) | < 15 min | < 5 min | < 1 min |
| MTTR | N/A (manual) | < 2 hours | < 30 min | < 5 min |
| Automation Rate | 10% | 30% | 60% | 80% |
| SOC Maturity | Level 1 | Level 2 | Level 3 | Level 4 |

---

## Related Documents

- [Sovereign Audit Artifact](../../../src/telegram_bot/bot.py) - Current CSPM report
- [Matrix SSE Handler](../../../src/api/main.py) - Real-time event streaming base
- [Threat Intel Client](../../../src/scanners/threat_intel/) - CISA KEV integration
- [Telegram Bot](../../../src/telegram_bot/bot.py) - Alert and command interface

---

*Document Version: 2.2 | Updated: 2026-01-30 | Sprint 40 - SIEM Core Complete*
*Correlated with: Milestones #33, #34, #35 | Issues #370-#383 | Commits: e147a86e0, 030eea9e3*
*GitHub Project: Guardian Agent Enterprise | 128 Tests Passing*
