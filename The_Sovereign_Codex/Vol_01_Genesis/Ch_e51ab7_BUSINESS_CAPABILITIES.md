---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_e51ab7_BUSINESS_CAPABILITIES"
original_path: "Project_Documentations/04_Architecture/00_business/BUSINESS_CAPABILITIES.md"
migration_date: "2026-01-31"
---

# Business Capabilities

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/00_business/BUSINESS_CAPABILITIES.md`*

---

# 🎯 Business Capabilities - Guardian Agent

> Mapa de Capacidades de Negócio (TOGAF Phase B)

## Capability Map

```
┌─────────────────────────────────────────────────────────────────────┐
│                    GUARDIAN AGENT CAPABILITIES                       │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │                    CORE CAPABILITIES                         │    │
│  ├─────────────────┬──────────────────┬────────────────────────┤    │
│  │ Security Scan   │ Compliance Check │ Resource Discovery     │    │
│  │ • AWS Services  │ • CIS Benchmarks │ • Multi-Account        │    │
│  │ • 412+ Scanners │ • SOC2, PCI-DSS  │ • Cross-Region         │    │
│  │ • Real-time     │ • HIPAA, NIST    │ • Tag-based            │    │
│  └─────────────────┴──────────────────┴────────────────────────┘    │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │                   INTELLIGENCE CAPABILITIES                  │    │
│  ├─────────────────┬──────────────────┬────────────────────────┤    │
│  │ Anomaly Detect. │ Risk Prediction  │ Remediation            │    │
│  │ • Baseline ML   │ • Cost Oracle    │ • Auto-fix (Ent)       │    │
│  │ • Drift Alert   │ • Impact Assess  │ • Playbooks            │    │
│  └─────────────────┴──────────────────┴────────────────────────┘    │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │                   PLATFORM CAPABILITIES                      │    │
│  ├─────────────────┬──────────────────┬────────────────────────┤    │
│  │ Identity Mgmt   │ Reporting        │ Integration            │    │
│  │ • Device Flow   │ • Compliance Rpt │ • MCP Protocol         │    │
│  │ • mTLS (Ent)    │ • Executive Sum  │ • gRPC/REST API        │    │
│  │ • Feature Flags │ • PDF/JSON/CSV   │ • Webhook              │    │
│  └─────────────────┴──────────────────┴────────────────────────┘    │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Capability-to-Service Mapping

| Capability | Service/Component | Tier |
|------------|-------------------|------|
| **Security Scanning** | Scanner Engine (Go) | All |
| **Compliance Check** | Compliance Calculator | All |
| **Resource Discovery** | Resource Analyzer | Pro+ |
| **Anomaly Detection** | AI Agent (Python) | Pro+ |
| **Risk Prediction** | Oracle Predictor | Pro+ |
| **Auto-Remediation** | Remediation Engine | Enterprise |
| **Identity Management** | Auth Service | All |
| **Reporting** | Report Generator | All |
| **MCP Integration** | MCP Server | Pro+ |

---

## Value Streams

### 1. Security Assessment Flow

```mermaid
graph LR
    A[User Request] --> B[Authentication]
    B --> C[Scan Initiation]
    C --> D[Resource Discovery]
    D --> E[Security Analysis]
    E --> F[Findings Generation]
    F --> G[Report Delivery]
    G --> H[Business Value]
```

### 2. Compliance Journey

```mermaid
graph LR
    A[Compliance Need] --> B[Framework Selection]
    B --> C[Scan Execution]
    C --> D[Gap Analysis]
    D --> E[Remediation Plan]
    E --> F[Compliance Report]
    F --> G[Certification Ready]
```

---

## Business Outcomes

| Outcome | Metric | Target |
|---------|--------|--------|
| **Risk Reduction** | Critical findings resolved | 90% in 7 days |
| **Compliance** | Compliance score | > 85% |
| **Cost Savings** | Avoided breach cost | $X/year |
| **Efficiency** | Scan automation | 100% |
| **Time to Value** | Onboarding time | < 1 hour |

---

## Stakeholder Map

| Stakeholder | Concerns | Capabilities Used |
|-------------|----------|-------------------|
| **CISO** | Risk posture, compliance | All |
| **Security Analyst** | Daily operations | Scanning, Reporting |
| **DevOps** | CI/CD integration | API, CLI |
| **Auditor** | Compliance evidence | Reports |
| **Developer** | MCP integration | MCP Protocol |

---

## Tier Capability Matrix

| Capability | Demo | Pro | Enterprise |
|------------|:----:|:---:|:----------:|
| Basic Scanning | ✅ | ✅ | ✅ |
| LocalStack Mode | ✅ | ❌ | ❌ |
| Real AWS Access | ❌ | ✅ | ✅ |
| Compliance Reports | ✅ | ✅ | ✅ |
| AI/ML Features | ❌ | ✅ | ✅ |
| Auto-Remediation | ❌ | ❌ | ✅ |
| Multi-Account | ❌ | ❌ | ✅ |
| mTLS Auth | ❌ | ❌ | ✅ |
| Custom Policies | ❌ | ❌ | ✅ |
| SLA Support | ❌ | 🟡 | ✅ |
