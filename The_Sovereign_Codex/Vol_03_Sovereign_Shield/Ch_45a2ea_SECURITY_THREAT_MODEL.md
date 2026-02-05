---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_45a2ea_SECURITY_THREAT_MODEL"
original_path: "Project_Documentations/05_Design/SECURITY_THREAT_MODEL.md"
migration_date: "2026-01-31"
---

# Security Threat Model

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/05_Design/SECURITY_THREAT_MODEL.md`*

---

# Guardian Agent Enterprise - Threat Model

> **V1.4.5 Compliance**: This document is reviewed quarterly.
> Last Review: 2026-01-20
> Next Review: 2026-04-20

## Overview

Guardian Agent Enterprise is a cloud security posture management (CSPM) platform that scans, analyzes, and remediates security vulnerabilities across multi-cloud environments.

## Assets

| Asset | Classification | Owner |
|-------|---------------|-------|
| MongoDB (guardian_agent) | Confidential | DevOps |
| JWT Signing Keys | Secret | Security |
| Cloud Credentials (AWS/GCP/Azure) | Secret | Security |
| User PII (emails, names) | PII | Legal/Security |
| Scan Results | Internal | DevOps |
| Remediation Actions | Internal | DevOps |
| API Keys | Secret | DevOps |

## Trust Boundaries

```
┌─────────────────────────────────────────────────────────────┐
│                    INTERNET (Untrusted)                     │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    DMZ (Semi-Trusted)                       │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐         │
│  │  Nginx      │  │  Telegram   │  │  Grafana    │         │
│  │  Proxy      │  │  Bot        │  │  Dashboard  │         │
│  └─────────────┘  └─────────────┘  └─────────────┘         │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                  APPLICATION (Trusted)                      │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐         │
│  │  API        │  │  Agent      │  │  MCP        │         │
│  │  Gateway    │  │  Core       │  │  Server     │         │
│  └─────────────┘  └─────────────┘  └─────────────┘         │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    DATA (Highly Trusted)                    │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐         │
│  │  MongoDB    │  │  Redis      │  │  Vault      │         │
│  │             │  │             │  │             │         │
│  └─────────────┘  └─────────────┘  └─────────────┘         │
└─────────────────────────────────────────────────────────────┘
```

## Threat Analysis (STRIDE)

### Spoofing

| Threat | Likelihood | Impact | Mitigation | Status |
|--------|------------|--------|------------|--------|
| JWT token forgery | Low | High | RS256 signing, short TTL | ✅ |
| Admin impersonation | Medium | Critical | MFA, session binding | ✅ |
| API key theft | Medium | High | Rate limiting, IP allowlist | ✅ |

### Tampering

| Threat | Likelihood | Impact | Mitigation | Status |
|--------|------------|--------|------------|--------|
| Scan result modification | Low | High | Database integrity checks | ✅ |
| Config file tampering | Low | Critical | File integrity monitoring | ✅ |
| Log manipulation | Medium | Medium | Append-only logs, remote syslog | ✅ |

### Repudiation

| Threat | Likelihood | Impact | Mitigation | Status |
|--------|------------|--------|------------|--------|
| Deny remediation action | Medium | Medium | Audit logging, approval workflow | ✅ |
| Deny configuration change | Medium | Medium | Git-based config, signed commits | ✅ |

### Information Disclosure

| Threat | Likelihood | Impact | Mitigation | Status |
|--------|------------|--------|------------|--------|
| Database exposure | Medium | Critical | TLS, encryption at rest | ✅ |
| Secrets in logs | Medium | High | Log sanitization | ✅ |
| Backup theft | Low | Critical | Encrypted backups (V8.2.3) | ✅ |

### Denial of Service

| Threat | Likelihood | Impact | Mitigation | Status |
|--------|------------|--------|------------|--------|
| API flood | High | Medium | Rate limiting, WAF | ✅ |
| Scanner resource exhaustion | Medium | Medium | Resource quotas | ✅ |
| Database connection exhaustion | Low | High | Connection pooling | ✅ |

### Elevation of Privilege

| Threat | Likelihood | Impact | Mitigation | Status |
|--------|------------|--------|------------|--------|
| RBAC bypass | Low | Critical | RBAC tests (V4.2.2) | ⚠️ Pending |
| Container escape | Low | Critical | seccomp, AppArmor | ✅ |
| SQL/NoSQL injection | Low | High | Input validation, ORM | ✅ |

## Open Risks

| Risk | ASVS Control | Priority | ETA |
|------|--------------|----------|-----|
| Missing privilege escalation tests | V4.2.2 | Medium | Sprint 2 |
| Password history not enforced | V2.1.9 | Medium | Sprint 2 |
| Key rotation manual | V6.4.2 | Medium | Sprint 2 |

## Review Schedule

- **Quarterly Review**: Full threat model review
- **On Change**: Review when major features added
- **Incident Triggered**: Review after security incidents

## Revision History

| Date | Reviewer | Changes |
|------|----------|---------|
| 2026-01-20 | Antigravity | Initial creation (V1.4.5 remediation) |
